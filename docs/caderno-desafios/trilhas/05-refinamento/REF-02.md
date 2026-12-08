# REF-02: Mapa de exemplos

[Voltar à trilha](README.md)

- **Trilha:** Refinamento
- **Nível:** intermediário

## Objetivo

Usar exemplos concretos para entender uma regra com muitos casos. Um mapa de exemplos organiza, numa página, as regras, os exemplos de cada regra e as perguntas que surgem. Os exemplos viram casos de teste quase prontos.

## Pré-requisitos

- REF-01 concluído.
- Escolher **uma** regra com muitos casos:
  - os limites do crédito educacional ([Facilitador](../../../guia-funcional/11-facilitador.md)); ou
  - o vencimento das competências do PIX Automático ([PIX Automático](../../../guia-funcional/10-pix-automatico.md)).
- Uma turma preparada. Para o PIX Automático, você vai precisar mudar a data do ambiente como facilitador.

## Passos

1. Escreva a regra escolhida no topo do mapa, com as suas palavras.
2. Quebre em **regras menores**, uma por linha: cada condição que muda o resultado é uma regra. Exemplo de forma (não de conteúdo): "o valor tem até duas casas decimais".
3. Para cada regra, escreva **exemplos concretos**: dados de entrada e resultado esperado. Pelo menos um exemplo que passa e um que é recusado, e os das bordas.
4. Quando um exemplo não tiver resposta no guia, escreva uma **pergunta** no mapa, ao lado da regra.
5. Transforme os exemplos em **casos de teste** com dados e execute-os no sistema. Marque no mapa os exemplos confirmados e os que deram outro resultado.
6. Revise o mapa: alguma regra tinha exemplos demais (talvez sejam duas regras)? Alguma pergunta foi respondida pelo sistema? Lembre que o comportamento observado não é, por si só, a resposta oficial.

## Entregáveis

- `mapa-ref02.md`: o mapa, em tabela ou lista, com regras, exemplos, perguntas e o resultado de cada exemplo no sistema.
- `historia-ref02.md`: com o [modelo de história e critérios](../../modelos/historia-e-criterios.md), com os exemplos transformados em casos.
- `autoavaliacao.md`: com o [modelo de autoavaliação](../../modelos/autoavaliacao.md).

## Ajuda 1

Para o crédito, o guia descreve o valor, a justificativa e mais de um limite; procure também o que acontece com o crédito inicial da preparação. Para o PIX Automático, procure o dia de vencimento em meses curtos, a primeira competência e o aviso de vencimento.

## Ajuda 2

Organize o mapa em quatro cores (ou quatro colunas): **história** (amarelo), **regras** (azul), **exemplos** (verde) e **perguntas** (vermelho). Muitas perguntas numa regra mostram que ela não está pronta; muitas regras mostram que a história é grande demais. Nos exemplos de datas, varie o tamanho do mês e o dia escolhido.

## Critérios de conclusão

- Pelo menos 4 regras menores, cada uma com pelo menos 2 exemplos concretos (um aceito e um recusado, ou duas datas diferentes).
- Pelo menos 2 exemplos de borda.
- Pelo menos 2 perguntas, cada uma ao lado da regra que a gerou.
- Todos os exemplos executados, com o resultado marcado.
- A autoavaliação está preenchida.

## Autoavaliação

- Que exemplo mudou o que você achava da regra?
- O mapa mostrou alguma regra que você não teria percebido só lendo o guia?
- Quantos dos seus exemplos viraram casos de teste sem mudança?
