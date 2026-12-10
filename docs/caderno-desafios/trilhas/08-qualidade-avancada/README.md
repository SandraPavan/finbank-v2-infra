# Trilha 8: Qualidade avançada

[Voltar ao Caderno](../../README.md)

Um sistema pode cumprir todas as regras e ainda assim excluir quem usa teclado, se confundir quando duas pessoas agem juntas ou ficar lento com gente demais. Esta trilha testa essas qualidades: acessibilidade, isolamento, concorrência e comportamento sob carga.

**Nível:** avançado. **Antes:** conclua a trilha [API](../03-api/README.md). O QAV-04 usa também o painel técnico: veja o capítulo [Observabilidade](../../../guia-funcional/15-observabilidade.md). **Ordem:** o QAV-01 pode ser feito a qualquer momento; os outros, na sequência.

| Desafio | O que você aprende |
|---|---|
| [QAV-01: Acessibilidade](QAV-01.md) | Usar o produto sem mouse, com zoom e com ferramenta automática, e saber o que cada forma revela |
| [QAV-02: Isolamento além da API](QAV-02.md) | Testar a separação no tempo, nos canais e nas chaves de idempotência |
| [QAV-03: Concorrência e repetição](QAV-03.md) | Provocar ações simultâneas e provar que o resultado continua correto |
| [QAV-04: Uma noção de carga](QAV-04.md) | Medir o comportamento com mais pedidos e concluir só o que a medição permite |

## Cuidados

- **Carga e concorrência só no seu ambiente.** Nunca numa instalação usada por outras pessoas.
- **Sem metas.** O FinBank V2 não declara meta de desempenho nem conformidade de acessibilidade. Você mede, observa e argumenta.
- As operações com dinheiro são simuladas, mas o cuidado é de verdade: confira os saldos antes e depois.

O [relatório de carga](../../modelos/relatorio-de-carga.md) é o modelo novo desta trilha.

**Ao terminar a trilha**, você terá no portfólio uma avaliação de acessibilidade, uma análise de isolamento, um estudo de concorrência e um relatório de carga.
