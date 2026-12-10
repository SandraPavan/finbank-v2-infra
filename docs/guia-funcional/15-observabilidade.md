# 15. Observabilidade

[Voltar ao índice](README.md)

A observabilidade mostra o que o sistema está fazendo por dentro: métricas (números ao longo do tempo), logs (registros de cada evento) e traces (o caminho de um pedido pelos componentes). No FinBank V2, ela vem numa **stack opcional**, que roda na sua máquina, com o Grafana como tela.

O FinBank V2 funciona igual sem a stack. Sem ela, os logs continuam disponíveis em `docker compose logs api` e `docker compose logs worker`.

## Ligar

Na pasta `finbank-v2-infra`, com o `.env` já criado ([Instalação](04-instalacao.md)):

1. No `.env`, troque a senha `OBS_GRAFANA_ADMIN_PASSWORD`. O usuário é `OBS_GRAFANA_ADMIN_USER`. Os dois são obrigatórios para a stack.
2. Suba tudo com o arquivo adicional:

```sh
docker compose -f compose.yaml -f compose.observability.yaml up -d --build --wait
```

3. Abra `http://127.0.0.1:13300` e entre com o usuário e a senha do `.env`. Sem login, o Grafana não mostra nada.

Para parar, use o mesmo `scripts/down.sh` de sempre: ele para também a stack e preserva os dados. O `scripts/reset-data.sh --confirm-destroy-finbank-v2-data` apaga também os dados da stack.

Com a stack ligada, os comandos do `scripts/admin.sh` mostram um aviso de "orphan containers". Ele se refere aos serviços da stack e pode ser ignorado.

## Dashboards

Em **Dashboards**, na pasta **FinBank V2**, há dois painéis prontos. Eles não podem ser editados nem excluídos pela tela.

**FinBank V2 — Técnico:**

- disponibilidade observada;
- latência (p50, p95 e p99) e latência por rota;
- requisições e erros por classe e por rota;
- falhas de persistência e novas tentativas;
- ciclos do worker e idade do último ciclo;
- entregas e filas de notificações;
- memória e CPU da API, do worker e dos componentes da stack;
- alvos no ar.

**FinBank V2 — Domínio:**

- PIX concluídos e recusados, com os motivos e as modalidades;
- créditos educacionais;
- competências do PIX Automático por resultado e motivo, e as que aguardam pagamento;
- preparações de turma;
- recusas por integridade.

**Como ler:**

- Os dashboards **somam todas as turmas**. Não há dado por turma, cliente ou pagamento, nem valores em reais.
- O resultado oficial está no extrato, no histórico e na reconciliação, não nos dashboards.
- **As contagens são estimativas**, calculadas a partir de medições enviadas a cada 15 segundos. Espere um minuto para ver uma ação nova. Nos primeiros 5 minutos depois de ligar o ambiente, e em números maiores, o painel pode diferir um pouco do extrato.
- Os contadores principais começam em zero quando o ambiente liga. As barras por motivo e modalidade mostram só o que ocorreu no período.
- **Sem dados não é zero.** Se a API ou o worker param de enviar por mais de 45 segundos, os painéis deles ficam *sem dados*, nunca 0% ou 100%.
- **Não há meta.** A disponibilidade aparece como observada, sem limite colorido nem alerta. A meta depende de como o ambiente será operado, o que ainda não foi decidido.
- A única variável é o ambiente.

## Achar um pedido nos logs e no trace

Um erro inesperado na tela mostra "Código para suporte: …". Esse código é o `correlationId` do pedido. Pela API, ele vem no corpo do erro e no cabeçalho `X-Correlation-ID` ([Contratos públicos](14-contratos-publicos.md#correlação)).

1. No Grafana, abra **Explore** (os dashboards têm um atalho no topo) e escolha a fonte **Loki**.
2. Busque pelo código no serviço da API:

```text
{service_name="finbank-v2-api"} |= "<correlationId>"
```

3. A linha do log é um JSON com o evento, a rota, o status, o `code` do erro, a duração e o `traceId`, por exemplo:

```json
{"service":"finbank-v2-api","level":"info","event":"http.request","correlationId":"...","traceId":"...","method":"POST","route":"/api/v1/pix/keys","code":"PIX_KEY_DATA_UNAVAILABLE","status":422,"durationMs":3.3}
```

4. Clique no `traceId` para abrir o trace no **Tempo**. Ele mostra as etapas do pedido, como a autorização e as consultas ao banco, com a duração de cada uma.

Para o worker, use `{service_name="finbank-v2-worker"}`. Os índices de busca são só `service_name`, `deployment_environment_name` e `level`. O resto se procura no texto da linha, com `|=` ou `| json`.

**O que não aparece:** os logs e os traces não têm e-mail, CPF, nome, chave PIX, senha, token nem valores enviados. Isso é proposital.

## Limites

- **Só uso local:** sem HTTPS e sem controle por turma (quem entra vê a telemetria de todas as turmas). Não publique a porta do Grafana em rede.
- **Retenção:** os logs ficam 7 dias, os traces 3 dias e as métricas 15 dias, por padrão. Os valores ficam no `.env`.
- **Falha da stack:** se a stack cair, a API e o worker continuam funcionando normalmente. O que não foi enviado se perde, sem efeito em saldos ou pagamentos.

Os parâmetros, as imagens e os limites de memória estão na seção "Stack de observabilidade" do [README deste repositório](../../README.md).

**Para testar:** um pedido com erro achado pelo `correlationId` até o trace, os painéis durante uma série de PIX, o *sem dados* com a API parada, e a API funcionando com a stack parada.

[Voltar ao índice](README.md)
