# Caderno de Desafios de QA

O Caderno traz desafios práticos de qualidade de software para fazer com o FinBank V2 instalado na sua máquina. Cada desafio diz o que fazer, o que entregar e como saber que terminou. Você pode estudar sozinho, no seu ritmo.

Antes de começar, instale o ambiente e faça o primeiro acesso pelo [Guia Funcional](../guia-funcional/README.md). Os desafios se apoiam nele: quando um passo pede uma regra, o desafio aponta o capítulo do guia.

## Percurso Engenharia de Qualidade

Faça as trilhas na ordem.

1. [Fundamentos](trilhas/01-fundamentos/README.md): conhecer o produto, ler regras com olhar de teste, explorar e registrar o que encontrou.
2. [Testes funcionais](trilhas/02-testes-funcionais/README.md): técnicas de projeto de teste aplicadas a regras reais, e um cenário de ponta a ponta.

Depois, as trilhas de análise, também na ordem:

5. [Refinamento](trilhas/05-refinamento/README.md): transformar regras e propostas em histórias e critérios de aceite testáveis, e pensar na testabilidade antes do código.
6. [Estratégia e riscos](trilhas/06-estrategia-riscos/README.md): decidir o que testar e quanto, a partir dos riscos, com tempo limitado e diante de uma mudança.

## Percurso Engenharia de Automação

Antes, conclua a trilha Fundamentos e o desafio [TF-05](trilhas/02-testes-funcionais/TF-05.md). Depois, faça as trilhas na ordem.

3. [API](trilhas/03-api/README.md): testar a API por fora, só com os contratos públicos.
4. [Automação](trilhas/04-automacao/README.md): decidir, preparar, desenhar e começar uma automação de testes num repositório seu.

Depois, as trilhas que fecham o percurso, também na ordem:

9. [CI/CD](trilhas/09-ci-cd/README.md): rodar a automação em etapas, sem supervisão, e barrar o que não pode seguir.
10. [Projeto integrador](trilhas/10-projeto-integrador/README.md): conduzir a automação como um projeto, do piloto à apresentação.

O percurso acompanha, nas trilhas 4, 9 e 10, o syllabus CTAL-TAE v2.0 (ISTQB Advanced Level Test Automation Engineering), pelos códigos dos objetivos de aprendizagem:

| Módulo | Desafio | Objetivos |
|---|---|---|
| A: decisão e estratégia | [AUT-01](trilhas/04-automacao/AUT-01.md) | TAE-1.1.1, TAE-1.2.1, TAE-1.2.2 |
| B: preparação | [AUT-02](trilhas/04-automacao/AUT-02.md) | TAE-2.1.1, TAE-2.1.2, TAE-2.2.1, TAE-2.2.2 |
| C: arquitetura | [AUT-03](trilhas/04-automacao/AUT-03.md) e [AUT-04](trilhas/04-automacao/AUT-04.md) | TAE-3.1.1 a TAE-3.1.5 |
| D: CI/CD | [CI-01](trilhas/09-ci-cd/CI-01.md), [CI-02](trilhas/09-ci-cd/CI-02.md) e [CI-03](trilhas/09-ci-cd/CI-03.md) | TAE-5.1.1 a TAE-5.1.3 |
| E: projeto integrador | [PI-01](trilhas/10-projeto-integrador/PI-01.md) | TAE-4.1.1, TAE-4.2.1, TAE-4.3.1 |
| E: projeto integrador | [PI-02](trilhas/10-projeto-integrador/PI-02.md) | TAE-6.1.1 a TAE-6.1.3 |
| E: projeto integrador | [PI-03](trilhas/10-projeto-integrador/PI-03.md) | TAE-7.1.1 a TAE-7.1.4 |
| E: projeto integrador | [PI-04](trilhas/10-projeto-integrador/PI-04.md) | TAE-8.1.1 a TAE-8.1.4 |

**Referência de estudo baseada no syllabus CTAL-TAE v2.0.** O Caderno não é material oficial nem credenciado pelo ISTQB ou pelo BSTQB, não reproduz o syllabus e não substitui a preparação para a certificação. Ele cita só os códigos dos objetivos, conferidos no syllabus v2.0; leia o objetivo de cada código no próprio syllabus.

## Trilhas avançadas

Para quem vem de qualquer um dos dois percursos. Cada trilha diz o que pede antes.

7. [Observabilidade](trilhas/07-observabilidade/README.md): usar métricas, logs e traces para conferir, investigar e relatar. Pede Fundamentos e o [TF-05](trilhas/02-testes-funcionais/TF-05.md).
8. [Qualidade avançada](trilhas/08-qualidade-avancada/README.md): acessibilidade, isolamento, concorrência e uma noção de carga. Pede a trilha [API](trilhas/03-api/README.md).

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

Fundamentos é todo de nível iniciante. Testes funcionais começa no iniciante e vai ao intermediário. API vai do intermediário ao avançado. Automação é avançada. Refinamento é intermediário. Estratégia e riscos vai do intermediário ao avançado, e Observabilidade também. Qualidade avançada, CI/CD e Projeto integrador são avançadas.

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
- **Ambiente seu.** Os desafios usam a sua instalação. Se algo der errado numa turma, [reinicie a turma](../guia-funcional/11-facilitador.md#reiniciar-turma); se for o ambiente inteiro, [recomece do zero](../guia-funcional/04-instalacao.md#6-recomeçar-do-zero).

## Modelos

- [Plano de teste](modelos/plano-de-teste.md)
- [Relatório de defeito](modelos/relatorio-de-defeito.md)
- [Autoavaliação](modelos/autoavaliacao.md)
- [Portfólio](modelos/portfolio.md)
- [Registro de decisão](modelos/registro-de-decisao.md)
- [História e critérios de aceite](modelos/historia-e-criterios.md)
- [Matriz de riscos](modelos/matriz-de-riscos.md)
- [Estratégia de teste](modelos/estrategia-de-teste.md)
- [Relatório de incidente](modelos/relatorio-de-incidente.md)
- [Relatório de carga](modelos/relatorio-de-carga.md)
- [Relatório de automação](modelos/relatorio-de-automacao.md)
