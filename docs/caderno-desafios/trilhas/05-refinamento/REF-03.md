# REF-03: Refinar uma mudança proposta (proposta fictícia)

[Voltar à trilha](README.md)

- **Trilha:** Refinamento
- **Nível:** intermediário

> **Proposta fictícia, só para exercício.** A funcionalidade abaixo **não existe** no FinBank V2 e não é um requisito do produto. Ela serve para você praticar o refinamento de algo que ainda não foi construído.

## Objetivo

Refinar uma mudança antes que ela seja construída: fazer as perguntas certas, achar riscos e dependências, dividir em histórias menores e escrever critérios de aceite. Cada pergunta feita aqui é um defeito a menos depois.

## A proposta

> "Quero dar um **apelido** a uma chave PIX de destino que eu uso sempre, como 'Aluguel' ou 'Ana', para não precisar digitar a chave de novo. Na tela **Fazer PIX**, eu escolheria o apelido numa lista e seguiria para a revisão."
>
> — pedido de um cliente, sem mais detalhes

## Pré-requisitos

- REF-02 concluído.
- Ler [PIX por chave](../../../guia-funcional/08-pix-por-chave.md) inteiro: a proposta mexe com o que ele descreve.
- Ler [Regras gerais](../../../guia-funcional/03-regras-gerais.md).

## Passos

1. Escreva a história principal no formato "Como…, quero…, para…".
2. Liste **perguntas** que você faria a quem pediu e ao time, antes de qualquer critério. Pense em: quem pode ver os apelidos, o que acontece quando a chave de destino é excluída ou muda de dono, limites, nomes repetidos, outras turmas, o que a revisão mostra.
3. Para cada pergunta, escreva **o que muda** conforme a resposta.
4. Liste **riscos** da proposta (o que pode dar errado para quem usa) e **dependências** (outras funcionalidades e regras do produto que ela toca).
5. **Divida** a proposta em histórias menores, que possam ser entregues e testadas separadamente. Explique o critério da divisão.
6. Escolha a primeira história e escreva os critérios de aceite e os exemplos. Onde a resposta depende de uma pergunta em aberto, escreva a suposição que você fez.
7. Preencha a lista de prontidão do modelo para essa história e diga se ela está pronta para começar.

## Entregáveis

- `refinamento-ref03.md`: perguntas com o que muda, riscos, dependências e a divisão em histórias.
- `historia-ref03.md`: a primeira história, com o [modelo de história e critérios](../../modelos/historia-e-criterios.md), critérios, exemplos, suposições e a lista de prontidão.
- `autoavaliacao.md`: com o [modelo de autoavaliação](../../modelos/autoavaliacao.md).

## Ajuda 1

O capítulo do PIX por chave tem regras que a proposta não pode quebrar: a revisão antes de confirmar, o destinatário mascarado, a chave que muda entre a revisão e a confirmação, a chave própria e a chave de outra turma. Cada uma dessas regras gera pelo menos uma pergunta.

## Ajuda 2

Para dividir, experimente estes cortes: **criar** separado de **usar** (dar o apelido; pagar pelo apelido), **caminho feliz** separado das **exceções** (chave excluída, destinatário bloqueado), e **o mínimo útil** separado do **refinamento** (lista simples primeiro; busca e ordenação depois). Uma boa história pequena é independente, negociável, valiosa, estimável, pequena e testável.

## Critérios de conclusão

- Pelo menos 8 perguntas, cada uma com o que muda conforme a resposta.
- Pelo menos 3 riscos e 3 dependências, ligados a regras do guia.
- A proposta dividida em pelo menos 3 histórias, com o critério da divisão.
- A primeira história com pelo menos 6 critérios, exemplos e as suposições escritas.
- A lista de prontidão preenchida, com a conclusão "pronta" ou "não pronta" e o motivo.
- Nenhum trecho do material trata a proposta como funcionalidade existente.
- A autoavaliação está preenchida.

## Autoavaliação

- Qual pergunta você acha que mais mudaria o desenho da funcionalidade?
- Que regra do produto a proposta ameaçava, e como seus critérios a protegem?
- O que você aprendeu sobre o tamanho certo de uma história?
