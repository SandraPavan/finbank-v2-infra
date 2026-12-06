# Caderno de Desafios de QA

O Caderno traz desafios práticos de qualidade de software para fazer com o FinBank V2 instalado na sua máquina. Cada desafio diz o que fazer, o que entregar e como saber que terminou. Você pode estudar sozinho, no seu ritmo.

Antes de começar, instale o ambiente e faça o primeiro acesso pelo [Guia Funcional](../guia-funcional/README.md). Os desafios se apoiam nele: quando um passo pede uma regra, o desafio aponta o capítulo do guia.

## Percurso Engenharia de Qualidade

Faça as trilhas na ordem.

1. [Fundamentos](trilhas/01-fundamentos/README.md): conhecer o produto, ler regras com olhar de teste, explorar e registrar o que encontrou.
2. [Testes funcionais](trilhas/02-testes-funcionais/README.md): técnicas de projeto de teste aplicadas a regras reais, e um cenário de ponta a ponta.

As trilhas API e Automação, e o percurso Engenharia de Automação, estão em preparação.

## Como fazer um desafio

1. Leia o desafio inteiro antes de começar.
2. Confira os **pré-requisitos**: os capítulos do guia e o estado do ambiente que o desafio pede.
3. Siga os **passos**. Anote o que fizer, o que observar e as decisões que tomar.
4. Produza os **entregáveis** com os [modelos](#modelos).
5. Confira os **critérios de conclusão**. Cada um pode ser verificado por você mesmo.
6. Responda a **autoavaliação** com o [modelo de autoavaliação](modelos/autoavaliacao.md).
7. Guarde tudo no seu [portfólio](modelos/portfolio.md).

## Formato de cada desafio

- **Cabeçalho:** identificador, título, trilha e nível.
- **Objetivo:** o que você aprende.
- **Pré-requisitos:** capítulos do guia e estado do ambiente.
- **Passos:** o que fazer, em ordem.
- **Entregáveis:** o que produzir e com qual modelo.
- **Ajuda 1 e Ajuda 2:** dicas para quando travar.
- **Critérios de conclusão:** como saber que terminou.
- **Autoavaliação:** perguntas para refletir sobre o que fez.

## Níveis

| Nível | O que se espera |
|---|---|
| **Iniciante** | Seguir os passos do desafio, observar com atenção e registrar com clareza. |
| **Intermediário** | Escolher e aplicar uma técnica de teste, justificando as escolhas. |
| **Avançado** | Planejar sozinho, a partir de um objetivo, combinando técnicas. |

Fundamentos é todo de nível iniciante. Testes funcionais começa no iniciante e vai ao intermediário.

## Como usar a ajuda

Cada desafio tem duas ajudas, da mais leve para a mais direta:

- **Ajuda 1:** onde olhar.
- **Ajuda 2:** uma técnica ou uma estrutura para organizar o trabalho.

Tente antes de abrir a ajuda. Se abrir, anote na autoavaliação qual usou: isso faz parte do aprendizado, não é penalidade. Nenhuma ajuda traz a resposta pronta.

Existe uma referência para facilitadores, usada em turmas acompanhadas. Ela não é necessária para concluir nenhum desafio.

## O que vale em todos os desafios

- **O sistema funciona como o guia descreve.** O objetivo é testar com método. Se algo diferir do guia, registre com o [relatório de defeito](modelos/relatorio-de-defeito.md): pode ser um defeito, uma dúvida ou uma melhoria.
- **Use só a tela, a linha de comando do operador e o que o guia mostra.** Não altere o banco de dados nem o código da aplicação.
- **Dados fictícios sempre.** E-mails terminados em `@example.test`, nomes inventados e CPFs inventados por você. Nunca use dados de pessoas reais.
- **Ambiente seu.** Os desafios usam a sua instalação. Se algo der errado, [recomece do zero](../guia-funcional/04-instalacao.md#6-recomeçar-do-zero).

## Modelos

- [Plano de teste](modelos/plano-de-teste.md)
- [Relatório de defeito](modelos/relatorio-de-defeito.md)
- [Autoavaliação](modelos/autoavaliacao.md)
- [Portfólio](modelos/portfolio.md)
