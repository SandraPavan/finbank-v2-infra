# 11. Facilitador

[Voltar ao índice](README.md)

O facilitador administra as turmas a que está vinculado. Ele entra pelo **Sou facilitador** e chega à lista **Workspaces**. Ao abrir uma turma, vê o menu dela: **Clientes**, **Solicitações**, **Configurações da turma**, **Integridade**, **Modo educacional** e **PIX Automático**.

Como preparar uma turma nova com clientes prontos está no [Primeiro acesso](05-primeiro-acesso.md#3-preparar-uma-turma-nova-com-clientes).

## Clientes

**Caminho:** turma → **Clientes**.

A lista mostra o **E-mail** e o **Estado** (**Ativo** ou **Desativado**) de cada cliente, 20 por vez (**Carregar mais**). Em **Ações**:

- **Ver conta:** abre a conta do cliente (abaixo).
- **Desativar** e **Reativar**: com confirmação ("Desativar …? As sessões serão encerradas."). Cliente desativado não entra, e as sessões dele terminam na hora.
- **Emitir credencial temporária:** para um cliente que esqueceu a senha. Depois de confirmar, a credencial aparece uma única vez, com o botão **Copiar**. A senha e as sessões atuais do cliente deixam de valer na hora.

## Conta do cliente

**Caminho:** **Clientes** → **Ver conta**.

A tela **Conta do cliente** mostra o **Saldo**, a **Situação**, o **Histórico de bloqueios**, as **Chaves PIX** ativas (só leitura) e o **Extrato**.

**Bloquear e desbloquear:**

1. Em **Bloqueio**, preencha a **Justificativa**, de 10 a 200 caracteres. Ela fica no histórico da conta.
2. Clique em **Bloquear conta** ou **Desbloquear conta** e confirme.

Conta bloqueada não envia nem recebe PIX e não recebe crédito, mas o cliente continua entrando e consultando. O saldo não muda com o bloqueio.

**Conceder crédito educacional:**

1. Em **Crédito educacional**, preencha **Valor (R$)**, maior que zero e com até duas casas, e a **Justificativa**, de 10 a 200 caracteres.
2. Clique em **Conceder crédito** e confirme.

Regras do crédito:

- É a única forma de colocar dinheiro numa conta.
- Há um limite por crédito e um limite acumulado por conta. Os valores padrão são R$ 1.000,00 por crédito e R$ 10.000,00 por conta; a configuração está no README do `finbank-v2-api`.
- O crédito inicial da preparação da turma também conta no acumulado: com R$ 100,00 iniciais, a conta aceita mais R$ 9.900,00 em créditos.
- Não pode ser estornado.
- Repetir o mesmo pedido não credita de novo: "Este crédito já tinha sido registrado; nada foi creditado de novo."
- A seção só aparece com a conta ativa e sem bloqueio de integridade.

**Recusas:** "O valor passa do limite do crédito educacional.", "A conta está bloqueada: desbloqueie antes de creditar.", "Movimentações suspensas por bloqueio de integridade; o operador precisa liberar." e "Os dados mudaram desde a última tentativa. Confira e envie de novo."

## Solicitações de abertura

**Caminho:** turma → **Solicitações**.

A lista mostra, por ordem de recebimento, **Nome**, **E-mail**, **Estado**, **Data do ambiente** do pedido, **Recebida em** e **Decidida em**. O filtro **Mostrar** escolhe **Pendentes**, **Aprovadas**, **Rejeitadas** ou **Todas**. CPF e telefone não aparecem para o facilitador.

- **Aprovar:** a conta é aberta na hora, com saldo zero.
- **Rejeitar:** o CPF e o e-mail ficam livres para outro pedido.

Cada solicitação é decidida uma vez. Se outra sessão decidiu antes, a tela avisa: "Esta solicitação já foi decidida. A lista foi atualizada."

## Configurações da turma

**Caminho:** turma → **Configurações da turma**.

**Aprovação de novas contas:** escolha **Automática: a conta abre na hora** ou **Manual: você aprova ou rejeita cada pedido** e clique em **Salvar**.

**Código de inscrição:**

- A tela diz se a turma é individual ("o código é opcional") ou compartilhada ("o código é obrigatório"), e se "Há um código vigente." A modalidade é escolhida na criação da turma e não muda.
- **Gerar código** (ou **Gerar novo código**): o código aparece uma única vez, com **Copiar**. Gerar um novo invalida o anterior na hora.
- **Revogar código:** novas solicitações não podem mais usá-lo.
- Numa turma individual, enquanto houver código vigente, ele é exigido nas solicitações. Veja [Abrir conta](07-conta-e-extrato.md#abrir-conta-por-solicitação).

**Data do ambiente:**

1. A tela mostra a **Data atual** da turma.
2. Preencha **Nova data**, de 01/01/2000 a 31/12/2099, clique em **Alterar data** e confirme.

Regras da data:

- Avança no máximo 366 dias por vez. Para ir mais longe, mude em etapas.
- Voltar a data é permitido, sem limite.
- A mudança vale para a turma inteira e para mais nenhuma. Ela afeta a idade em novas solicitações, os vencimentos do PIX Automático e a expiração de autorizações.
- Sessões, credenciais temporárias e o período do extrato seguem o tempo real, não a data do ambiente.

**Recusas:** "A data avança no máximo 366 dias por vez. Para ir mais longe, mude em etapas.", "Informe uma data de 01/01/2000 a 31/12/2099." e, quando outra sessão mudou a configuração antes, "Outra sessão alterou esta configuração. Mostramos o valor atual; confira e tente de novo."

**Para testar:** um facilitador tentando abrir uma turma a que não está vinculado, o crédito nos limites (somando o crédito inicial) e repetido, bloqueio e PIX ao mesmo tempo, as duas políticas de aprovação, o código de inscrição gerado, trocado e revogado, e a data do ambiente nas fronteiras e em sessões abertas ao mesmo tempo.

Próximo: [Integridade](12-integridade.md).
