# finbank-v2-infra

Ambiente local da fundação do FinBank V2 (DEV-004; papéis separados no banco na DEV-012): Docker Compose com PostgreSQL, migração, API, worker do PIX Automático (DEV-056) e web. Este repositório é público. O ambiente completo precisa só dos repositórios públicos `finbank-v2-api` e `finbank-v2-web`. Não há infraestrutura de produção nem stack de observabilidade nesta fase.

## Convenção de checkout

Os repositórios ficam lado a lado na mesma pasta, cada um com seu próprio Git:

```
<pasta>/
├── finbank-v2-api/     # build da API e da migração (contexto ../finbank-v2-api)
├── finbank-v2-web/     # build do web (contexto ../finbank-v2-web)
└── finbank-v2-infra/   # este repositório: compose.yaml
```

```sh
mkdir finbank && cd finbank
git clone <remoto>/finbank-v2-api.git
git clone <remoto>/finbank-v2-web.git
git clone <remoto>/finbank-v2-infra.git
```

O `compose.yaml` referencia `../finbank-v2-api` e `../finbank-v2-web` explicitamente. Execute os comandos a partir de `finbank-v2-infra/`. A equipe usa o mesmo arranjo dentro do workspace interno.

## Requisitos

Docker Engine com Compose v2 (verificado com Docker 29.7.2 e Compose v5.5.1). O primeiro build baixa imagens e pacotes npm.

## Serviços

| Serviço | Origem | Função | Porta no host (padrão) |
|---|---|---|---|
| `postgres` | `postgres:18.6-alpine` | Banco com volume nomeado e healthcheck `pg_isready` | `127.0.0.1:15432` |
| `migrate` | `../finbank-v2-api`, estágio `migrate` | Executa `prisma migrate deploy` uma vez e termina | — |
| `api` | `../finbank-v2-api`, estágio `runtime` | NestJS (`node dist/main.js`), usuário sem root; sobe só depois do `migrate` terminar com sucesso; healthcheck pelo readiness | `127.0.0.1:13000` |
| `worker` | `../finbank-v2-api`, estágio `runtime` | Worker do PIX Automático (`node --import ./dist/telemetry-worker.js dist/worker.js`), mesma imagem da API, sem HTTP; sobe depois do `migrate`; healthcheck pelo batimento do laço | — |
| `web` | `../finbank-v2-web` | Build Vite servido por `nginxinc/nginx-unprivileged:1.30.6-alpine`; healthcheck pelo `index` | `127.0.0.1:18080` |

- **Identidade:** projeto `finbank-v2`. Rede `finbank-v2_foundation`, volume `finbank-v2_postgres-data`, containers `finbank-v2-<serviço>-1`.
- **Portas:** todas ligadas a `127.0.0.1` e configuráveis no `.env`.
- **Volume:** no PostgreSQL 18, o volume é montado em `/var/lib/postgresql`, e os dados ficam em `/var/lib/postgresql/18/docker`.
- **Healthchecks (DEV-005):** os checks do Compose usam o mesmo contrato HTTP dos endpoints, e por isso `up --wait` só termina com a API realmente pronta.
  - `api`: `node dist/healthcheck.js` só é saudável com `GET /health/ready` → 200. O contrato está no README da API.
  - `worker`: `node dist/worker-healthcheck.js` só é saudável com batimento do laço nos últimos 60 s (arquivo no diretório temporário do container); interval 10 s, timeout 3 s, retries 3, start_period 15 s.
  - `web`: `wget` em `/`.
  - Parâmetros técnicos (não são SLO): interval 5 s, timeout 3 s, retries 3, start_period 10 s (API) e 5 s (web).
- **Banco cai depois da subida:** a API continua `running`, mas fica `unhealthy` (`/health/ready` → 503, `/health/live` → 200) e volta a `healthy` quando o banco retorna. O Compose não reinicia containers `unhealthy`; `restart: unless-stopped` age só quando o processo termina.

## Configuração (segredos fora do Git)

```sh
cp .env.example .env   # .env é ignorado pelo Git; troque os valores fictícios
```

