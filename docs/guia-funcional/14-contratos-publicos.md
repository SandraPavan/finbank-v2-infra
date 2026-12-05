# 14. Contratos públicos

[Voltar ao índice](README.md)

Para testar o FinBank V2 além da tela, você pode chamar a API diretamente e automatizar a web. Este capítulo explica os contratos que o sistema oferece para isso. Os detalhes completos ficam nos READMEs dos repositórios `finbank-v2-api` e `finbank-v2-web`.

## Especificação da API (OpenAPI)

A API publica a própria especificação, no formato OpenAPI 3.1:

```sh
curl http://127.0.0.1:13000/api/v1/openapi.json
```

O mesmo endereço funciona pela web, em `http://127.0.0.1:18080/api/v1/openapi.json`. Você pode importar o arquivo numa ferramenta de API, como Postman, Insomnia ou Bruno, para ver todas as rotas, os campos e as respostas. O README da API descreve as regras de cada rota.

## Entrar pela API

A API usa sessão por cookie, com proteção contra falsificação de pedidos (CSRF). Na instalação local, as rotas de entrada só atendem pelo endereço da própria máquina (`127.0.0.1` ou `localhost`).

O fluxo tem três passos:

1. Pedir um token CSRF, guardando os cookies num arquivo (`jar`).
2. Entrar, mandando o token no cabeçalho `X-CSRF-Token`. A resposta traz um token novo.
3. Usar o token novo em todo `POST` seguinte. As consultas (`GET`) só precisam do cookie.

```sh
API=http://127.0.0.1:13000/api/v1

curl -c jar -b jar $API/auth/csrf
# {"csrfToken":"<token-1>"}

curl -c jar -b jar -H 'X-CSRF-Token: <token-1>' -H 'Content-Type: application/json' \
  -d '{"alias":"turma-exemplo","email":"ana@example.test","password":"<senha da ana>"}' \
  $API/auth/customer/login
# {"identityId":"...","profile":"CUSTOMER","workspaceId":"...","passwordChangeRequired":false,...,"csrfToken":"<token-2>"}

curl -b jar $API/accounts/me
# {"accountId":"...","status":"ACTIVE","integrityHold":false,"balance":"100.00","currency":"BRL"}
```

- O facilitador entra por `$API/auth/facilitator/login`, sem o `alias`.
- Um cliente com credencial temporária precisa trocar a senha antes (`passwordChangeRequired: true`). Troque pela tela ou pela rota `auth/password/recovery`.
- Depois de 5 falhas de entrada em 15 minutos, a API pede espera, com a resposta 429 e o cabeçalho `Retry-After`.

## Valores

- A API recebe e devolve valores como **texto decimal com exatamente duas casas**, como `"100.00"`, nunca como número JSON. Por dentro, guarda centavos inteiros.
- Um valor fora do formato, como `"10"`, `"10.5"`, `"10,50"` ou `10.5` sem aspas, é recusado, e não arredondado.

## Erros

Todo erro segue o formato Problem Details (RFC 9457), com o tipo `application/problem+json`:

```json
{"type":"urn:finbank:problem:idempotency_conflict","title":"Chave de idempotência já usada com outro conteúdo","status":409,"code":"IDEMPOTENCY_CONFLICT","correlationId":"..."}
```

- **`code`** é estável: use-o nos testes, em vez do `title`, que é texto para pessoas.
- **`correlationId`** identifica o pedido. É o mesmo "Código para suporte" que a tela mostra num erro inesperado, e serve para achar o pedido nos registros técnicos ([Observabilidade](15-observabilidade.md)).
- Os erros nunca repetem os valores enviados: um CPF ou uma senha recusados não voltam na resposta.
- Erros de validação (400 `VALIDATION_ERROR`) trazem a lista dos campos recusados.

Exemplos observados:

