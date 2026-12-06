# API-02: Sessão e autenticação

[Voltar à trilha](README.md)

- **Trilha:** API
- **Nível:** intermediário

## Objetivo

Testar como a API sabe quem você é e o que você pode fazer: sessão por cookie, proteção contra falsificação de pedidos (CSRF), perfis, troca de senha obrigatória, saída e limite de tentativas.

## Pré-requisitos

- API-01 concluído.
- Ler, em [Contratos públicos](../../../guia-funcional/14-contratos-publicos.md), **Entrar pela API** e **Erros**, e, em [Regras gerais](../../../guia-funcional/03-regras-gerais.md), **Sessões e senhas**.
- Uma turma nova com pelo menos **dois** clientes ainda com a credencial temporária. Um deles será usado só no teste de limite de tentativas.

## Passos

1. **CSRF:** tente entrar sem o cabeçalho `X-CSRF-Token`, com um token inventado e com o token certo. Depois de entrar, use o token antigo (de antes da entrada) num `POST`.
2. **Sem sessão:** chame uma consulta do cliente sem cookie.
3. **Troca de senha obrigatória:** entre com a credencial temporária de um cliente. Observe o que a resposta indica e tente consultas antes de trocar a senha. Depois troque e tente de novo.
4. **Perfil:** como cliente, chame uma rota de facilitador.
5. **Saída:** abra duas sessões do mesmo cliente (dois arquivos de cookies). Saia de uma com `logout` e confira as duas. Depois abra outra e use `logout-all`.
6. **Limite de tentativas:** com o segundo cliente, erre a senha de propósito até a API pedir espera. Pare na primeira resposta de espera. Anote o status, o código e o cabeçalho `Retry-After`. Tente a senha certa durante a espera. Espere o tempo indicado e entre com a senha certa. Por fim, erre uma vez de novo e observe a contagem.
7. Registre cada pedido, a resposta e a regra que ela confirma.

**Cuidado no passo 6:** cada falha durante a espera aumenta o próximo tempo, que pode chegar a 15 minutos. Pare na primeira resposta de espera. Se exagerar, continue os outros passos com outro cliente.

## Entregáveis

- `plano-de-teste.md`: com o [modelo](../../modelos/plano-de-teste.md), um caso por passo e o registro de execução com status e `code`.
- Um relatório para cada divergência, dúvida ou melhoria, com o [modelo](../../modelos/relatorio-de-defeito.md).
- `autoavaliacao.md`: com o [modelo de autoavaliação](../../modelos/autoavaliacao.md).

## Ajuda 1

Com curl, `-c jar -b jar` guarda e manda os cookies; use um arquivo diferente para cada sessão (`-c jar1 -b jar1`). O `-i` mostra os cabeçalhos da resposta, onde aparecem `Set-Cookie` e `Retry-After`. O token CSRF novo vem no corpo da resposta da entrada.

## Ajuda 2

Organize os casos numa matriz de "quem" × "o quê":

| Situação | Consulta do cliente | Ação do cliente | Rota de facilitador |
|---|---|---|---|
| Sem sessão | | | |
| Sessão com troca pendente | | | |
| Cliente com sessão | | | |
| Depois do logout | | | |

Em cada célula, escreva o status e o `code` esperados antes de executar. Use o `code`, e não o texto do `title`, para comparar.

## Critérios de conclusão

- Os seis passos têm casos executados, com status e `code` registrados.
- A matriz do passo a passo tem esperado e obtido em todas as células usadas.
- O limite de tentativas foi testado até a primeira espera, com o `Retry-After`, a senha certa durante a espera e a volta depois dela.
- Nenhuma senha, credencial, token ou cookie aparece nas entregas.
- A autoavaliação está preenchida.

## Autoavaliação

- Por que a API troca o token CSRF depois da entrada?
- Por que a resposta de senha errada é a mesma para um e-mail que existe e para um que não existe?
- O que mudaria no seu teste se o limite de tentativas fosse por endereço de rede?
