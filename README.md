# finbank-v2-infra

Ambiente local da fundação do FinBank V2 (DEV-004; papéis separados no banco na DEV-012): Docker Compose com PostgreSQL, migração, API, worker do PIX Automático (DEV-056) e web. Este repositório é público. O ambiente completo precisa só dos repositórios públicos `finbank-v2-api` e `finbank-v2-web`. Não há infraestrutura de produção; a stack local de observabilidade é opcional (DEV-062).

**Para usar o FinBank V2** (o que é, instalação passo a passo e primeiro acesso), comece pelo [Guia Funcional](docs/guia-funcional/README.md). Para praticar qualidade de software com o ambiente, use o [Caderno de Desafios de QA](docs/caderno-desafios/README.md). Este README traz os detalhes técnicos.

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
- **Logs da API (DEV-046):** uma linha JSON por evento (`docker compose logs api`), sem dados pessoais nem segredos. O nível padrão é `info`; para mudar, defina `LOG_LEVEL` (`debug`, `info`, `warn`, `error` ou `silent`) no ambiente do serviço `api`. Coleta e retenção: stack de observabilidade (DEV-062), abaixo.
- **Traces da API (DEV-047):** a imagem inicia o OpenTelemetry com o exporter desligado (`TRACE_EXPORTER=none`); nada sai do container. Só o `compose.observability.yaml` liga o envio, para o Collector interno (DEV-062).
- **Stack de observabilidade (DEV-062):** opcional; `OBS_GRAFANA_ADMIN_USER` e `OBS_GRAFANA_ADMIN_PASSWORD` só são exigidas quando ela é usada. Veja a seção própria.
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

## Stack de observabilidade (DEV-062)

Opcional, local e para uma pessoa: OpenTelemetry Collector, Tempo (traces), Loki (logs), Prometheus (métricas da aplicação e dos próprios componentes) e Grafana, com as fontes de dados e os dashboards já provisionados. Sem o arquivo adicional nada muda: nenhum serviço a mais e a exportação da API e do worker desligada.

```sh
docker compose -f compose.yaml -f compose.observability.yaml up -d --build --wait   # sobe tudo, com a stack
# Grafana: http://127.0.0.1:13300 (GRAFANA_HOST_PORT), login com OBS_GRAFANA_ADMIN_USER e OBS_GRAFANA_ADMIN_PASSWORD do .env
scripts/down.sh                                                                     # para tudo, preservando os dados
```

