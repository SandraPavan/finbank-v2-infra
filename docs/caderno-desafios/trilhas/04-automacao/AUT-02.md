# AUT-02: Preparar

[Voltar à trilha](README.md)

- **Trilha:** Automação
- **Nível:** avançado
- **Módulo:** B, preparação
- **Objetivos CTAL-TAE:** TAE-2.1.1, TAE-2.1.2, TAE-2.2.1, TAE-2.2.2

## Objetivo

Preparar a automação antes de construí-la: entender o quanto o FinBank V2 é fácil ou difícil de testar automaticamente, escrever os requisitos da solução e escolher a ferramenta com critérios explícitos.

## Pré-requisitos

- AUT-01 concluído.
- Ler [Contratos públicos](../../../guia-funcional/14-contratos-publicos.md) inteiro e, no guia, [PIX Automático](../../../guia-funcional/10-pix-automatico.md), por causa do processamento em segundo plano.

## Passos

1. **Testabilidade.** Analise o que o FinBank V2 oferece e o que dificulta a automação. Considere pelo menos:
   - como controlar o estado: preparar uma turma nova, credenciais temporárias, troca de senha obrigatória;
   - como observar o resultado: respostas da API, `code` estável, saldo e extrato, `correlationId`;
   - como encontrar os elementos da tela: seletores `data-testid`;
   - como controlar o tempo: data do ambiente;
   - o que é assíncrono: o worker que paga competências e entrega notificações;
   - a repetição segura: idempotência;
   - como rodar a mesma automação em ambientes diferentes: a sua máquina, a de outra pessoa ou um ambiente preparado para um evento. O que muda de um para outro (endereço, portas, credenciais, dados, data do ambiente) e o que precisa ficar igual.
2. **Requisitos da solução.** Escreva o que a sua automação precisa fazer e cumprir. Por exemplo:
   - rodar contra o ambiente local, com um comando;
   - criar os próprios dados a cada execução;
   - não guardar segredos no código;
   - produzir um relatório legível;
   - falhar com uma mensagem que ajude a entender o problema.
3. **Matriz comparativa.** Compare pelo menos duas ferramentas candidatas do AUT-01 para cada nível escolhido. Use critérios ligados aos requisitos, com pesos.
4. **Experimente.** Faça uma prova de conceito curta com as finalistas: um pedido à API, ou uma entrada pela tela.
5. **Escolha.** Decida e registre com o modelo de registro de decisão.

## Entregáveis

- `testabilidade.md`: a análise do passo 1, com o que ajuda e o que dificulta, e como você vai lidar com cada dificuldade.
- `requisitos-automacao.md`: os requisitos do passo 2.
- `matriz-ferramentas.md`: a matriz do passo 3 e o resultado da prova de conceito.
- `decisoes/RD-xx.md`: a escolha da ferramenta e outras decisões, com o [modelo](../../modelos/registro-de-decisao.md).
- `autoavaliacao.md`: com o [modelo de autoavaliação](../../modelos/autoavaliacao.md).

## Ajuda 1

O capítulo Contratos públicos foi escrito para quem automatiza: ele traz a entrada pela API, a idempotência, a correlação, os seletores e o relógio. No PIX Automático, o guia diz quanto tempo o worker leva e o que é atualizado sozinho na tela.

## Ajuda 2

Monte a matriz com pesos:

| Critério (ligado a um requisito) | Peso | Ferramenta X | Ferramenta Y |
|---|---|---|---|
| Linguagem que você domina | 3 | | |
| Relatórios | 2 | | |
| Espera por condição, sem tempos fixos | 3 | | |
| Comunidade e documentação | 1 | | |
| **Total ponderado** | | | |

Dê notas de 1 a 5 e multiplique pelo peso. Se o total contrariar a sua intuição, investigue: pode faltar um critério.

## Critérios de conclusão

- A testabilidade cobre os sete aspectos do passo 1, com uma forma de lidar com cada dificuldade.
- Os requisitos são verificáveis.
- A matriz compara pelo menos duas ferramentas por nível, com critérios ligados aos requisitos e pesos.
- Há uma prova de conceito com as finalistas.
- A escolha está registrada com o modelo.
- A autoavaliação está preenchida.

## Autoavaliação

- Que característica do FinBank V2 mais ajuda a automação? E qual mais atrapalha?
- A prova de conceito mudou a sua escolha?
- Que requisito você escreveria para a pessoa que vai manter a automação depois de você?
