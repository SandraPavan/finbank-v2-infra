# OBS-01: Ler os painéis

[Voltar à trilha](README.md)

- **Trilha:** Observabilidade
- **Nível:** intermediário

## Objetivo

Aprender a ler um painel com senso crítico. Você faz uma sequência de ações que conhece, prevê o que os painéis deveriam mostrar e compara. Um painel responde a algumas perguntas e esconde outras: saber a diferença evita conclusões erradas.

## Pré-requisitos

- Ler [Observabilidade](../../../guia-funcional/15-observabilidade.md), em especial **Como ler**.
- A stack de observabilidade ligada, e os dois painéis abertos no Grafana.
- Uma turma preparada com dois clientes com saldo, um deles com uma chave PIX cadastrada ([Preparar uma turma nova](../../../guia-funcional/05-primeiro-acesso.md#3-preparar-uma-turma-nova-com-clientes)).

## Passos

1. Antes de agir, anote o que os painéis mostram e o horário. Anote também os que estão sem dados.
2. Planeje uma **primeira rodada** e escreva a previsão: que painel muda, e para quanto? Use, por exemplo, 5 PIX concluídos, 2 recusados por saldo insuficiente e 1 crédito educacional.
3. Execute a rodada pela tela, anotando o horário de cada ação. Espere um minuto e anote o que os painéis mostram.
4. Compare com a previsão. Os números bateram? Se não, formule uma hipótese para a diferença.
5. Faça uma **segunda rodada** com as mesmas quantidades, mais espaçada (uma ação a cada meio minuto, por exemplo). Compare de novo. A sua hipótese se sustenta?
6. Confira o **resultado oficial** das duas rodadas no extrato e no histórico PIX. Se ele e o painel diferem, qual vale?
7. No painel técnico, escolha três gráficos e escreva, para cada um, uma pergunta que ele responde e uma que ele não responde.
8. Liste o que os painéis **não** mostram (por exemplo, de quem foi o PIX, de qual turma, de quanto) e explique por que isso pode ser uma escolha.

## Entregáveis

- `paineis-obs01.md`: as previsões, o que você fez com os horários, o que os painéis mostraram nas duas rodadas, as diferenças com as hipóteses, as perguntas do passo 7 e a lista do passo 8.
- Um [relatório](../../modelos/relatorio-de-defeito.md) para cada divergência, dúvida ou melhoria.
- `autoavaliacao.md`: com o [modelo de autoavaliação](../../modelos/autoavaliacao.md).

## Ajuda 1

Os painéis cobrem o período escolhido no canto superior do Grafana. Confira se ele inclui a sua rodada. A descrição de cada painel aparece ao passar o mouse no ícone de informação ao lado do título.

## Ajuda 2

Monte uma tabela com quatro colunas: ação, horário, o que eu previ e o que o painel mostrou. Para explicar uma diferença, pense em como um painel conta: ele não lista cada ação, ele compara medições feitas de tempos em tempos. Quanto tempo uma ação leva para aparecer? E, se as medições não caem exatamente nas pontas do período escolhido, o número é contado ou estimado?

## Critérios de conclusão

- As duas rodadas têm previsão escrita antes da execução.
- Cada rodada tem os horários e o que os painéis mostraram.
- Cada diferença tem uma hipótese, e a segunda rodada foi usada para testá-la.
- O resultado oficial foi conferido no extrato e no histórico.
- Três gráficos técnicos têm uma pergunta que respondem e uma que não respondem.
- A lista do que os painéis não mostram tem pelo menos três itens, com o motivo.
- A autoavaliação está preenchida.

## Autoavaliação

- O que você teria concluído errado se olhasse só o painel?
- Por que "sem dados" e "zero" são coisas diferentes?
- Que pergunta você faria a quem desenhou os painéis?