| Situação | Status e `code` |
|---|---|
| Sem sessão | 401 `AUTH_SESSION_REQUIRED` |
| `POST` sem o cabeçalho CSRF | 403 `CSRF_VALIDATION_FAILED` |
| Chave CPF sem CPF no cadastro | 422 `PIX_KEY_DATA_UNAVAILABLE` |
| Mesma chave de idempotência com outro corpo | 409 `IDEMPOTENCY_CONFLICT` |

A lista de códigos de cada rota está na especificação OpenAPI e no README da API.

## Idempotência

As operações que cadastram ou movimentam, como chave PIX, PIX, crédito educacional e pedido de PIX Automático, exigem o cabeçalho `Idempotency-Key`: um texto seu, de 8 a 128 caracteres (`A-Z`, `a-z`, `0-9`, `-` e `_`), que identifica a intenção.

```sh
curl -b jar -H 'X-CSRF-Token: <token-2>' -H 'Content-Type: application/json' \
  -H 'Idempotency-Key: exemplo-chave-0001' -d '{"type":"RANDOM"}' $API/pix/keys
# 201 {"id":"...","type":"RANDOM","value":"...","status":"ACTIVE",...}
```

- **Mesma chave e mesmo corpo:** devolve o resultado gravado, sem fazer de novo. No exemplo, a repetição responde 200 com a mesma chave PIX.
- **Mesma chave e outro corpo:** 409 `IDEMPOTENCY_CONFLICT`.
- **Chave nova:** é outra intenção.

Assim, repetir um pedido depois de uma resposta perdida é seguro. A tela usa o mesmo mecanismo.

## Correlação

Você pode mandar o seu próprio identificador no cabeçalho `X-Correlation-ID`, de 8 a 64 caracteres (`A-Z`, `a-z`, `0-9`, `.`, `_` e `-`). A API devolve o mesmo valor no cabeçalho da resposta e no `correlationId` do erro, e o usa nos registros técnicos. Sem o cabeçalho, a API gera um.

## Seletores para automação da web

A web marca os elementos com o atributo `data-testid`, que é **contrato para automação**: as mudanças são registradas no README do `finbank-v2-web`, na lista de seletores. Prefira esses seletores aos textos e às classes de estilo, que podem mudar.

Convenções:

- campos: `field-<campo>`, como `field-email` e `field-password`;
- erros de campo: `error-<campo>`;
- tipos de chave PIX: `pix-key-type-<TIPO>` no cadastro, `pix-type-<TIPO>` no envio e `receive-key-<TIPO>` em receber com código, com `CPF`, `PHONE`, `EMAIL` ou `RANDOM`;
- filtros de período: `<prefixo>-filter`, `<prefixo>-apply` e `<prefixo>-clear`, com os campos `field-<prefixo>-from` e `field-<prefixo>-to`.

A lista completa de campos e o restante das convenções estão no README da web.

## Relógio simulado

Cada turma tem a sua data do ambiente. Pela API, o facilitador consulta e muda a data em `$API/facilitator/workspaces/<id-da-turma>/clock`:

- a consulta devolve `date`, `revision` e `timeZone`;
- a mudança envia `{"baseRevision": <revisão atual>, "date": "AAAA-MM-DD"}`;
- revisão desatualizada dá 409 `CLOCK_CONFLICT`; data fora de 2000-01-01 a 2099-12-31 dá 422 `CLOCK_DATE_INVALID`; avanço acima de 366 dias dá 422 `CLOCK_STEP_TOO_LARGE`. Voltar a data é livre.

O `<id-da-turma>` aparece na lista de turmas do facilitador (`GET $API/facilitator/workspaces`) e no endereço da tela da turma (`/facilitador/workspaces/<id-da-turma>`). Os efeitos da data estão em [Facilitador](11-facilitador.md#configurações-da-turma) e no [PIX Automático](10-pix-automatico.md).

**Para testar:** os contratos da especificação contra as respostas reais, a repetição idempotente com corpos iguais e diferentes, o CSRF ausente ou trocado, um cliente tentando rotas do facilitador, e a mesma rota com dados de duas turmas.

Próximo: [Observabilidade](15-observabilidade.md).