- **Obrigatórias:** `POSTGRES_USER`, `POSTGRES_PASSWORD`, `POSTGRES_DB`, `RUNTIME_DB_USER` e `RUNTIME_DB_PASSWORD`. Se alguma faltar, `docker compose config` e `up` falham com a mensagem "defina … no .env".
- **Dois papéis no banco (DEV-012):** `POSTGRES_USER` é o dono do esquema e só o serviço `migrate` o usa. A API conecta com `RUNTIME_DB_USER`, um usuário sem posse de objetos e com privilégios mínimos (membro do papel `finbank_runtime`). A cada `up`, o `migrate` aplica as migrações e cria ou atualiza esse usuário com a senha do `.env` (idempotente; só o verificador SCRAM chega ao banco). `RUNTIME_DB_USER` deve ser diferente de `POSTGRES_USER`: 3 a 63 caracteres `a-z`, `0-9` ou `_`. `RUNTIME_DB_PASSWORD`: 16 a 128 caracteres.
- **Autenticação em HTTP local (DEV-017):** o `compose.yaml` define `COOKIE_TRANSPORT=local-http` para a API, sem nada a acrescentar no `.env`. Nesse modo, as rotas de autenticação só atendem endereços da própria máquina (`localhost`, `127.0.0.1` e `[::1]`). Não use este Compose para publicar em rede: hospedagem exige HTTPS e o modo seguro, que é o padrão da API.
- **Logs da API (DEV-046):** uma linha JSON por evento (`docker compose logs api`), sem dados pessoais nem segredos. O nível padrão é `info`; para mudar, defina `LOG_LEVEL` (`debug`, `info`, `warn`, `error` ou `silent`) no ambiente do serviço `api`. Coleta e retenção vêm com a stack de observabilidade.
- **Traces da API (DEV-047):** a imagem inicia o OpenTelemetry com o exporter desligado (`TRACE_EXPORTER=none`); nada sai do container. Quando houver um Collector no Compose, `TRACE_EXPORTER=otlp` e `TRACE_OTLP_ENDPOINT=http://<serviço>:4318/v1/traces` (só destinos do próprio ambiente são aceitos).
- **Senhas e `DATABASE_URL`:** as URLs do dono (migração) e do usuário de execução (API) são montadas a partir dessas variáveis, apontando para o host interno `postgres`. Por isso, as senhas devem usar só letras, dígitos, `-`, `_` e `.`.
- **Ambiente existente:** quem já tem `.env` precisa acrescentar `RUNTIME_DB_USER` e `RUNTIME_DB_PASSWORD`; sem elas, `config` e `up` falham com a mensagem "defina … no .env". O volume de dados não é alterado: o próximo `up` cria o usuário de execução e concede os privilégios.
- **Segredos fora das imagens:** nenhum segredo entra nas imagens. As variáveis são fornecidas só quando os containers rodam.

## Worker do PIX Automático (DEV-056)

O serviço `worker` sobe com `docker compose up`, conecta pelo mesmo usuário de execução da API e não publica porta. A cada ciclo (30 s) gera as competências e atualiza a elegibilidade de cada turma ativa e não pausada e reivindica as ocorrências vencidas e paga cada uma pelo núcleo financeiro da API, numa única transação: paga (aparece nos extratos das duas contas), rejeitada com o motivo (saldo insuficiente, conta bloqueada, cliente desativado) ou, com bloqueio de integridade, mantida vencida até a liberação. A varredura do facilitador pede um ciclo imediato, consultado a cada 1 s. A pausa por turma é feita pelo facilitador na API. Falha técnica (banco indisponível, contenção, tempo esgotado) nunca vira pagamento nem rejeição: a ocorrência continua vencida e é tentada de novo depois de 1 min e, depois, de 5 min, até 3 tentativas dentro de 24 h contadas da primeira falha; esgotadas, com falha permanente ou com a janela vencida, fica suspensa até o facilitador pedir nova série pela API. Intervalo, lease, lote, sondagem e recuperação ficam no `environment` do serviço (`WORKER_CYCLE_SECONDS`, `WORKER_LEASE_SECONDS`, `WORKER_CLAIM_BATCH`, `WORKER_WAKE_POLL_MS`, `WORKER_RETRY_ATTEMPTS`, `WORKER_RETRY_FIRST_DELAY_SECONDS`, `WORKER_RETRY_NEXT_DELAY_SECONDS`, `WORKER_RECOVERY_WINDOW_SECONDS`, `WORKER_OUTBOX_BATCH`, `WORKER_OUTBOX_ATTEMPTS`, `WORKER_OUTBOX_RETRY_SECONDS`), com limites validados na partida (README da API). Logs: `docker compose logs -f worker`. `docker compose stop worker` envia SIGTERM: o worker não começa trabalho novo, conclui o que já reivindicou e fecha a conexão (até 30 s). Duas instâncias não reivindicam a mesma ocorrência. A cada volta do laço (sondagem de 1 s) o worker também entrega um lote dos eventos internos do PIX Automático como notificações aos clientes, de todas as turmas, inclusive pausadas: entrega repetida não duplica notificação, e falha técnica é tentada de novo com espera crescente (`WORKER_OUTBOX_BATCH`, `WORKER_OUTBOX_ATTEMPTS`, `WORKER_OUTBOX_RETRY_SECONDS`, limites no README da API). A entrega não movimenta saldo.