- **Imagens fixadas:** `otel/opentelemetry-collector:0.166.0`, `grafana/tempo:3.1.1`, `grafana/loki:3.7.11`, `prom/prometheus:v3.16.0` e `grafana/grafana:13.3.2`. Configurações versionadas em `observability/`.
- **Fluxo:** a API e o worker enviam traces, logs e métricas por OTLP/HTTP ao Collector (`TRACE_EXPORTER`, `LOG_EXPORTER` e `METRIC_EXPORTER` iguais a `otlp`, definidos só neste arquivo), que repassa ao Tempo, ao Loki e ao Prometheus (recepção OTLP dele, `--web.enable-otlp-receiver`, só na rede interna). Os logs continuam iguais em `docker compose logs`; o Loki recebe a mesma linha JSON, já filtrada (README da API). O Prometheus também coleta as métricas internas do Collector, do Tempo, do Loki e dele mesmo.
- **Métricas da aplicação (DEV-063):** no Prometheus, com o serviço como `job` (`finbank-v2-api`, `finbank-v2-worker`) e o ambiente como `deployment_environment_name`; nomes como `finbank_pix_payments_total`, `finbank_http_server_request_duration_seconds_bucket`, `finbank_worker_cycles_total` e `finbank_backlog`. Lista e atributos no README da API. Sem labels de turma, cliente ou pagamento.
- **Dashboards (DEV-064):** na pasta "FinBank V2" do Grafana, versionados em `observability/grafana/dashboards/` e carregados por `observability/grafana/provisioning/dashboards/`; a interface não salva alterações nem exclui (mude o arquivo). Única variável: o ambiente. Ambos somam todas as turmas; investigar um caso individual é pelo Explore (logs e traces), ligado no topo dos dashboards.
  - **Técnico** (`finbank-tecnico`): disponibilidade observada, latência p50/p95/p99 (geral e p95 por rota declarada), requisições e erros por classe e por rota, falhas de persistência, novas tentativas, ciclos e idade do ciclo do worker, entregas e filas da outbox, memória e CPU da API, do worker e dos componentes da stack (o Grafana não é coletado) e alvos no ar.
  - **Domínio** (`finbank-dominio`): PIX concluídos e recusados, créditos educacionais, recusas por motivo, modalidades, ocorrências do PIX Automático por resultado e motivo, ocorrências aguardando, ritmo de processamento no tempo real (a data simulada é por turma e não aparece), preparações de turma e recusas por integridade.
  - **Disponibilidade sem meta:** o painel mostra a porcentagem de pedidos de `/api` sem 5xx nos últimos 5 minutos, os segundos desde o último envio da API e do worker e a idade do último ciclo (60 s é a referência do healthcheck, não uma meta). Sem envio do serviço há mais de 45 s (três envios de 15 s), os painéis dele ficam *sem dados*, nunca 0% ou 100%. Nenhuma meta, limiar colorido ou alerta: a meta depende de o ambiente ser 24/7 ou sob demanda, ainda não decidido.
  - **O que os dashboards não respondem:** valores em reais, dados por turma, cliente ou pagamento (não existem como métrica) e resultados oficiais (extrato, auditoria e reconciliação). Os contadores principais nascem em zero na partida da API e do worker (DEV-086), e as barras por motivo e modalidade só mostram o que ocorreu no período. As contagens são estimativas (`increase()` extrapola as pontas do período): valem a partir de cerca de 5 minutos no ar e podem diferir um pouco do extrato.
- **Exposição:** só o Grafana é publicado, em `127.0.0.1`. Collector, Tempo, Loki e Prometheus ficam na rede interna do projeto, sem porta no host.
- **Acesso:** o Grafana exige login com as credenciais do `.env`, sem valor padrão (sem elas, `config` e `up` com o arquivo adicional falham). Acesso anônimo, cadastro, criação de organizações, verificação de atualizações, notícias, instalação de plugins, snapshots externos e estatísticas de uso ficam desligados. As fontes de dados não são editáveis pela interface.
- **Correlação:** no Grafana, um trace do Tempo abre os logs do mesmo `traceId` no Loki, e o `traceId` de um log abre o trace no Tempo.
- **Índices do Loki:** só `service_name`, `deployment_environment_name` e `level`. Os demais campos ficam no corpo da linha, pesquisável com `|=` ou `| json`.
- **Retenção (expiração automática):** logs `OBS_LOGS_RETENTION` (padrão `168h`), traces `OBS_TRACES_RETENTION` (padrão `72h`), métricas `OBS_METRICS_RETENTION` (padrão `15d`) com teto de disco `OBS_METRICS_MAX_SIZE` (padrão `1GB`). Os dados ficam nos volumes `tempo-data`, `loki-data`, `prometheus-data` e `grafana-data` do projeto.
- **Limites de recursos:** 256 MB (Collector) ou 512 MB (Tempo, Loki, Prometheus e Grafana) e meia CPU por serviço. Medição (DEV-063, 2026-12-04), logo depois das 12 jornadas da web com a stack ligada: Collector 50 MB, Grafana 62 MB, Prometheus 147 MB, Loki 212 MB e Tempo 216 MB, todos abaixo de 50% do limite e com CPU abaixo de 4%; volumes com 4,1 MB (traces), 0,6 MB (logs), 0,4 MB (métricas) e 1,6 MB (Grafana). Limites mantidos; a medição é um retrato depois da carga de uma aula simulada, não um pico garantido. Com os dashboards (DEV-064), o Grafana atingiu o limite de 256 MB várias vezes e, ao ser reiniciado com dados já gravados, foi encerrado por falta de memória em ciclo (10 reinícios); por isso passou a 512 MB, com o qual volta saudável e usa cerca de 345 MB de memória do processo logo após a partida. Os demais limites seguem iguais.
- **Falha da stack:** a API e o worker não dependem dela para subir nem para operar. Com o Collector fora, o envio falha e é descartado, sem efeito em respostas, saldos, pagamentos ou auditoria.
- **Só uso local:** sem HTTPS no Grafana e sem controle de acesso por turma (quem entra vê a telemetria de todas as turmas). Não use em ambiente compartilhado nem publique a porta em rede.
- **Teste da verificação dos dashboards:** `scripts/test-check-dashboards.sh` aprova os dashboards versionados e exige recusa de cópias alteradas em pasta temporária (label de turma, métrica desconhecida, editável, outro datasource, PromQL inválido, variável extra, legenda com label não permitido, limiar colorido, link externo, JSON inválido).
- **Verificação de ponta a ponta:** `scripts/verify-observability.sh --project finbank-v2-<sufixo> --env-file /caminho/obs.env` sobe tudo num projeto descartável novo, faz pedidos reais e confere: trace da API e do worker no Tempo, log com o mesmo `traceId` no Loki, só os índices permitidos, alvos do Prometheus no ar, métricas da API e do worker no Prometheus só com labels permitidos, login exigido e fontes de dados saudáveis no Grafana, dashboards provisionados que o Grafana se recusa a excluir, toda consulta dos painéis executando no Prometheus (com séries nos painéis técnicos principais), disponibilidade da API *sem dados* com a API parada, e API e worker operando com o Collector parado e o envio retomado na volta. Ao terminar, remove os containers, a rede e os volumes desse projeto (`--keep` mantém tudo para inspeção). Recusa o projeto `finbank-v2` e projetos que já existam. Sobe containers e por isso não faz parte do `verify.sh`.

