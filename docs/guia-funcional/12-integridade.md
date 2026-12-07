# 12. Integridade

[Voltar ao índice](README.md)

O FinBank V2 guarda cada movimentação em lançamentos que não mudam (o ledger) e mantém o saldo de cada conta à parte. A **reconciliação** confere se os dois batem. Quando algo não bate, as movimentações afetadas ficam bloqueadas até o operador liberar.

Em uso normal, a reconciliação sempre dá consistente. Uma divergência só aparece se o banco de dados for alterado por fora da aplicação.

## O que a reconciliação confere

- se o saldo de cada conta é igual à soma dos lançamentos dela (**Saldo diferente dos lançamentos**);
- se cada operação tem débitos e créditos iguais (**Operação desequilibrada**);
- se o total da turma soma zero (**Total da turma diferente de zero: a turma está congelada**).

A reconciliação não corrige nada. Ela registra o que achou e bloqueia:

- saldo diferente bloqueia aquela conta;
- operação desequilibrada bloqueia as contas da operação;
- total diferente de zero congela a turma inteira.

## Reconciliar pela tela (facilitador)

**Caminho:** turma → **Integridade** (`Integridade da turma`).

1. Na seção **Reconciliar**, clique em **Reconciliar a turma** e confirme em **Reconciliar**.
2. A tela mostra o resultado:
   - "Turma consistente; nenhum bloqueio criado.";
   - "Divergências encontradas: …. Bloqueios criados: …."; ou
   - "Nenhum bloqueio novo: os bloqueios já estavam ativos."

A mesma tela lista:

- **Bloqueios de integridade:** **Escopo** (conta ou turma), **Motivo**, **Criado em** e **Situação** (**Ativo**, ou liberado pelo operador com a justificativa). O filtro escolhe **Ativos**, liberados ou **Todos**.
- **Execuções:** cada reconciliação, com quem disparou (facilitador ou operador), o propósito (**Verificação** ou **Liberação**) e **Ver divergências**.

Reconciliar de novo é seguro: grava uma nova execução e não duplica bloqueios. Se a resposta se perder, a tela avisa: "Não recebemos a resposta. Reconciliar de novo é seguro: não duplica bloqueios."

## Liberar um bloqueio (operador)

O facilitador não libera bloqueios. Só o operador libera, pela linha de comando, e só depois de uma reconciliação nova sem divergência para aquele escopo:

```sh
scripts/admin.sh reconcile --alias <código-da-turma>          # reconcilia e bloqueia o que estiver divergente
scripts/admin.sh integrity list --alias <código-da-turma>     # lista os bloqueios
scripts/admin.sh integrity release --alias <código-da-turma> --account <conta> --justification "Reconciliação nova sem divergência"
scripts/admin.sh integrity release --alias <código-da-turma> --workspace --justification "Reconciliação nova sem divergência"
```

O identificador da conta (`<conta>`) aparece na saída do `integrity list`. A justificativa fica registrada e aparece na tela do facilitador.

A liberação não corrige nada: ela só vale quando uma reconciliação nova já dá consistente. Corrigir o banco de dados por fora da aplicação não é o caminho, porque os lançamentos não mudam e o saldo não se corrige à mão. Uma turma cuja divergência não desaparece fica bloqueada e preservada como está; para continuar o estudo, [reinicie a turma](11-facilitador.md#reiniciar-turma). A turma nova recebe o mesmo código e clientes novos, e a turma com a divergência fica arquivada, com a evidência intacta, para consulta.

## O que o bloqueio muda

- **Cliente:** vê "Movimentações suspensas para conferência. Procure o facilitador." Um PIX dele, ou para ele, termina recusado com o motivo "movimentações suspensas para conferência", sem revelar a divergência.
- **Facilitador:** vê "Bloqueio de integridade ativo: a conta não movimenta até o operador liberar. Independe do bloqueio da conta." O crédito educacional fica indisponível.
- **PIX Automático:** a competência vencida espera e é paga depois da liberação.
- Saldo, extrato e histórico continuam visíveis.
- O bloqueio de integridade e o bloqueio feito pelo facilitador são independentes: desbloquear um não libera o outro.

**Para testar:** reconciliar uma turma consistente várias vezes, o que cada papel vê com um bloqueio ativo, a liberação sem uma reconciliação consistente antes, e PIX e crédito numa conta bloqueada por integridade.

Próximo: [Modo educacional](13-modo-educacional.md).
