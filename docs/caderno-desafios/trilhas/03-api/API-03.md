# API-03: Idempotência

[Voltar à trilha](README.md)

- **Trilha:** API
- **Nível:** intermediário

## Objetivo

Provar que repetir um pedido não faz a operação duas vezes. Num banco, uma resposta perdida seguida de nova tentativa não pode virar um pagamento em dobro. Você vai testar a regra e, principalmente, os efeitos no saldo e no extrato.

## Pré-requisitos

- API-02 concluído.
- Ler, em [Contratos públicos](../../../guia-funcional/14-contratos-publicos.md), **Idempotência** e **Valores**, e, em [Regras gerais](../../../guia-funcional/03-regras-gerais.md), **Uma operação acontece uma vez**.
- Uma turma nova com dois clientes com saldo, e o facilitador.

## Passos

Para cada operação abaixo, use o cabeçalho `Idempotency-Key` com um valor seu.

1. **Cadastro de chave PIX** (cliente): mande o mesmo pedido duas vezes com a mesma chave de idempotência. Depois, mande um corpo diferente com a mesma chave. Por fim, uma chave nova.
2. **PIX** (cliente): faça a revisão (`preview`) e a confirmação. Repita a confirmação com a mesma chave e o mesmo corpo. Depois, com a mesma chave e outro valor.
3. **Crédito educacional** (facilitador): conceda um crédito e repita com a mesma chave. Depois, com a mesma chave e outro valor.
4. Em cada caso, confira o **efeito**: o saldo e o extrato das contas envolvidas, a lista de chaves e o histórico PIX. Anote os valores antes e depois.
5. Teste a **própria chave de idempotência**: ausente, curta demais, com caracteres não permitidos.
6. Compare as respostas da primeira chamada e da repetição: status, identificador e campos que indiquem repetição.

## Entregáveis

- `plano-de-teste.md`: com o [modelo](../../modelos/plano-de-teste.md), com uma tabela de efeitos (antes e depois) e o registro de execução.
- Um relatório para cada divergência, dúvida ou melhoria, com o [modelo](../../modelos/relatorio-de-defeito.md).
- `autoavaliacao.md`: com o [modelo de autoavaliação](../../modelos/autoavaliacao.md).

## Ajuda 1

A seção **Idempotência** do guia traz o formato da chave e as três situações: mesma chave e mesmo corpo, mesma chave e outro corpo, chave nova. A confirmação do PIX precisa do `keyRef` que a revisão devolve. As rotas exatas estão na especificação OpenAPI.

## Ajuda 2

O status da resposta não basta para provar idempotência. Monte a prova em três partes:

1. **Resposta:** o mesmo identificador nas duas chamadas.
2. **Efeito:** o saldo mudou uma vez só, e o extrato tem um lançamento só.
3. **Conflito:** um corpo diferente com a mesma chave é recusado e não muda nada.

Use chaves de idempotência legíveis, como `api03-pix-0001`, para achar cada caso no registro.

## Critérios de conclusão

- As três operações foram testadas nas três situações (repetição igual, corpo diferente, chave nova).
- Cada caso tem os valores de saldo e extrato antes e depois.
- A validação da própria chave de idempotência foi testada.
- A diferença entre a primeira resposta e a repetição está registrada.
- A autoavaliação está preenchida.

## Autoavaliação

- Por que a API compara o corpo, e não só a chave?
- O que aconteceria num banco sem idempotência, se a rede caísse depois do débito?
- Como você automatizaria a prova de "nada foi feito duas vezes"?
