# 6. Problemas comuns

[Voltar ao índice](README.md)

Para cada problema: como ele aparece e o que fazer. Todos os comandos rodam na pasta `finbank-v2-infra`.

## Porta ocupada

**Como aparece:** o `docker compose up` falha com uma mensagem do Docker sobre uma das portas (15432, 13000 ou 18080), como "ports are not available" e "address already in use".

**O que fazer:** outro programa já usa a porta. Troque a porta no `.env` (`POSTGRES_HOST_PORT`, `API_HOST_PORT` ou `WEB_HOST_PORT`) e suba de novo. Depois, use a porta nova nos endereços deste guia.

## `.env` ausente ou incompleto

**Como aparece:** o `docker compose up` falha com uma mensagem como `defina POSTGRES_PASSWORD no .env`.

**O que fazer:** crie o arquivo com `cp .env.example .env`, se ainda não existir, e preencha a variável citada. Veja o passo 2 da [Instalação](04-instalacao.md).

## Serviço que não fica saudável

**Como aparece:** o `docker compose up -d --build --wait` termina com erro, ou o `docker compose ps -a` mostra um serviço com `unhealthy`, `restarting` ou o `migrate` com `Exited` diferente de `(0)`.

**O que fazer:**

1. Veja os registros do serviço, por exemplo `docker compose logs migrate` ou `docker compose logs api`.
2. Causas frequentes:
   - `RUNTIME_DB_USER` igual a `POSTGRES_USER` ou fora do formato (3 a 63 caracteres `a-z`, `0-9` ou `_`). Mantenha o valor do `.env.example` se não tiver motivo para mudar.
   - `RUNTIME_DB_PASSWORD` com menos de 16 caracteres ou com caracteres além de letras, números, `-`, `_` e `.`.
   - Pouca memória ou disco para o Docker. Veja a [limpeza do Docker](04-instalacao.md#7-liberar-espaço-no-docker).
3. Corrija e rode de novo o `docker compose up -d --build --wait`.

As regras completas das variáveis estão na seção "Configuração" do [README deste repositório](../../README.md).

## Senha esquecida

- **Facilitador:** o operador roda `scripts/admin.sh facilitator reset --email <e-mail do facilitador>` e recebe uma credencial temporária.
- **Cliente:** o facilitador usa **Emitir credencial temporária** na lista de **Clientes** da turma.

No próximo acesso com a credencial, a tela pede uma senha nova. Veja o [Primeiro acesso](05-primeiro-acesso.md#senha-esquecida).

## Não consigo entrar

**Como aparece:** "Não foi possível entrar. Confira os dados e tente novamente."

**O que fazer:**

- Confira o e-mail e a senha.
- Cliente: confira se está na turma certa. A tela "Entrar" mostra o código da turma no topo. Um cliente só entra na turma em que foi cadastrado.
- Facilitador: entre pelo **Sou facilitador**, e não pela tela de um código de turma.
- Credencial temporária: ela serve uma vez e tem prazo. Se já foi usada ou venceu, peça outra.

Depois de muitas tentativas erradas, a tela pede para esperar: "Muitas tentativas. Tente novamente em … segundos."

## Tela "Indisponível"

**Como aparece:** a tela mostra "Indisponível" e "Serviço indisponível no momento. Tente novamente em instantes.", com o botão **Tentar novamente**.

**O que fazer:** a web está no ar, mas a API não responde.

1. Rode `docker compose ps -a` e confira se a `api` está `healthy`.
2. Se o ambiente estava parado, suba com `docker compose up -d --build --wait`.
3. Se a `api` estiver `unhealthy`, veja `docker compose logs api` e `docker compose logs postgres`: a API fica indisponível enquanto o banco estiver fora e volta sozinha quando ele retorna.
4. Clique em **Tentar novamente**.

## A tela não abre

**Como aparece:** o navegador não encontra `http://127.0.0.1:18080`.

**O que fazer:** confira se o ambiente está no ar com `docker compose ps -a` e se você usa a porta do seu `.env`. Use `127.0.0.1` ou `localhost` na própria máquina: o ambiente não atende por outro endereço.

## Comecei errado e quero recomeçar

Há dois caminhos:

- **Só uma turma:** o facilitador usa [Reiniciar turma](11-facilitador.md#reiniciar-turma). A turma recomeça com o mesmo código e clientes novos; a anterior fica arquivada, para consulta. As outras turmas e o resto do ambiente não mudam.
- **O ambiente inteiro:** use o [recomeçar do zero](04-instalacao.md#6-recomeçar-do-zero). Lembre que essa operação apaga todos os dados do ambiente.
