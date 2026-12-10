# QAV-01: Acessibilidade

[Voltar à trilha](README.md)

- **Trilha:** Qualidade avançada
- **Nível:** avançado

## Objetivo

Avaliar se uma pessoa consegue usar o FinBank V2 sem mouse, com a tela ampliada ou guiada pelos textos. Você aprende também o limite das ferramentas automáticas: o que elas acham e o que só uma pessoa percebe.

## Pré-requisitos

- [REF-04](../05-refinamento/REF-04.md) ajuda, mas não é obrigatório.
- Uma turma preparada com dois clientes com saldo, um deles com uma chave PIX cadastrada.
- Um navegador atualizado.

## Passos

1. Escolha **duas jornadas**, uma delas o PIX por chave, da entrada até o comprovante. Se escolher uma do facilitador, prefira uma com confirmação, como bloquear uma conta.
2. **Só com o teclado**, faça cada jornada inteira, sem tocar no mouse. Anote, a cada passo: onde está o foco, se dá para vê-lo, se a ordem faz sentido e para onde ele vai depois de cada ação.
3. **Erros:** provoque pelo menos três erros de preenchimento. O foco vai para onde? A mensagem diz qual campo e o que fazer?
4. **Diálogos:** abra uma confirmação. O foco entra nela? Dá para sair dela pelo teclado? Para onde o foco volta?
5. **Ampliação:** repita uma jornada com o zoom do navegador em 200%. Algo some, se sobrepõe ou obriga a rolar para os lados?
6. **Estrutura:** em cada tela, confira o título da página, o idioma, os títulos internos e o rótulo de cada campo. Alguma informação depende só da cor?
7. **Opcional:** rode uma ferramenta automática de acessibilidade do navegador, à sua escolha, nas mesmas telas.
8. **Opcional:** faça uma jornada com o leitor de tela do seu sistema.
9. Monte a **comparação**: o que você achou à mão, o que a ferramenta achou, e o que só um dos dois podia achar.

## Entregáveis

- `acessibilidade-qav01.md`: com o [modelo de plano de teste](../../modelos/plano-de-teste.md), com o registro das jornadas e a comparação do passo 9. Se não usou ferramenta, diga o que espera que ela acharia e o que não acharia.
- Um [relatório](../../modelos/relatorio-de-defeito.md) para cada divergência, dúvida ou melhoria, com quem seria afetado.
- `autoavaliacao.md`: com o [modelo de autoavaliação](../../modelos/autoavaliacao.md).

## Ajuda 1

**Tab** avança, **Shift+Tab** volta, **Enter** aciona, **Espaço** marca, **Esc** fecha diálogos, e as setas mudam a opção num grupo. Comece cada tela sem clicar em nada: um clique já muda o foco.

O guia não descreve acessibilidade. Suas expectativas são suas: escreva-as antes de testar.

## Ajuda 2

Use quatro perguntas, conhecidas dos critérios WCAG (aqui, só como referência de estudo):

1. **Percebo?** Vejo ou ouço tudo, inclusive ampliado e sem depender da cor.
2. **Opero?** Consigo fazer tudo pelo teclado.
3. **Entendo?** Rótulos, mensagens e ordem fazem sentido.
4. **Outra tecnologia entende?** Um leitor de tela saberia o nome e o estado de cada elemento.

Uma ferramenta vê se um rótulo **existe**. Só uma pessoa vê se ele **ajuda**.

## Critérios de conclusão

- Duas jornadas completas só com o teclado, com o foco registrado passo a passo.
- Pelo menos três erros e um diálogo avaliados.
- Uma jornada avaliada com zoom de 200%.
- A estrutura conferida em pelo menos quatro telas.
- Cada achado diz quem seria afetado e como, sem declarar o produto "acessível" ou "não acessível".
- A comparação entre o exame manual e o automático está feita ou justificada.
- A autoavaliação está preenchida.

## Autoavaliação

- O que você nunca tinha percebido por usar sempre o mouse?
- Que achado uma ferramenta nunca faria?
- Como você colocaria a acessibilidade no trabalho de todo dia, e não só num desafio?