- **Dados preservados por padrão:** `scripts/down.sh` (ou `docker compose down`, sem `-v`) mantém o volume `finbank-v2_postgres-data` e os da stack de observabilidade. O `down.sh` recusa `-v` e `--volumes` e também para os containers da stack (`--remove-orphans`).
- **Migrações:** são reaplicadas a cada `up`, de forma idempotente.

## Verificação estática (DEV-007)

```sh
scripts/verify.sh   # contrato web → API idêntico nos dois repositórios, compose config com .env.example (passa) e sem segredos (falha), bash -n e shellcheck (koalaman/shellcheck:v0.11.0 via Docker), imagens base na recomendação de limpeza e recomendação só de leitura; stack de observabilidade só com o arquivo adicional, apenas o Grafana publicado em 127.0.0.1 e senha do Grafana obrigatória; dashboards conferidos por `scripts/check-dashboards.sh` (uid, não editáveis, datasource provisionado, só métricas e labels permitidos, sem limiares nem alertas, sintaxe PromQL pelo promtool de prom/prometheus:v3.16.0, regras em node:24.21.0-bookworm-slim); links relativos dos documentos por `scripts/check-doc-links.sh`
```

Não sobe containers nem toca volumes. Os links relativos dos arquivos Markdown, inclusive os do Guia Funcional, são conferidos por `scripts/check-doc-links.sh` (DEV-067), na mesma imagem Node, sem rede: destino inexistente, âncora sem título correspondente e link para fora deste repositório são recusados (outros repositórios são citados em texto, porque o link não funcionaria num clone isolado nem no GitHub). `scripts/test-check-doc-links.sh` aprova os documentos versionados e exige recusa de um link quebrado, um link para fora do repositório e uma âncora inexistente, em pastas temporárias.

## Integração contínua (DEV-074)

`.github/workflows/verify.yml` roda `scripts/verify.sh` a cada push para `main` e em pull request. Como o script compara o pacto da web com a cópia da API e lê os Dockerfiles e contextos de build dos dois, o workflow clona `finbank-v2-api` e `finbank-v2-web` (públicos, ramo `main`) ao lado, como na convenção de checkout. Se a web mudar o pacto antes de a API receber a cópia, a verificação fica vermelha até as duas coincidirem. Sem segredos, só com permissão de leitura e com as actions fixadas por SHA de commit. Não sobe a aplicação, não publica nem implanta nada.

