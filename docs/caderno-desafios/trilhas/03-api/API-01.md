# API-01: Contrato

[Voltar à trilha](README.md)

- **Trilha:** API
- **Nível:** intermediário

## Objetivo

Ler uma especificação OpenAPI como fonte de regras de teste e conferir se a API real cumpre o que a especificação promete. O contrato é o que outros sistemas, e a sua automação, vão usar.

## Pré-requisitos

- Ler [Contratos públicos](../../../guia-funcional/14-contratos-publicos.md), seções **Especificação da API** e **Entrar pela API**.
- Uma turma preparada com dois clientes, e as credenciais do facilitador.

## Passos

1. Baixe a especificação: `curl http://127.0.0.1:13000/api/v1/openapi.json -o openapi.json`. Abra num visualizador de OpenAPI ou leia o JSON.
2. Monte o **inventário de rotas**: método, caminho, quem pode usar (pública, cliente ou facilitador), se exige CSRF, se exige `Idempotency-Key`, e as respostas de erro previstas.
3. Identifique os **cabeçalhos** que a API usa e para que serve cada um.
4. Descreva o **formato de erro** previsto na especificação.
5. Escolha **três rotas**: uma de consulta do cliente, uma que movimenta ou cadastra, e uma do facilitador. Para cada uma:
   - chame a rota com um pedido válido e com pelo menos um inválido;
   - compare cada resposta com a especificação: status, campos, tipos, formatos e obrigatoriedade.
6. Registre as diferenças, se houver, e as partes da especificação que ficaram vagas.

## Entregáveis

- `inventario-rotas.md`: a tabela dos passos 2 e 3, e o formato de erro do passo 4.
- `plano-de-teste.md`: com o [modelo](../../modelos/plano-de-teste.md), os pedidos do passo 5 e o registro de execução.
- Um relatório para cada divergência, dúvida ou melhoria, com o [modelo](../../modelos/relatorio-de-defeito.md).
- `autoavaliacao.md`: com o [modelo de autoavaliação](../../modelos/autoavaliacao.md).

## Ajuda 1

Na especificação, procure as seções `paths` (as rotas), `components.parameters` (os parâmetros e cabeçalhos reutilizados), `components.schemas` (os formatos dos corpos) e `components.securitySchemes` (como a autenticação é descrita). Cada operação lista as respostas possíveis, inclusive os erros.

## Ajuda 2

Para comparar uma resposta com a especificação, use uma lista de conferência:

| Item | Especificação diz | Resposta real | Igual? |
|---|---|---|---|
| Status | | | |
| Campos obrigatórios | | | |
| Tipo de cada campo | | | |
| Formato (data, valor, uuid) | | | |
| Campos extras não previstos | | | |

Um validador de esquema JSON pode fazer essa conferência por você: é um passo natural para a trilha Automação.

## Critérios de conclusão

- O inventário cobre todas as rotas da especificação, com perfil, CSRF e `Idempotency-Key`.
- Os cabeçalhos e o formato de erro estão descritos.
- Três rotas comparadas com a especificação, com pedidos válidos e inválidos, campo a campo.
- Diferenças e trechos vagos estão registrados.
- A autoavaliação está preenchida.

## Autoavaliação

- O que a especificação diz que o guia não diz, e o contrário?
- Como você saberia, numa próxima versão, que o contrato mudou?
- Que parte do inventário você usaria primeiro numa automação?
