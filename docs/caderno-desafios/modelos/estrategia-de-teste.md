# Modelo: estratégia de teste

[Voltar ao Caderno](../README.md)

A estratégia diz **como** o produto será testado, em várias camadas, e **por quê**, a partir dos riscos. Um plano de teste é mais detalhado e cobre uma parte; a estratégia é a visão de conjunto. Copie este modelo para o seu portfólio e preencha. Apague as orientações em itálico.

---

## Identificação

- **Desafio:** _ex.: ER-02_
- **Autor:** _seu nome ou apelido_
- **Data:**
- **Matriz de riscos usada:** _link para a sua matriz_

## Contexto

_O produto, quem usa, o que é crítico, as restrições (tempo, pessoas, ambiente). Duas ou três frases._

## Objetivos

_O que esta estratégia quer garantir, em ordem de importância._

## Níveis e tipos de teste

_Quais níveis (unidade, integração, API, ponta a ponta, exploratório) e tipos (funcional, segurança, desempenho, acessibilidade, observabilidade) entram, e o que cada um cobre que os outros não cobrem._

| Nível ou tipo | O que cobre | Por que este nível | Quem faz e quando |
|---|---|---|---|
| | | | |

## Técnicas

_Partição de equivalência, valor-limite, tabela de decisão, transição de estados, exploração com roteiro, mapa de exemplos. Onde cada uma ajuda mais._

## Ambiente e dados

- **Ambiente:** _onde os testes rodam e como ficam isolados uns dos outros._
- **Dados:** _como preparar, como voltar ao estado inicial. Só dados fictícios._
- **Datas:** _como lidar com prazos e vencimentos._

## Automação

_O que vale automatizar primeiro, o que fica manual e por quê._

## Ligação risco → atividade

_Cada risco alto da matriz precisa de pelo menos uma atividade._

| Risco | Atividade de teste | Nível | Evidência esperada |
|---|---|---|---|
| R-01 | | | |

## Fora de escopo

_O que não será testado, e o risco que fica aceito com isso._

## Critérios de entrada e de saída

- **Entrada:** _o que precisa estar pronto para começar._
- **Saída:** _quando dá para dizer que o teste terminou, e o que acontece com o que ficou aberto._

## Riscos da própria estratégia

_O que pode fazer esta estratégia falhar (falta de tempo, ambiente instável, dependência de uma pessoa) e o que fazer se acontecer._
