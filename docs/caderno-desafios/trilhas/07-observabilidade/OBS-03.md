# OBS-03: Privacidade e utilidade da telemetria

[Voltar à trilha](README.md)

- **Trilha:** Observabilidade
- **Nível:** avançado

## Objetivo

A telemetria vive uma tensão: precisa contar o bastante para investigar e nunca contar dados das pessoas. Você testa os dois lados e transforma o que aprendeu em critérios que um time poderia usar como requisito.

## Pré-requisitos

- OBS-02 concluído.
- Ler [Observabilidade](../../../guia-funcional/15-observabilidade.md), em especial **O que não aparece**, e, em [Contratos públicos](../../../guia-funcional/14-contratos-publicos.md), **Erros**.
- A stack de observabilidade ligada e uma turma preparada com dois clientes com saldo.

## Passos

1. Liste os **dados sensíveis** que passam pela aplicação: de pessoas, de acesso e de dinheiro. Para cada um, diga em que ação ele é enviado.
2. Escolha **valores fáceis de procurar**, todos fictícios: um e-mail, um valor de PIX incomum, uma justificativa com uma palavra inventada.
3. Faça operações da tela ou da API com esses valores, com sucesso **e com erro**. Erros são onde dados costumam escapar: inclua uma entrada com senha errada, um valor malformado e uma chave PIX que não existe.
4. Procure cada valor nos **logs** e nos **traces** da API. Anote a busca usada, não só o resultado.
5. Prove que a sua busca funciona: procure algo que **deveria** aparecer. Uma busca vazia só vale como evidência se você sabe que ela acharia.
6. Agora o outro lado. Imagine três situações de suporte, por exemplo "um cliente diz que o PIX dele foi recusado ontem à tarde". Só com a telemetria da API, até onde você chega? O que falta?
7. Para cada coisa que falta, decida: dá para acrescentar **sem** expor dados? Como?
8. Escreva **critérios de observabilidade** para uma funcionalidade à sua escolha: o que precisa aparecer, o que nunca pode aparecer e como conferir.

## Entregáveis

- `privacidade-obs03.md`: a lista de dados sensíveis, as buscas com o resultado e a prova do passo 5.
- `criterios-obs03.md`: com o [modelo de história e critérios](../../modelos/historia-e-criterios.md), com as três situações de suporte e os critérios.
- Um [relatório](../../modelos/relatorio-de-defeito.md) para cada divergência, dúvida ou melhoria. Se achar um dado sensível, **não copie o dado** para o relatório.
- `autoavaliacao.md`: com o [modelo de autoavaliação](../../modelos/autoavaliacao.md).

## Ajuda 1

Nos logs, busque pelo texto da linha, como o guia mostra. Nos traces, abra os pedidos que você fez e leia os atributos de cada etapa, inclusive os das consultas ao banco.

## Ajuda 2

Um dado pode aparecer de outras formas: em partes, em outra caixa, codificado (`@` vira `%40` num endereço) ou dentro de uma mensagem de erro. Procure também um pedaço dele.

Para os critérios, use três frases: "Dado [a ação], quando [o resultado], então a telemetria mostra […]", "…então a telemetria **não** mostra […]" e "Confere-se assim: […]". Identificadores que não dizem quem é a pessoa costumam ser um bom meio-termo.

## Critérios de conclusão

- Pelo menos seis dados sensíveis listados, cobrindo pessoas, acesso e dinheiro.
- As operações incluem pelo menos três casos de erro.
- Cada busca está registrada com o que foi procurado e onde, e a prova do passo 5 foi feita.
- Três situações de suporte avaliadas, com o que dá e o que não dá para saber.
- Pelo menos seis critérios, com pelo menos dois de "nunca pode aparecer", cada um com a forma de conferir.
- A autoavaliação está preenchida.

## Autoavaliação

- Como você sabe que "não achei" significa "não está lá"?
- Qual foi a escolha mais difícil entre investigar melhor e proteger mais?
- Quem deveria participar dessa conversa num time de verdade?
