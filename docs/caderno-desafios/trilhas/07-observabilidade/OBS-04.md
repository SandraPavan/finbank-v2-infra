# OBS-04: Quando algo para

[Voltar à trilha](README.md)

- **Trilha:** Observabilidade
- **Nível:** avançado

## Objetivo

Sistemas param. O que importa é perceber, entender o impacto e contar o que houve. Você provoca duas paradas controladas no seu ambiente, observa os sinais e escreve um relatório de incidente.

## Pré-requisitos

- OBS-02 concluído.
- Ler [Observabilidade](../../../guia-funcional/15-observabilidade.md), em especial **Como ler** e **Limites**, e [Integridade](../../../guia-funcional/12-integridade.md).
- A stack de observabilidade ligada e uma turma preparada com dois clientes com saldo.
- **Só no seu ambiente.** Nunca pare componentes de uma instalação usada por outras pessoas.

## Passos

1. Antes de parar qualquer coisa, escreva a **previsão** para cada parada: o que a pessoa vê na tela, o que os painéis mostram, o que continua funcionando. Anote os saldos e rode uma reconciliação.
2. **Parada A: a stack.** Na pasta `finbank-v2-infra`, pare só os componentes da observabilidade:

   ```sh
   docker compose -f compose.yaml -f compose.observability.yaml stop grafana prometheus loki tempo otel-collector
   ```

   Use a aplicação: entre, consulte e faça um PIX. Depois religue, trocando `stop` por `start`. O que aconteceu no período fica registrado em algum lugar?
3. **Parada B: a API.** Com os painéis abertos e um cliente com a tela de PIX pronta para confirmar, pare a API:

   ```sh
   docker compose -f compose.yaml -f compose.observability.yaml stop api
   ```

   Anote o horário. Tente confirmar o PIX e navegar. Acompanhe os painéis por pelo menos dois minutos: o que muda primeiro, e quanto tempo leva?
4. Religue a API, trocando `stop` por `start`. Anote quando a tela voltou e quando os painéis voltaram. Na tela do PIX, tente de novo. O que aconteceu com o pagamento?
5. Confira a **integridade**: saldos, extratos, histórico e uma nova reconciliação.
6. Escreva o **relatório de incidente** da parada B, como se fosse real. Compare com a sua previsão.
7. Confira que tudo voltou ao normal: `docker compose -f compose.yaml -f compose.observability.yaml ps` deve mostrar os componentes no ar.

## Entregáveis

- `previsao-obs04.md`: a previsão e a comparação com o que aconteceu, nas duas paradas.
- `incidente-obs04.md`: com o [modelo de relatório de incidente](../../modelos/relatorio-de-incidente.md).
- Um [relatório](../../modelos/relatorio-de-defeito.md) para cada divergência, dúvida ou melhoria.
- `autoavaliacao.md`: com o [modelo de autoavaliação](../../modelos/autoavaliacao.md).

## Ajuda 1

Os painéis não reagem na hora. O guia diz depois de quanto tempo eles ficam *sem dados*. A tela do PIX já prevê uma resposta que não chega: releia **Repetir não paga duas vezes** em [PIX por chave](../../../guia-funcional/08-pix-por-chave.md#fazer-pix).

## Ajuda 2

Monte a linha do tempo com três relógios: o que **você fez**, o que **a pessoa viu** e o que **os painéis mostraram**. A distância entre o começo do problema e o primeiro sinal é um dos números mais importantes do relatório. E cuidado com a ausência: se ninguém está medindo, o painel não mostra erro, mostra nada.

## Critérios de conclusão

- As previsões foram escritas antes das paradas.
- As duas paradas foram feitas, e o ambiente voltou ao normal.
- A linha do tempo tem horários e separa o que se fez, o que a pessoa viu e o que os painéis mostraram.
- O relatório diz o impacto, o que continuou funcionando e o que os sinais não mostraram.
- Saldos e reconciliação foram conferidos depois.
- O relatório tem pelo menos duas ações sugeridas, ligadas a problemas observados.
- A autoavaliação está preenchida.

## Autoavaliação

- Quanto tempo alguém levaria para perceber a parada sem estar olhando?
- Que previsão sua estava errada, e o que você aprendeu com ela?
- O relatório ajudaria alguém que não estava lá?