## Jornadas no ambiente completo (DEV-077)

`scripts/stack-journeys.sh --project finbank-v2-<sufixo> --env-file /caminho/jornadas.env [--keep]` roda as jornadas `test:e2e:stack` do `finbank-v2-web` vizinho contra o Compose:

1. sobe um projeto descartável novo com `up -d --build --wait`;
2. cria a turma `turma-jornada`, o facilitador `facilitador@example.test` e o cliente `cliente@example.test` com `scripts/admin.sh` (senha pela entrada padrão);
3. roda as jornadas com as variáveis `STACK_*` (endereço pela `WEB_HOST_PORT` do arquivo);
4. remove containers, rede e volumes do projeto, inclusive em falha (`--keep` mantém tudo para inspeção). As imagens construídas ficam no cache local; veja a recomendação de limpeza.

- **Recusas:** o projeto `finbank-v2`, nomes fora do padrão `finbank-v2-<sufixo>`, projetos que já têm containers ou volumes, arquivo de ambiente ausente e o `finbank-v2-web` sem `npm ci` e `npx cypress install`.
- **Senha da jornada:** vem de `STACK_PASSWORD` no ambiente ou é gerada pelo script; nunca é argumento nem é impressa.
- **Em falha:** mostra o estado dos serviços e as últimas 200 linhas dos logs da migração, da API, do worker e da web, e devolve o código de saída.
- **Fora do `verify.sh`:** sobe containers. As jornadas trocam senhas, por isso cada execução usa um projeto novo.

**Pelo GitHub, só com disparo manual:** `.github/workflows/stack.yml` ("Jornadas no ambiente completo"), na aba Actions, em **Run workflow**. Nunca roda sozinho: nem em push, nem em pull request, nem por agendamento.

- **Entradas:** o ramo do `finbank-v2-api` e o do `finbank-v2-web` (padrão `main`). O ramo do infra é o escolhido no próprio botão. Ramos incompatíveis entre si fazem a execução falhar, com o aviso do Compose ou das jornadas.
- **Execução:** clona os três repositórios públicos, instala as dependências da web e o Cypress, gera um `.env` a partir do `.env.example` com senhas aleatórias mascaradas no log e chama o script com o projeto `finbank-v2-ci`. Uma execução por vez, com teto de 45 minutos.
- **Segurança:** sem segredos, só com permissão de leitura e com as actions fixadas por SHA de commit. As entradas só escolhem o ramo do checkout. Não publica nem implanta nada.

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
scripts/reset-data.sh --confirm-destroy-finbank-v2-data      # APAGA os containers, a rede e os volumes do projeto finbank-v2
scripts/reset-data.sh --confirm-destroy-finbank-v2-data --project finbank-v2-smoke   # outro projeto finbank-v2-*
```

- **Projetos aceitos:** o script só aceita `finbank-v2` ou `finbank-v2-<sufixo>`.
- **Volumes removidos:** todos os volumes com o rótulo do projeto, inclusive os da stack de observabilidade (traces, logs, métricas e Grafana).
- **Autorização:** não execute o reset no ambiente persistente sem autorização explícita. Use `docker compose down -v` diretamente só em projetos descartáveis.

## Smoke em projeto descartável

Para validar sem tocar no ambiente persistente, use outro nome de projeto, outro arquivo de variáveis e outras portas:

```sh
docker compose -p finbank-v2-smoke --env-file /caminho/smoke.env up -d --build --wait
# ... verificações ...
COMPOSE_ENV_FILES=/caminho/smoke.env scripts/reset-data.sh --confirm-destroy-finbank-v2-data --project finbank-v2-smoke
```

As imagens construídas (`finbank-v2-<projeto>-api`, `-migrate` e `-web`) continuam no cache local. `scripts/cleanup-advice.sh` mostra o que pode ser removido e os comandos exatos.
