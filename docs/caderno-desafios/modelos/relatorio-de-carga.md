# Modelo: relatório de carga

[Voltar ao Caderno](../README.md)

Um relatório de carga conta como o sistema se comportou com muitos pedidos, em que condições, e o que se pode concluir disso. Copie este modelo para o seu portfólio e preencha. Apague as orientações em itálico.

**O FinBank V2 não tem meta de desempenho.** Os números medidos valem para a sua máquina, naquele momento. Um limite que você escolher é uma hipótese sua, não um requisito do produto.

---

## Identificação

- **Desafio:** _ex.: QAV-04_
- **Autor:** _seu nome ou apelido_
- **Data:**
- **Ferramenta e versão:**

## Pergunta

_O que esta medição quer descobrir, em uma frase. "É rápido?" não é uma boa pergunta._

## Ambiente e limitações

- **Máquina:** _processador, memória, o que mais estava rodando._
- **O que roda junto:** _a ferramenta de carga, a aplicação, o banco e os painéis dividem a mesma máquina?_
- **O que estes números não permitem concluir:**

## Roteiro

- **Operações medidas:** _quais, e por que estas._
- **Preparação, fora da medição:** _entrada, dados, massa de teste._
- **Pausa entre ações:** _quanto tempo cada usuário espera, e por quê._

## Degraus

_A carga de cada degrau, quanto dura e por que você escolheu esse número._

| Degrau | Usuários simultâneos | Duração | Por que |
|---|---|---|---|
| 1 | | | |

## Resultados

| Degrau | Pedidos por segundo | p50 | p95 | Erros | Observação |
|---|---|---|---|---|---|
| 1 | | | | | |

_Compare o que a ferramenta mediu com o que o painel técnico mostrou. Se diferirem, por quê?_

## Hipóteses

_Limites que você usou, se usou (no k6, `thresholds`). Cada um com a justificativa e se a medição a sustentou._

| Hipótese | Por que este número | Resultado |
|---|---|---|
| | | |

## Integridade depois da carga

_Saldos, extratos e reconciliação antes e depois._

## Conclusões

_O que você afirma com confiança, o que só suspeita e o que mediria a seguir._
