# REF-01: Da regra ao critério de aceite

[Voltar à trilha](README.md)

- **Trilha:** Refinamento
- **Nível:** intermediário

## Objetivo

Transformar a descrição de uma funcionalidade numa história com critérios de aceite que qualquer pessoa do time consiga conferir. Critérios claros evitam a discussão "estava pronto ou não?" depois da entrega.

## Pré-requisitos

- Trilha Testes funcionais concluída.
- Escolher **uma** funcionalidade: [chaves PIX](../../../guia-funcional/08-pix-por-chave.md) ou a [autorização de PIX Automático](../../../guia-funcional/10-pix-automatico.md).
- Uma turma preparada com dois clientes com saldo ([Preparar uma turma nova](../../../guia-funcional/05-primeiro-acesso.md#3-preparar-uma-turma-nova-com-clientes)).

## Passos

1. Leia o capítulo da funcionalidade escolhida. Escreva a **história** no formato "Como…, quero…, para…". Se precisar de "e" para descrever o que a pessoa faz, escreva duas histórias e escolha uma.
2. Escreva os **critérios de aceite** no formato "Dado… quando… então…". Cubra o caminho principal, as regras e cada recusa que o guia descreve. O "então" precisa ser algo que dá para ver.
3. Para cada critério, anote a **fonte**: o capítulo e a seção do guia. Se você escreveu um critério que o guia não sustenta, marque como "pergunta ao time".
4. Confira **cada** critério no sistema. Anote o que fez e o que viu.
5. Revise os critérios com o que aprendeu: algum estava vago? Algum resultado da tela foi diferente do que você escreveu? Reescreva e registre o que mudou.

## Entregáveis

- `historia-ref01.md`: com o [modelo de história e critérios](../../modelos/historia-e-criterios.md), incluindo a fonte e o resultado da conferência de cada critério.
- Um [relatório](../../modelos/relatorio-de-defeito.md) para cada divergência, dúvida ou melhoria.
- `autoavaliacao.md`: com o [modelo de autoavaliação](../../modelos/autoavaliacao.md).

## Ajuda 1

As seções **Regras**, **Recusas** e **Para testar** do capítulo são a matéria-prima. Uma recusa vira quase sempre um critério: "Dado [a condição que causa a recusa], quando [a ação], então [a mensagem e o que não muda]".

## Ajuda 2

Um bom critério passa em três perguntas:

1. **Dá para ver?** O "então" aponta algo na tela, no extrato ou no histórico.
2. **Dá para errar?** Existe um jeito do sistema falhar nele. "O sistema funciona corretamente" não é critério.
3. **É um só?** Se o "então" tem duas coisas independentes, separe em dois critérios.

Não esqueça do que **não** deve acontecer: numa recusa, o saldo e as listas continuam iguais.

## Critérios de conclusão

- Uma história no formato pedido, com papel, ação e benefício.
- Pelo menos 8 critérios "Dado… quando… então…", com pelo menos 3 de recusa.
- Cada critério tem a fonte ou está marcado como pergunta ao time.
- Cada critério foi conferido no sistema, com o que você fez e viu.
- Pelo menos um critério reescrito depois da conferência, com o motivo.
- A autoavaliação está preenchida.

## Autoavaliação

- Qual critério foi mais difícil de deixar observável?
- A conferência mudou algum critério? O que você aprendeu com isso?
- Que critério você escreveria diferente se fosse automatizar a conferência?