## Primeiro acesso (DEV-019)

O `up` não cria identidades. Com o ambiente no ar, o operador (na instalação local, você) prepara o acesso:

```sh
scripts/admin.sh bootstrap --alias minha-turma --email facilitador@example.test       # workspace, facilitador e vínculo
scripts/admin.sh customer create --alias minha-turma --email cliente@example.test     # cliente sintético, sem conta
scripts/admin.sh                                                                      # lista os comandos
```

- **Senha:** digitada duas vezes, sem eco; para automação, uma linha na entrada padrão. Não há argumento nem variável para ela, e não existe senha padrão. 12 a 128 caracteres. Use dados fictícios.
- **Repetir é seguro:** `bootstrap` não pede nem altera senha existente e não reverte facilitador desativado ou vínculo revogado.
- **Senha esquecida:** facilitador, `scripts/admin.sh facilitator reset --email ...`; cliente, pelo facilitador vinculado na API. A credencial temporária aparece uma única vez, vale 24 h e obriga a trocar a senha; a senha e as sessões anteriores deixam de valer na hora.
- **Bloqueio por divergência (DEV-044):** `scripts/admin.sh reconcile --alias minha-turma` reconcilia a turma e bloqueia o que estiver divergente; `scripts/admin.sh integrity list --alias minha-turma` lista os bloqueios; `scripts/admin.sh integrity release --alias minha-turma (--account <conta> | --workspace) --justification "..."` libera só depois de uma reconciliação nova consistente para o escopo. Detalhes no README da API.
- **Códigos de saída:** 0 sucesso ou sem mudança; 1 falha; 2 uso ou entrada inválida; 3 já existe, não existe ou estado impede.
- **Serviço `admin`:** conecta como dono do banco, só durante o comando; não sobe com `up` e não publica porta. Para outro projeto: `COMPOSE_ENV_FILES=/caminho/smoke.env scripts/admin.sh --project finbank-v2-smoke ...`.

## Ambiente educacional (DEV-023)

O `compose.yaml` declara `FINBANK_ENVIRONMENT=ISOLATED` para a API: cada instância é de uma pessoa, porque as portas só existem em `127.0.0.1`. Isso permite, quando existirem, defeitos educacionais restritos a ambiente isolado. Uma instalação usada por várias pessoas precisa declarar `SHARED` (na API, a variável ausente já vale `SHARED`). O `verify.sh` exige `ISOLATED` junto com as portas em loopback.

## Web e API na mesma origem (DEV-021)

Abra `http://127.0.0.1:18080`. O nginx do serviço `web` encaminha só `/api/` para `api:3000`, preservando o `Host` (exigido pelo modo HTTP local), e envia CSP restrita. A web sobe sem a API e mostra indisponibilidade enquanto ela faltar. Nada a acrescentar no `.env`. A porta da API continua disponível para automação.

Jornadas reais no navegador, em projeto descartável (alteram senhas, criam turmas, clientes, solicitações, códigos de inscrição e créditos definitivos, e mudam e restauram política e data na turma informada): no `finbank-v2-web`, `npm run test:e2e:stack` com as variáveis `STACK_*` do README dele.

## Comandos

```sh
docker compose config --quiet          # valida a configuração
docker compose up -d --build --wait    # constrói e sobe tudo
docker compose ps -a                   # estado (api/worker/web "healthy"; migrate "Exited (0)")
curl http://127.0.0.1:13000/health/live    # API viva → {"status":"ok"}
curl http://127.0.0.1:13000/health/ready   # API pronta → {"status":"ok","checks":{"database":"up"}} (503 se o banco cair)
curl http://127.0.0.1:18080/           # web
docker compose logs -f api             # logs
scripts/down.sh                        # para e remove os containers, PRESERVANDO os dados
```

- **Dados preservados por padrão:** `scripts/down.sh` (ou `docker compose down`, sem `-v`) mantém o volume `finbank-v2_postgres-data`. O `down.sh` recusa `-v` e `--volumes`.
- **Migrações:** são reaplicadas a cada `up`, de forma idempotente.

