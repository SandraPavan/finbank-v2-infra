# REF-04: Testabilidade e critérios não funcionais

[Voltar à trilha](README.md)

- **Trilha:** Refinamento
- **Nível:** intermediário

## Objetivo

Olhar para uma funcionalidade e perguntar: **é fácil de testar?** E escrever critérios que vão além da regra de negócio: mensagens de erro úteis, uso pelo teclado, privacidade nos registros técnicos. Testabilidade e qualidades como essas precisam entrar no refinamento, não depois.

## Pré-requisitos

- REF-03 concluído.
- Ler [Contratos públicos](../../../guia-funcional/14-contratos-publicos.md) e [Observabilidade](../../../guia-funcional/15-observabilidade.md).
- Escolher **uma** funcionalidade que você já testou: PIX por chave, chaves PIX ou crédito educacional.

## Passos

1. Liste o que o FinBank V2 oferece que **ajuda** a testar a funcionalidade escolhida: por exemplo, controlar a data, preparar uma turma, a especificação da API, os seletores da web, o código para suporte nos erros. Para cada item, diga como ele ajuda e dê um exemplo de teste que ficaria difícil sem ele.
2. Liste o que **dificulta** o teste: estados difíceis de provocar pela tela, resultados que só aparecem depois, dados que precisam ser preparados. Para cada um, sugira o que ajudaria.
3. Escreva **critérios não funcionais** para a funcionalidade, no formato "Dado… quando… então…". Inclua pelo menos:
   - uma mensagem de erro (o que ela precisa dizer para a pessoa saber o que fazer);
   - o uso só com o teclado (chegar a cada campo, preencher e enviar sem mouse);
   - privacidade (o que não pode aparecer nos registros técnicos).
4. Confira no sistema os critérios que você consegue observar. Para o teclado, use **Tab**, **Shift+Tab** e **Enter**. Para os registros técnicos, use o que o guia mostra.
5. Para cada critério que você **não** conseguiu conferir, diga o que faltou e quem poderia conferir.

## Entregáveis

- `testabilidade-ref04.md`: o que ajuda, o que dificulta e as sugestões.
- `historia-ref04.md`: os critérios não funcionais, com o [modelo de história e critérios](../../modelos/historia-e-criterios.md), e o resultado da conferência.
- Um [relatório](../../modelos/relatorio-de-defeito.md) para cada divergência, dúvida ou melhoria.
- `autoavaliacao.md`: com o [modelo de autoavaliação](../../modelos/autoavaliacao.md).

## Ajuda 1

O capítulo de contratos públicos descreve a correlação, os seletores para automação e a data do ambiente. O de observabilidade diz o que os registros técnicos **não** têm. O guia não fala de acessibilidade: o critério do teclado é seu, e você confere na tela.

## Ajuda 2

Pense na testabilidade em quatro partes: **controlar** (consigo colocar o sistema no estado que quero?), **observar** (consigo ver o resultado?), **isolar** (meu teste não atrapalha o de outra pessoa?) e **repetir** (consigo fazer de novo e ter o mesmo resultado?). Para cada parte, o FinBank V2 tem algo que ajuda e algo que falta.

## Critérios de conclusão

- Pelo menos 4 itens que ajudam a testar, cada um com o exemplo de teste.
- Pelo menos 2 dificuldades, cada uma com uma sugestão.
- Pelo menos 5 critérios não funcionais, cobrindo mensagem de erro, teclado e privacidade.
- Os critérios observáveis conferidos no sistema, com o que você fez e viu.
- Os não conferidos com o motivo.
- A autoavaliação está preenchida.

## Autoavaliação

- Qual recurso de testabilidade do FinBank V2 você não conhecia e passaria a pedir em outros produtos?
- Algum critério não funcional revelou um problema que os testes de regra não pegariam?
- Como você levaria a testabilidade para uma conversa de refinamento?
