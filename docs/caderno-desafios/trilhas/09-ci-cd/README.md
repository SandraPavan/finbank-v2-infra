# Trilha 9: CI/CD

[Voltar ao Caderno](../../README.md)

Testes que só rodam quando alguém lembra ajudam pouco. Nesta trilha a sua automação passa a rodar sozinha, em etapas, e a barrar o que não pode seguir: é a ideia de integração e entrega contínuas (CI/CD). O nome usado aqui para essa sequência de etapas é **esteira** (em inglês, *pipeline*).

**Nível:** avançado. **Antes:** conclua a trilha [Automação](../04-automacao/README.md). Você vai usar o projeto do [AUT-04](../04-automacao/AUT-04.md).

| Desafio | O que você aprende | Objetivo CTAL-TAE |
|---|---|---|
| [CI-01: A esteira](CI-01.md) | Rodar os testes em etapas, sem supervisão, e barrar quando algo falha | TAE-5.1.1 |
| [CI-02: Configuração e suítes](CI-02.md) | Separar ambiente, dados e suítes, e saber que versão foi testada | TAE-5.1.2 |
| [CI-03: O contrato na esteira](CI-03.md) | Perceber cedo quando a API muda de um jeito que quebra a automação | TAE-5.1.3 |

O módulo do percurso é o **D**. Os códigos foram conferidos no syllabus CTAL-TAE v2.0. O Caderno é uma referência de estudo, não material oficial: veja a nota no [README do Caderno](../../README.md#percurso-engenharia-de-automação).

## Onde a esteira roda

**Na sua máquina.** A esteira é um comando que você executa contra o FinBank V2 já ligado. Não é preciso conta, serviço pago nem internet.

Se quiser ir além, leve a mesma esteira para um serviço de CI, no seu repositório. É opcional, e nenhum critério depende disso.

## O que vale em todos os desafios

Valem as regras da trilha Automação, em [Seu projeto, suas escolhas](../04-automacao/README.md#seu-projeto-suas-escolhas). Em especial:

- **Você pode ler** a CI dos repositórios do FinBank V2, para ver um exemplo. **Não copie** os arquivos, os scripts nem os comandos: a sua esteira precisa ser sua.
- **Nunca use o seu `.env` nem senhas** em arquivos que vão para o Git.
- **Não altere** a aplicação para fazer uma etapa falhar. Cada desafio diz como provocar a falha no seu próprio projeto.

Próxima trilha: [Projeto integrador](../10-projeto-integrador/README.md).
