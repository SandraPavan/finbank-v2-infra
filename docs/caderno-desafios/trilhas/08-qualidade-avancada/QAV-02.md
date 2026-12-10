# QAV-02: Isolamento além da API

[Voltar à trilha](README.md)

- **Trilha:** Qualidade avançada
- **Nível:** avançado

## Objetivo

No [API-05](../03-api/API-05.md), você testou se um cliente alcança o que é de outro. Aqui você testa três lados menos óbvios do isolamento: o **tempo** (um acesso que já valeu e não deveria valer mais), os **canais** (uma informação que chega por outro caminho) e as **chaves de idempotência** (pedidos de pessoas diferentes com o mesmo identificador).

## Pré-requisitos

- API-03 e API-05 concluídos.
- Ler, em [Facilitador](../../../guia-funcional/11-facilitador.md), **Clientes** e **Reiniciar turma**; em [PIX Automático](../../../guia-funcional/10-pix-automatico.md#notificações), **Notificações**; e [Regras gerais](../../../guia-funcional/03-regras-gerais.md).
- Duas turmas do mesmo facilitador, cada uma com dois clientes com saldo. Não use uma turma que queira guardar: uma delas será reiniciada.

## Passos

Para cada caso, escreva **antes** o que espera e a fonte. Se o guia não diz, escreva "o guia não diz" e a sua opinião.

1. **Tempo: sessões.** Com um cliente conectado em dois navegadores, teste o que acontece com as sessões abertas quando:
   - ele troca a senha num deles;
   - ele usa "Sair de todas as sessões";
   - o facilitador o desativa, e depois reativa;
   - o facilitador emite uma credencial temporária.
2. **Tempo: reinício.** Reinicie uma das turmas com um cliente conectado. A sessão dele vale? A senha antiga? O que ele vê ao agir numa tela que já estava aberta?
3. **Canais: endereço da tela.** Abra o comprovante de um PIX como quem pagou. Copie o endereço e abra-o como outro cliente da turma, como quem **recebeu**, como cliente da outra turma e sem entrar.
4. **Canais: notificações.** Peça e recuse uma autorização de PIX Automático entre dois clientes. Quem recebe cada aviso? Um terceiro cliente vê algo? E com o identificador de uma notificação alheia, pela API?
5. **Canais: chave PIX.** Na revisão de um PIX, compare a chave de um cliente da outra turma com uma chave inventada. A resposta é a mesma?
6. **Chaves de idempotência.** Use a **mesma** `Idempotency-Key` em pedidos de: dois clientes da mesma turma; e clientes de turmas diferentes. Inclua pelo menos um PIX. O guia não diz o que acontece: o que seria seguro, e o que seria perigoso? Confira o efeito nos saldos.
7. Monte a **matriz**: caso, o que você esperava e por quê, o que aconteceu e o risco se fosse diferente.

## Entregáveis

- `isolamento-qav02.md`: com o [modelo de plano de teste](../../modelos/plano-de-teste.md), com a matriz do passo 7.
- Um [relatório](../../modelos/relatorio-de-defeito.md) para cada divergência, dúvida ou melhoria.
- `autoavaliacao.md`: com o [modelo de autoavaliação](../../modelos/autoavaliacao.md).

## Ajuda 1

Uma janela anônima funciona como um segundo navegador. Duas abas comuns não: elas dividem a mesma sessão. Para o passo 6, o capítulo [Contratos públicos](../../../guia-funcional/14-contratos-publicos.md#idempotência) mostra o cabeçalho; use um arquivo de cookies por pessoa.

## Ajuda 2

Para o tempo, teste sempre **antes, durante e depois** da mudança, e com a **mesma** sessão: entrar de novo é outro teste. Lembre que uma tela já carregada pode mostrar dados antigos sem que haja falha; o que importa é a resposta ao próximo pedido.

Para as chaves de idempotência, imagine três desfechos: os dois pedidos acontecem; o segundo recebe o resultado do primeiro; o segundo é recusado. O que cada um revelaria a quem fez o segundo pedido?

## Critérios de conclusão

- Os quatro casos de sessão e o reinício foram testados com sessões já abertas.
- O comprovante foi aberto por pelo menos três pessoas diferentes de quem pagou, incluindo quem recebeu.
- As notificações foram conferidas nas duas partes e num terceiro cliente.
- A mesma chave de idempotência foi testada entre clientes e entre turmas, com os saldos antes e depois.
- A matriz tem esperado, fonte (ou "o guia não diz"), obtido e risco em todas as linhas.
- A autoavaliação está preenchida.

## Autoavaliação

- Em qual caso a tela e a API pareciam dizer coisas diferentes?
- Qual expectativa sua não estava no guia? Ela deveria estar?
- Que teste daqui você colocaria para rodar a cada mudança?
