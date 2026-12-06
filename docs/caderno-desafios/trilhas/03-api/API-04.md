# API-04: Validação e erros

[Voltar à trilha](README.md)

- **Trilha:** API
- **Nível:** intermediário

## Objetivo

Testar a fronteira de entrada da API: os formatos aceitos e recusados, o formato padronizado dos erros, a correlação entre um pedido e os registros técnicos, e o cuidado de não devolver dados sensíveis nas mensagens.

## Pré-requisitos

- API-03 concluído.
- Ler, em [Contratos públicos](../../../guia-funcional/14-contratos-publicos.md), **Valores**, **Erros** e **Correlação**.
- Uma turma nova com dois clientes com saldo e chaves PIX.

## Passos

1. **Valores:** na revisão de um PIX, envie valores em formatos diferentes: inteiro, uma casa decimal, vírgula, número sem aspas, zero, negativo, três casas. Anote quais são aceitos e quais são recusados, e se algum é arredondado.
2. **Formato de erro:** para três erros diferentes (validação, falta de sessão, conflito), registre o corpo inteiro e o cabeçalho `Content-Type`. Identifique os campos comuns a todos.
3. **Campos recusados:** num erro de validação, veja como a API indica o campo com problema. Teste também um campo a mais, não previsto.
4. **Correlação:** mande o cabeçalho `X-Correlation-ID` com um valor seu num pedido com sucesso e num com erro. Confira onde o valor volta. Teste também um valor fora do formato aceito.
5. **Dados sensíveis:** provoque erros com dados que não deveriam voltar na resposta, como um CPF inválido numa solicitação de abertura de conta ou uma senha errada na entrada. Confira se algum valor enviado aparece no erro.

## Entregáveis

- `plano-de-teste.md`: com o [modelo](../../modelos/plano-de-teste.md), com uma tabela de formatos de valor e o registro de execução.
- Um relatório para cada divergência, dúvida ou melhoria, com o [modelo](../../modelos/relatorio-de-defeito.md).
- `autoavaliacao.md`: com o [modelo de autoavaliação](../../modelos/autoavaliacao.md).

## Ajuda 1

O formato de erro segue o padrão Problem Details (RFC 9457). A seção **Erros** do guia mostra um exemplo e explica os campos estáveis. A seção **Correlação** diz o formato aceito para `X-Correlation-ID`. Com curl, `-i` mostra os cabeçalhos da resposta.

## Ajuda 2

Separe o que é estável do que é texto para pessoas:

| Campo | Estável para teste? | Por quê |
|---|---|---|
| `status` | | |
| `code` | | |
| `title` | | |
| `correlationId` | | |

Para os valores, use partição de equivalência, como no TF-01: uma classe por formato, e um representante de cada.

## Critérios de conclusão

- Pelo menos sete formatos de valor testados, com aceito ou recusado e a observação sobre arredondamento.
- O formato de erro descrito a partir de três erros reais, com os campos comuns.
- A indicação do campo recusado e o campo a mais testados.
- A correlação testada com sucesso, com erro e com valor fora do formato.
- A conferência de dados sensíveis registrada.
- A autoavaliação está preenchida.

## Autoavaliação

- Por que a API recusa `"10"` em vez de entender `10.00`?
- Para que serve o `correlationId` para quem testa? E para quem dá suporte?
- Que risco existe quando uma mensagem de erro repete o dado enviado?