## Verificação estática (DEV-007)

```sh
scripts/verify.sh   # contrato web → API idêntico nos dois repositórios, compose config com .env.example (passa) e sem segredos (falha), bash -n e shellcheck (koalaman/shellcheck:v0.11.0 via Docker), imagens base na recomendação de limpeza e recomendação só de leitura
```

Não sobe containers nem toca volumes.

## Recomendação de limpeza (DEV-043)

Depois das execuções locais (fim de aula, smokes, testes da API, falta de disco), veja o que o FinBank V2 deixou no Docker e o que pode ser limpo:

```sh
scripts/cleanup-advice.sh                       # projeto principal finbank-v2 (ou COMPOSE_PROJECT_NAME)
scripts/cleanup-advice.sh --project finbank-v2-turma   # outro projeto principal finbank-v2-<sufixo>
```

- **Só recomenda:** o script lista e mede, e imprime os comandos de limpeza para você revisar e copiar. Ele **não remove nada** e não acessa a rede.
- **Grupos:**
  1. imagens de projetos descartáveis (`finbank-v2-<sufixo>`), que são reconstruídas no próximo smoke;
  2. imagens do projeto principal, se ele não estiver no ar (com o ambiente no ar, o script pede `scripts/down.sh` antes);
  3. containers parados dos projetos FinBank V2 e dos testes da API (testcontainers);
  4. dados de projetos descartáveis, pelo `reset-data.sh` de cada projeto;
  5. dados do projeto principal, **só informados**;
  6. imagens órfãs;
  7. cache de build;
  8. imagens base do V2, sempre mantidas.
- **Comandos globais:** `docker image prune` e `docker builder prune` afetam **todos** os projetos da máquina, e a saída avisa isso.
- **Nunca recomendados:** containers em execução, imagens base do V2 e recursos de outros projetos (identificados pelo rótulo `com.docker.compose.project` e pelo padrão `finbank-v2(-sufixo)`).
- **Código de saída:** 0, mesmo com recomendações; 1 com o Docker indisponível; 2 com argumento ou projeto inválido.
- **Plataformas:** macOS e Linux, inclusive o Bash 3.2 do macOS. No Windows, use o WSL 2 ou o Git Bash, com o Docker Desktop.
- **Versão verificada:** Docker 29.7.2 e Compose 5.5.1.
- **Teste do script:** `scripts/test-cleanup-advice.sh` cria projetos Compose descartáveis (a partir de `postgres:18.6-alpine` local, sem pull), confere a saída e remove tudo o que criou. Ele sobe containers e por isso não faz parte do `verify.sh`.

Exemplo de trecho da saída:

```text
1. Imagens de projetos descartáveis (smokes e testes finbank-v2-<sufixo>)
  4 imagem(ns), ~2.6 GB: finbank-v2-smoke-admin:latest finbank-v2-smoke-api:latest ...
  Recomendação: docker image rm finbank-v2-smoke-admin:latest finbank-v2-smoke-api:latest ...
  Impacto: voltam a ser construídas no próximo smoke.
```

## Operação destrutiva (separada e explícita)

```sh
scripts/reset-data.sh                                        # só mostra o que seria apagado; não remove nada (exit 1)
scripts/reset-data.sh --confirm-destroy-finbank-v2-data      # APAGA os containers, a rede e o volume do projeto finbank-v2
scripts/reset-data.sh --confirm-destroy-finbank-v2-data --project finbank-v2-smoke   # outro projeto finbank-v2-*
```

- **Projetos aceitos:** o script só aceita `finbank-v2` ou `finbank-v2-<sufixo>`.
- **Autorização:** não execute o reset no ambiente persistente sem autorização explícita. Use `docker compose down -v` diretamente só em projetos descartáveis.

## Smoke em projeto descartável

Para validar sem tocar no ambiente persistente, use outro nome de projeto, outro arquivo de variáveis e outras portas:

```sh
docker compose -p finbank-v2-smoke --env-file /caminho/smoke.env up -d --build --wait
# ... verificações ...
COMPOSE_ENV_FILES=/caminho/smoke.env scripts/reset-data.sh --confirm-destroy-finbank-v2-data --project finbank-v2-smoke
```

As imagens construídas (`finbank-v2-<projeto>-api`, `-migrate` e `-web`) continuam no cache local. `scripts/cleanup-advice.sh` mostra o que pode ser removido e os comandos exatos.
