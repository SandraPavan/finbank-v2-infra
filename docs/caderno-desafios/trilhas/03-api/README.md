# Trilha 3: API

[Voltar ao Caderno](../../README.md)

Nesta trilha você testa a API do FinBank V2 por fora, como um cliente qualquer faria: lendo a especificação, conferindo as respostas e provando o que acontece em cada borda. É a base para automatizar na trilha seguinte.

**Nível:** de intermediário a avançado. **Antes:** conclua a trilha [Fundamentos](../01-fundamentos/README.md) e o desafio [TF-05](../02-testes-funcionais/TF-05.md). **Leia** o capítulo [Contratos públicos](../../../guia-funcional/14-contratos-publicos.md) do guia inteiro.

| Desafio | O que você aprende | Nível |
|---|---|---|
| [API-01: Contrato](API-01.md) | Ler uma especificação OpenAPI e compará-la com as respostas reais | Intermediário |
| [API-02: Sessão e autenticação](API-02.md) | Testar sessão, CSRF, perfis e limite de tentativas | Intermediário |
| [API-03: Idempotência](API-03.md) | Provar que repetir um pedido não faz a operação duas vezes | Intermediário |
| [API-04: Validação e erros](API-04.md) | Testar formatos, mensagens de erro e correlação | Intermediário |
| [API-05: Isolamento](API-05.md) | Testar que uma turma ou um cliente não alcança dados de outro | Avançado |

## Ferramenta

Use a ferramenta que preferir: curl, Postman, Insomnia, Bruno, HTTPie ou um script seu. Os exemplos usam curl, como no guia. Anote no plano qual ferramenta usou e por quê.

## O que vale em todos os desafios

- A API fica em `http://127.0.0.1:13000/api/v1`, só na sua máquina.
- Use só o que o guia e a especificação OpenAPI mostram. Não altere o banco de dados nem o código.
- Prepare uma turma nova para cada desafio, pela tela ([Primeiro acesso](../../../guia-funcional/05-primeiro-acesso.md#3-preparar-uma-turma-nova-com-clientes)) ou pela própria API. Para repetir um desafio com o mesmo código de turma, você também pode [reiniciar a turma](../../../guia-funcional/11-facilitador.md#reiniciar-turma).
- Nunca guarde senhas, credenciais ou cookies no portfólio. Nos exemplos, troque valores por marcadores como `<senha>`.

O entregável principal é o [plano de teste](../../modelos/plano-de-teste.md), com os pedidos que você fez e as respostas obtidas no registro de execução.

Próxima trilha: [Automação](../04-automacao/README.md).
