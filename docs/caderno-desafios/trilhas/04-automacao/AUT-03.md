# AUT-03: Desenhar a arquitetura

[Voltar à trilha](README.md)

- **Trilha:** Automação
- **Nível:** avançado
- **Módulo:** C, arquitetura
- **Objetivos CTAL-TAE:** TAE-3.1.1 a TAE-3.1.5

## Objetivo

Desenhar a solução de automação antes de crescer: como o código se organiza em camadas, como os dados são criados e descartados, como a configuração muda por ambiente e como os resultados são relatados. Um bom desenho faz um teste novo custar pouco e uma mudança na aplicação quebrar um lugar só.

## Pré-requisitos

- AUT-02 concluído, com a ferramenta escolhida.

## Passos

1. **Camadas.** Defina as camadas da solução e a responsabilidade de cada uma. Por exemplo:
   - os testes, que dizem o que se espera;
   - as ações de negócio, como "preparar turma" ou "fazer PIX";
   - os adaptadores, que falam com a API e com a tela;
   - os dados e a configuração.
   Diga o que cada camada pode e não pode chamar.
2. **Estrutura do repositório.** Desenhe as pastas e os arquivos principais, e onde fica cada camada.
3. **Dados.** Decida como cada execução cria os seus dados (por exemplo, uma turma nova preparada pela API) e o que acontece com eles depois. Os testes não podem depender da ordem nem de dados de outra execução.
4. **Configuração.** Decida como mudar endereço, portas e credenciais sem mudar o código.
5. **Esperas e assincronia.** Decida como esperar por condições (um texto na tela, uma competência paga pelo worker) sem esperas de tempo fixo.
6. **Relatórios e diagnóstico.** Decida o que o relatório mostra e o que fica registrado quando um teste falha (pedido, resposta, `correlationId`, imagem da tela).
7. **Abordagem e padrões.** Escolha a abordagem de escrita dos scripts (linear, estruturada, orientada a dados, orientada a palavras-chave, BDD ou TDD) e diga por que ela serve ao seu projeto, e por que as outras não. Diga também quais padrões de projeto você usa e onde (por exemplo, page object para as telas ou uma fachada para as ações de negócio).
8. **Registre** as decisões com o modelo de registro de decisão.
9. Faça um **diagrama** da arquitetura.

## Entregáveis

- `arquitetura.md`: as decisões dos passos 1 a 7 e o diagrama (texto, imagem ou Mermaid).
- `decisoes/RD-xx.md`: com o [modelo](../../modelos/registro-de-decisao.md).
- A estrutura de pastas criada no seu repositório, mesmo que ainda vazia.
- `autoavaliacao.md`: com o [modelo de autoavaliação](../../modelos/autoavaliacao.md).

## Ajuda 1

Pense no que muda com mais frequência: o texto de um botão, o endereço da API, as regras de negócio. Cada uma dessas mudanças deveria tocar uma só camada. Os seletores `data-testid` e o OpenAPI do guia são os pontos estáveis em que os adaptadores se apoiam.

## Ajuda 2

Faça um teste mental com três mudanças e veja quantos arquivos cada uma toca na sua arquitetura:

| Mudança | Arquivos tocados |
|---|---|
| A rota de entrada muda de caminho | |
| Um botão ganha outro texto (o seletor continua) | |
| Um teste novo de PIX com outro valor | |

Se a resposta for "muitos" em qualquer linha, a camada que deveria absorver a mudança não existe ou está misturada.

## Critérios de conclusão

- As camadas têm responsabilidade e regras de dependência definidas.
- A estrutura do repositório mostra onde fica cada camada.
- A estratégia de dados garante testes independentes e repetíveis.
- A configuração muda sem mudar o código, sem segredos versionados.
- A estratégia de espera não usa tempo fixo.
- O relatório e o diagnóstico de falha estão definidos.
- A abordagem de scripts e os padrões de projeto estão escolhidos e justificados, com as alternativas descartadas.
- Há um diagrama e registros de decisão.
- A autoavaliação está preenchida.

## Autoavaliação

- Que decisão de arquitetura você acha mais arriscada, e por quê?
- O que você deixou simples de propósito, para não construir antes da hora?
- Como uma pessoa nova entenderia o seu projeto em dez minutos?
