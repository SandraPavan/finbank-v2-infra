# Trilha 4: Automação

[Voltar ao Caderno](../../README.md)

Nesta trilha você constrói, num repositório seu, o começo de uma solução de automação de testes para o FinBank V2. Antes de escrever código, você decide o que vale automatizar, prepara o terreno e desenha a arquitetura. Só então escreve os primeiros testes.

**Nível:** avançado. **Antes:** conclua a trilha [API](../03-api/README.md).

| Desafio | O que você aprende | Módulo | Objetivos CTAL-TAE |
|---|---|---|---|
| [AUT-01: Decidir o que automatizar](AUT-01.md) | Objetivo, viabilidade e escopo da automação | A | TAE-1.1.1, TAE-1.2.1, TAE-1.2.2 |
| [AUT-02: Preparar](AUT-02.md) | Testabilidade, requisitos e escolha de ferramenta | B | TAE-2.1.1, TAE-2.1.2, TAE-2.2.1, TAE-2.2.2 |
| [AUT-03: Desenhar a arquitetura](AUT-03.md) | Camadas, estrutura, dados e configuração | C | TAE-3.1.1 a TAE-3.1.5 |
| [AUT-04: Primeiros testes](AUT-04.md) | Implementar, executar e documentar | C | TAE-3.1.1 a TAE-3.1.5 |

Os códigos foram conferidos no syllabus CTAL-TAE v2.0. O Caderno é uma referência de estudo, não material oficial: veja a nota no [README do Caderno](../../README.md#percurso-engenharia-de-automação).

## Seu projeto, suas escolhas

- **Repositório seu**, separado dos repositórios do FinBank V2. Pode ser o mesmo do portfólio ou outro.
- **Ferramenta e linguagem são escolha sua.** O que se avalia é a decisão e a justificativa, não a ferramenta.
- **Pode usar** o que é público: a aplicação rodando na sua máquina, o guia, a especificação OpenAPI, os seletores `data-testid` e o relógio simulado ([Contratos públicos](../../../guia-funcional/14-contratos-publicos.md)), e a preparação de turma.
- **Não copie** testes, fixtures, funções auxiliares, scripts ou comandos internos dos repositórios do FinBank V2. Ler o código para entender o produto é permitido; a sua solução precisa ser sua.
- **Não altere** o banco de dados nem o código da aplicação.
- **Credenciais fictícias e fora do código:** use variáveis de ambiente ou um arquivo local que o Git ignore. Nunca publique senhas ou o `.env`.
- **CI é opcional nesta trilha;** a trilha [CI/CD](../09-ci-cd/README.md) cuida dela. Se usar, não dependa de serviços externos para rodar a aplicação: os testes rodam contra o ambiente local.

Use o [registro de decisão](../../modelos/registro-de-decisao.md) para as decisões importantes de cada desafio.

Próxima trilha: [CI/CD](../09-ci-cd/README.md). Se preferir, veja antes as [trilhas avançadas](../../README.md#trilhas-avançadas).
