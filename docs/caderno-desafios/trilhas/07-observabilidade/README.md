# Trilha 7: Observabilidade

[Voltar ao Caderno](../../README.md)

A tela mostra o resultado de uma ação. A observabilidade mostra o que aconteceu por dentro: métricas, logs e traces. Nesta trilha você usa esses três sinais para conferir o que fez, achar um pedido específico, avaliar a privacidade dos registros e relatar o que acontece quando um componente para.

**Nível:** do intermediário ao avançado. **Antes:** conclua a trilha [Fundamentos](../01-fundamentos/README.md) e o desafio [TF-05](../02-testes-funcionais/TF-05.md). A trilha [API](../03-api/README.md) ajuda, mas não é obrigatória. **Ordem:** faça os desafios na sequência.

| Desafio | O que você aprende | Nível |
|---|---|---|
| [OBS-01: Ler os painéis](OBS-01.md) | Comparar o que você fez com o que os painéis mostram | Intermediário |
| [OBS-02: Do código de suporte ao trace](OBS-02.md) | Achar um pedido nos logs e ler o caminho dele no trace | Intermediário |
| [OBS-03: Privacidade e utilidade da telemetria](OBS-03.md) | Conferir o que não pode aparecer e escrever critérios de observabilidade | Avançado |
| [OBS-04: Quando algo para](OBS-04.md) | Provocar uma parada, observar os sinais e relatar o incidente | Avançado |

## Antes de começar

- A trilha usa a **stack de observabilidade**, que é opcional e vem desligada. Ligue-a como no capítulo [Observabilidade](../../../guia-funcional/15-observabilidade.md#ligar).
- A stack pede mais memória do Docker. Os limites estão na seção "Stack de observabilidade" do [README deste repositório](../../../../README.md). Se a máquina ficar lenta, feche outros programas.
- **Não altere** os painéis, a configuração da stack nem o código.

O [relatório de incidente](../../modelos/relatorio-de-incidente.md) é o modelo novo desta trilha.

**Ao terminar a trilha**, você terá no portfólio uma comparação entre ações e painéis, uma investigação de pedidos, um conjunto de critérios de observabilidade e um relatório de incidente.

Próxima trilha: [Qualidade avançada](../08-qualidade-avancada/README.md), se você já fez a trilha API.
