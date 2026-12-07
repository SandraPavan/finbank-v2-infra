# AUT-01: Decidir o que automatizar

[Voltar à trilha](README.md)

- **Trilha:** Automação
- **Nível:** avançado
- **Módulo:** A, decisão e estratégia
- **Objetivos CTAL-TAE:** TAE-1.1.1, TAE-1.2.1, TAE-1.2.2

## Objetivo

Decidir, com argumentos, se e o que automatizar nos testes do FinBank V2. Automação custa: tempo para construir, para manter e para entender as falhas. Uma boa decisão diz o que se ganha, o que se gasta e o que fica de fora.

## Pré-requisitos

- Trilha API concluída.
- Os seus planos de teste da trilha 2 e da trilha 3, que serão a fonte dos candidatos.

## Passos

1. Escreva o **objetivo** da automação para o FinBank V2: que problema ela resolve e para quem. Por exemplo: conferir rapidamente, depois de cada mudança, que o dinheiro continua certo.
2. Liste os **candidatos**: casos de teste dos seus planos anteriores que poderiam ser automatizados.
3. Para cada candidato, avalie:
   - quantas vezes o teste seria executado;
   - o risco que ele cobre;
   - o custo de automatizar e de manter;
   - o nível mais adequado: API, tela ou ponta a ponta.
4. Escolha o **escopo**: o que entra na primeira versão, o que fica para depois e o que não deve ser automatizado, com o motivo.
5. Faça a **análise de viabilidade**: benefícios esperados, custos, riscos (por exemplo, testes instáveis, dados que se acumulam, processos assíncronos como o PIX Automático) e o que o FinBank V2 oferece para tornar a automação possível.
6. Descreva o **ciclo de vida**: como o FinBank V2 é desenvolvido (por exemplo, uma história de cada vez, com entregas curtas) e o que isso muda na automação. Diga quando os testes automatizados são escritos, em que momento rodam e o que acontece com eles quando uma história muda o comportamento. Compare com o que mudaria num desenvolvimento sequencial, com uma única entrega no fim.
7. Liste **ferramentas candidatas** para cada nível (sem escolher ainda: a escolha é no AUT-02).
8. Registre as decisões principais com o modelo de registro de decisão.

## Entregáveis

- `decisao-automacao.md`: objetivo, candidatos avaliados, escopo, viabilidade, ciclo de vida e ferramentas candidatas.
- `decisoes/RD-01.md` (e outros): com o [modelo de registro de decisão](../../modelos/registro-de-decisao.md).
- `autoavaliacao.md`: com o [modelo de autoavaliação](../../modelos/autoavaliacao.md).

## Ajuda 1

Os quadros **Para testar** do guia e os seus relatórios das trilhas anteriores mostram onde estão os riscos. Pense também no que é caro de fazer à mão: preparar dados, repetir muitas combinações, conferir saldos dos dois lados de um PIX.

## Ajuda 2

Uma tabela de priorização ajuda a decidir:

| Candidato | Frequência | Risco | Custo de automatizar | Custo de manter | Nível | Decisão |
|---|---|---|---|---|---|---|
| | alta, média, baixa | | | | API, tela, ponta a ponta | agora, depois, não |

Lembre da pirâmide de testes: muitos testes rápidos nas camadas de baixo (API), poucos pela tela.

## Critérios de conclusão

- O objetivo diz que problema a automação resolve e para quem.
- Pelo menos dez candidatos avaliados com os critérios do passo 3.
- O escopo separa agora, depois e não, com motivo em cada caso.
- A viabilidade traz benefícios, custos e riscos específicos do FinBank V2.
- O ciclo de vida diz quando os testes são escritos e rodam, e compara com um desenvolvimento sequencial.
- Pelo menos duas ferramentas candidatas por nível escolhido.
- Pelo menos um registro de decisão.
- A autoavaliação está preenchida.

## Autoavaliação

- Qual candidato você decidiu não automatizar, e por quê?
- O que tornaria a sua automação inútil em seis meses?
- Como você explicaria o custo da automação para quem paga por ela?
