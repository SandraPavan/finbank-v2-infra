# QAV-03: Concorrência e repetição

[Voltar à trilha](README.md)

- **Trilha:** Qualidade avançada
- **Nível:** avançado

## Objetivo

Muitos problemas só aparecem quando duas coisas acontecem juntas. Você provoca essas situações, sem saber de antemão quem chega primeiro, e prova que **qualquer que seja a ordem** o resultado é correto.

## Pré-requisitos

- QAV-02 concluído.
- Ler, em [Facilitador](../../../guia-funcional/11-facilitador.md), **Conta do cliente**, **Solicitações de abertura** e **Configurações da turma**; [Integridade](../../../guia-funcional/12-integridade.md); e, em [Contratos públicos](../../../guia-funcional/14-contratos-publicos.md), **Idempotência**.
- Uma turma preparada com dois clientes com R$ 100,00, um deles com uma chave PIX, e a aprovação de contas no modo **Manual**.

## Passos

1. Para cada situação abaixo, escreva **antes** todos os desfechos aceitáveis e o que **nunca** pode acontecer:
   - **A.** dois PIX diferentes do mesmo cliente que, somados, passam do saldo;
   - **B.** a mesma confirmação de PIX enviada várias vezes juntas, com a mesma chave de idempotência;
   - **C.** um PIX e o bloqueio da conta de quem paga;
   - **D.** a data do ambiente alterada por duas sessões de facilitador;
   - **E.** a mesma solicitação de conta aprovada numa sessão e rejeitada em outra.
2. Anote os saldos. Execute **D** e **E** pela tela, com duas janelas, deixando as duas prontas antes de confirmar.
3. Execute **A**, **B** e **C** pela API, com pedidos em paralelo. Repita cada uma **pelo menos cinco vezes**, voltando ao estado inicial. Anote quantas vezes cada desfecho aconteceu.
4. Depois de cada situação com dinheiro, confira as **quatro provas**: nenhum saldo negativo; a soma dos saldos dos dois clientes igual à de antes; os extratos dos dois lados batem; e a reconciliação dá consistente.
5. **Resposta perdida:** faça um PIX e trate-o como se a resposta não tivesse chegado. Repita com a mesma chave e com uma chave nova. Qual a diferença no extrato?
6. Escreva a **conclusão**: o que você afirma com confiança, e o que a sua repetição não consegue garantir.

## Entregáveis

- `concorrencia-qav03.md`: com o [modelo de plano de teste](../../modelos/plano-de-teste.md), com os desfechos previstos, a contagem dos obtidos, as quatro provas e a conclusão.
- Um [relatório](../../modelos/relatorio-de-defeito.md) para cada divergência, dúvida ou melhoria.
- `autoavaliacao.md`: com o [modelo de autoavaliação](../../modelos/autoavaliacao.md).

## Ajuda 1

Faça as revisões dos PIX antes e guarde os `keyRef`: só as confirmações precisam ser simultâneas. Num terminal, `comando1 & comando2 & wait` inicia os dois e espera terminarem. Para voltar ao estado inicial, use o crédito educacional e um PIX de volta, ou prepare outra turma.

## Ajuda 2

"Quem chega primeiro" varia, então não escreva um resultado único: escreva uma regra, como "exatamente um dos dois é concluído" ou "se o bloqueio venceu, o PIX é recusado; senão, é concluído".

Se o mesmo lado vence sempre, você só testou uma das ordens: atrase um dos pedidos alguns milésimos, depois o outro, e conte de novo.

Pela tela, o que se testa quase sempre é uma ação **depois** da outra com a tela desatualizada. É um teste válido, mas diferente de duas ações no mesmo instante. Diga qual dos dois você fez.

## Critérios de conclusão

- As cinco situações têm, antes da execução, os desfechos aceitáveis e os inaceitáveis.
- As cinco foram executadas; A, B e C, com pelo menos cinco repetições e a contagem dos desfechos.
- As quatro provas foram feitas depois de cada situação com dinheiro.
- A resposta perdida foi testada com a mesma chave e com uma chave nova.
- A conclusão separa o que foi provado do que não dá para garantir por repetição.
- A autoavaliação está preenchida.

## Autoavaliação

- Como você soube que os pedidos foram mesmo simultâneos?
- Por que passar cinco vezes não prova que nunca falha?
- Onde mais, num banco de verdade, você procuraria esse tipo de problema?
