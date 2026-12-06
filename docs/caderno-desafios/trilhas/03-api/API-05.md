# API-05: Isolamento

[Voltar à trilha](README.md)

- **Trilha:** API
- **Nível:** avançado

## Objetivo

Testar que cada turma é um mundo separado e que cada cliente só alcança o que é seu. Isolamento é uma propriedade de segurança: testá-la exige pensar como alguém que tenta alcançar o que não deveria, com dados de pelo menos duas turmas.

## Pré-requisitos

- API-01 a API-04 concluídos.
- Ler [Papéis e turmas](../../../guia-funcional/02-papeis-e-turmas.md) e, em [Contratos públicos](../../../guia-funcional/14-contratos-publicos.md), **Erros**.
- Duas turmas, cada uma com um facilitador diferente:
  - a primeira, preparada pelo seu facilitador habitual, com dois clientes;
  - a segunda, preparada por outro facilitador. Crie esse facilitador pelo operador, na pasta `finbank-v2-infra`:

    ```sh
    scripts/admin.sh bootstrap --alias outra-turma --email facilitador.dois@example.test
    ```

    Entre como esse facilitador e use **Preparar nova turma** para criar a segunda turma, com um cliente.
- Um terceiro facilitador, sem vínculo com nenhuma turma:

  ```sh
  scripts/admin.sh facilitator create --email facilitador.tres@example.test
  ```

## Passos

1. **Planeje antes.** Liste os recursos que têm identificador próprio na especificação (comprovante de PIX, chave PIX, autorização de PIX Automático, cliente, turma) e as consultas e ações sobre cada um.
2. **Entre turmas, como cliente:** com um cliente da segunda turma, tente ler e agir sobre recursos da primeira, usando os identificadores reais deles. Tente também um PIX para uma chave da outra turma.
3. **Na mesma turma, entre clientes:** tente ler o comprovante e excluir a chave de outro cliente da mesma turma.
4. **Entre turmas, como facilitador:** com o facilitador da primeira turma, tente consultar e alterar a segunda (clientes, conta de cliente, crédito, data do ambiente, configurações).
5. **Vínculo:** com o terceiro facilitador, veja a lista de turmas e tente abrir a primeira. Peça ao operador o vínculo (`scripts/admin.sh membership grant --alias <turma> --email facilitador.tres@example.test`), tente de novo, e depois revogue (`membership revoke`) e tente com a mesma sessão.
6. **Perfil:** com um cliente, tente rotas de facilitador da própria turma.
7. **Comparação:** para cada recusa, compare com a resposta para um identificador que não existe e para um identificador malformado. A resposta revela se o recurso existe?
8. Registre tudo numa matriz: quem, o quê, de qual turma, resposta esperada e obtida.

## Entregáveis

- `plano-de-teste.md`: com o [modelo](../../modelos/plano-de-teste.md), com a matriz do passo 8 e o registro de execução.
- Um relatório para cada divergência, dúvida ou melhoria, com o [modelo](../../modelos/relatorio-de-defeito.md).
- `autoavaliacao.md`: com o [modelo de autoavaliação](../../modelos/autoavaliacao.md).

## Ajuda 1

Para ter identificadores reais da outra turma, use as consultas de listagem de cada lado (chaves, histórico PIX, autorizações, clientes) antes de trocar de sessão. As turmas preparadas criam clientes com os mesmos e-mails fictícios: confira em qual turma cada sessão entrou pela resposta da entrada.

## Ajuda 2

Teste cada recurso com quatro identificadores:

| Identificador | Esperado |
|---|---|
| Do próprio usuário | sucesso |
| De outra pessoa da mesma turma | |
| De outra turma | |
| Inexistente, e malformado | |

Se as três últimas linhas tiverem respostas diferentes entre si, a diferença revela informação. Pense em quem ganharia com ela.

## Critérios de conclusão

- O inventário de recursos com identificador foi feito antes da execução.
- Os passos 2 a 6 foram executados, com pelo menos três recursos diferentes no passo 2.
- O vínculo do facilitador foi testado antes, durante e depois da revogação.
- A comparação do passo 7 foi feita para cada recusa.
- A matriz tem esperado e obtido em todas as linhas.
- A autoavaliação está preenchida.

## Autoavaliação

- Por que a API responde igual para "não existe" e "não é seu"?
- Que recurso foi mais difícil de testar, e por quê?
- Como você manteria esses testes na automação, se cada execução cria turmas novas?
