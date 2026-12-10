# OBS-02: Do código de suporte ao trace

[Voltar à trilha](README.md)

- **Trilha:** Observabilidade
- **Nível:** intermediário

## Objetivo

Sair de "deu erro" e chegar a "foi este pedido, às tantas horas, e parou nesta etapa". Você provoca recusas, acha cada pedido nos logs da API e lê o caminho dele no trace.

## Pré-requisitos

- OBS-01 concluído.
- Ler, em [Observabilidade](../../../guia-funcional/15-observabilidade.md#achar-um-pedido-nos-logs-e-no-trace), **Achar um pedido nos logs e no trace**, e, em [Contratos públicos](../../../guia-funcional/14-contratos-publicos.md), **Entrar pela API**, **Erros** e **Correlação**.
- A stack de observabilidade ligada e uma turma preparada com dois clientes com saldo.

## Passos

1. Planeje pelo menos **cinco pedidos à API** com resultados diferentes: uma consulta com sucesso, uma recusa de validação, uma recusa por regra de negócio, um pedido sem autorização e uma operação concluída, como um PIX. Escreva o que espera de cada um.
2. Faça os pedidos pela API, cada um com um `X-Correlation-ID` seu e legível. Anote o status, o `code` e o código devolvido.
3. Faça um dos pedidos com um `X-Correlation-ID` **fora do formato** do guia e outro **sem** o cabeçalho. Que código vale em cada caso?
4. Faça uma recusa **pela tela**. Sem um código na tela, que outras informações você tem para achar o pedido nos logs?
5. No Grafana, ache cada pedido nos logs da API. Anote a rota, o status, o `code` e a duração da linha.
6. Abra o trace de **três** pedidos: um com sucesso, um recusado e o PIX. Descreva as etapas de cada um, em ordem, e quanto durou cada uma.
7. Compare os três: onde o pedido recusado parou? Que etapas o PIX tem que a consulta não tem? Qual etapa levou mais tempo?
8. Escreva um **roteiro de investigação** de até dez linhas, para alguém que nunca usou o Grafana achar um pedido a partir do código.

## Entregáveis

- `investigacao-obs02.md`: a tabela de pedidos, as linhas de log, a descrição dos três traces, a comparação e o roteiro de investigação.
- Um [relatório](../../modelos/relatorio-de-defeito.md) para cada divergência, dúvida ou melhoria.
- `autoavaliacao.md`: com o [modelo de autoavaliação](../../modelos/autoavaliacao.md).

## Ajuda 1

Um código legível, como `obs02-saldo-0001`, é fácil de achar e de reconhecer. Logs e traces levam alguns segundos para chegar: se a busca vier vazia, espere e confira o período escolhido no Grafana.

## Ajuda 2

Leia um trace de fora para dentro: a barra mais longa é o pedido inteiro, e as de dentro são as etapas. Para cada uma, pergunte o que ela faz, quando começou e o que esperou terminar. O tempo que sobra no pedido, sem nenhuma etapa dentro, também é uma informação.

Para uma recusa vista só na tela, combine o horário, a rota provável e o status para estreitar a busca.

## Critérios de conclusão

- Pelo menos cinco pedidos com resultados diferentes, com esperado e obtido.
- Os casos do `X-Correlation-ID` (válido, fora do formato e ausente) foram testados.
- Cada pedido foi achado nos logs, ou há uma explicação do que se tentou.
- Três traces descritos, com as etapas em ordem e as durações.
- O roteiro de investigação foi seguido por outra pessoa, ou por você mesmo num pedido novo.
- A autoavaliação está preenchida.

## Autoavaliação

- Que informação faltou para investigar a recusa vista só na tela?
- Em que momento o trace disse algo que o log não dizia?
- O que você passaria a incluir nos seus relatórios de defeito depois deste desafio?
