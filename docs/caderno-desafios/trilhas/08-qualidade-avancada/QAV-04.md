# QAV-04: Uma noção de carga

[Voltar à trilha](README.md)

- **Trilha:** Qualidade avançada
- **Nível:** avançado

## Objetivo

Fazer um primeiro teste de carga com o k6 e aprender a parte mais difícil: **concluir só o que a medição permite**. Não há meta a atingir. O que importa é a pergunta, o método e a honestidade do relatório.

## Pré-requisitos

- QAV-03 concluído.
- A ferramenta **k6** instalada na sua máquina, pela documentação oficial dela.
- Ler [Observabilidade](../../../guia-funcional/15-observabilidade.md) e, em [Contratos públicos](../../../guia-funcional/14-contratos-publicos.md), **Entrar pela API** e **Valores**.
- A stack de observabilidade ligada, com o painel técnico aberto.
- Uma turma preparada com dois clientes ou mais, com a senha definida e um deles com uma chave PIX.
- **Só no seu ambiente**, pelo endereço da sua máquina. Nunca contra uma instalação de outras pessoas.

## Passos

1. Escreva a **pergunta** que a medição vai responder. Pense em como uma turma usaria o sistema e escolha **uma carga plausível para uma turma**, com a justificativa.
2. Anote o ambiente: a máquina, o que mais está rodando, e que a ferramenta e o sistema dividem os mesmos recursos. Anote também os saldos e rode uma reconciliação.
3. Escreva um **roteiro** em que cada usuário virtual entra **uma vez** e depois repete: consultar a conta, consultar o extrato e **revisar** um PIX, sem confirmar, com uma pausa entre as ações. Confira, com `check`, se cada resposta é a esperada.
4. Rode com **um** usuário por pouco tempo. Só continue quando todas as conferências passarem.
5. Suba em **pelo menos três degraus**, do tranquilo até acima da sua carga plausível. Anote, por degrau, pedidos por segundo, p50, p95 e erros.
6. Compare o que o k6 mediu com o painel técnico no mesmo período. Diferem? Por quê?
7. Procure **onde o comportamento muda**: a latência sobe, os erros aparecem, a máquina satura. Se não mudar, diga até onde você mediu.
8. Se quiser, transforme uma expectativa sua em `thresholds`, como **hipótese escrita e justificada**.
9. Confira a **integridade** depois: saldos, extratos e reconciliação.

## Entregáveis

- `carga-qav04.md`: com o [modelo de relatório de carga](../../modelos/relatorio-de-carga.md).
- `roteiro-qav04.js`: o roteiro, sem senhas. Passe-as por variável de ambiente.
- Um [relatório](../../modelos/relatorio-de-defeito.md) para cada divergência, dúvida ou melhoria.
- `autoavaliacao.md`: com o [modelo de autoavaliação](../../modelos/autoavaliacao.md).

## Ajuda 1

Reproduza primeiro a entrada com `curl`, como o guia mostra; o roteiro faz os mesmos passos. Quando algo falhar, imprima o status e o `code` da resposta de **um** usuário antes de aumentar a carga.

Como a revisão é um `POST`, ela precisa do token CSRF que a **entrada** devolve.

## Ajuda 2

Três armadilhas comuns:

- **A sessão some.** Por padrão, o k6 limpa os cookies a cada repetição. Procure `noCookiesReset` na documentação dele.
- **Medir a entrada sem querer.** Conferir uma senha é lento de propósito. Se o roteiro entra a cada repetição, o número fala da entrada, não da consulta. E uma senha errada no roteiro aciona o limite de tentativas.
- **Média que engana.** Poucos pedidos muito lentos somem na média. Olhe o p95 e o número de erros, e separe a medição por operação.

## Critérios de conclusão

- A pergunta e a carga escolhida estão justificadas antes da medição.
- O roteiro entra uma vez por usuário, confere as respostas e não tem senhas.
- Pelo menos três degraus medidos, com p50, p95 e erros.
- A medição do k6 foi comparada com o painel técnico.
- As limitações do ambiente estão escritas, e nenhuma conclusão vai além delas.
- A integridade foi conferida antes e depois.
- A autoavaliação está preenchida.

## Autoavaliação

- O que os seus números **não** dizem sobre o sistema?
- Se outra pessoa rodasse o seu roteiro, o que precisaria saber para comparar?
- Como você responderia a quem perguntasse "então, o sistema aguenta"?
