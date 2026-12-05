# 8. PIX por chave

[Voltar ao índice](README.md)

O PIX do FinBank V2 é todo simulado: ele só move dinheiro entre contas da mesma turma. Para receber por chave, o cliente cadastra uma chave PIX. Para pagar, informa a chave de quem recebe.

## Chaves PIX

**Para que serve:** ter um identificador para receber PIX.

**Quem faz:** o cliente, na própria conta.

**Caminho:** **Sua conta** → **Minhas chaves PIX** (`/inicio/chaves`).

**Passo a passo:**

1. Em **Tipo de chave**, escolha **CPF**, **Celular**, **E-mail** ou **Chave aleatória**.
2. Clique em **Cadastrar chave** e depois em **Confirmar**.

O cliente não digita o valor da chave: ele vem do cadastro.

- **CPF** e **Celular:** vêm da solicitação de abertura aprovada. Telefone fixo não pode ser chave.
- **E-mail:** o e-mail de entrada do cliente.
- **Chave aleatória:** gerada pelo banco, com 36 caracteres.

Clientes da turma preparada pela tela, e os criados pela linha de comando, não têm CPF nem celular no cadastro. Eles podem cadastrar só **E-mail** e **Chave aleatória**. A tela explica isso quando o dado falta.

Para excluir, use **Excluir** ao lado da chave e confirme.

**Regras:**

- CPF, celular e e-mail podem ser cadastrados uma vez cada: depois, a opção aparece desabilitada, com "(E-mail já cadastrado)", por exemplo. A chave aleatória pode ser cadastrada mais de uma vez.
- No máximo 5 chaves ativas por cliente, somando os tipos. A tela mostra a contagem, como "2 de 5 chaves". Excluir uma libera a posição.
- Uma chave ativa pertence a uma só conta na turma. Em outra turma, a mesma chave pode existir.
- Não há edição de chave. Para trocar, exclua e cadastre de novo.
- Conta bloqueada pode consultar e excluir chaves, mas não cadastrar.
- Nada é confirmado por SMS ou e-mail: o cadastro vale na hora.

**Recusas que a tela mostra:**

- "Você já tem 5 chaves. Exclua uma para cadastrar outra."
- "Esta chave já está cadastrada e ativa nesta turma."
- "Seu cadastro não tem CPF válido para chave PIX. …" (ou celular)
- "Sua conta está bloqueada: você pode consultar e excluir chaves, mas não cadastrar novas."

**Para testar:** o limite de 5 chaves, a mesma chave em duas contas da turma, a exclusão seguida de novo cadastro, e o que acontece com um PIX revisado para uma chave que foi excluída antes da confirmação.

## Fazer PIX

**Para que serve:** enviar dinheiro para outra conta da mesma turma.

**Quem faz:** o cliente que paga.

**Caminho:** **Sua conta** → **Fazer PIX** (`/inicio/pix`).

**Passo a passo:**

1. Escolha o **Tipo de chave** de quem recebe.
2. Preencha **Chave PIX do destinatário** e **Valor (R$)**.
3. Clique em **Revisar**. A tela mostra a **Revisão**, com o **Destinatário** e o **Documento**, e avisa: "Confira antes de confirmar. Nada foi movimentado ainda."
4. Clique em **Confirmar PIX**, ou em **Alterar** para corrigir.
5. O **Resultado** mostra "PIX de R$ … concluído." ou o motivo da recusa. Use **Ver comprovante** para abrir o comprovante.

**Regras:**

- A chave aceita formatos com ou sem máscara: CPF com ou sem pontos e traço, celular com ou sem `+55`, e-mail em qualquer caixa.
- O valor é maior que zero, com até duas casas decimais.
- O destinatário aparece mascarado: nome e CPF parcial, ou o e-mail parcial quando não há CPF no cadastro.
- Não é possível fazer PIX para uma chave própria.
- **Recusa não é erro.** Um PIX confirmado e recusado fica registrado no histórico, com o motivo, e não movimenta nada.
- **Repetir não paga duas vezes.** Se a resposta se perder, a tela avisa: "Não recebemos a resposta. O PIX pode ter sido feito: tente de novo para ver o resultado, sem risco de pagar duas vezes." Tentar de novo mostra o resultado gravado: "Este PIX já tinha sido registrado; mostramos o resultado gravado."

**Motivos de recusa** ("PIX não realizado: …"):

- saldo insuficiente;
- sua conta está bloqueada;
- o destinatário não pode receber agora (conta bloqueada ou cliente desativado);
- a chave é sua;
- o destinatário mudou desde a revisão; revise de novo (entre a revisão e a confirmação, a chave foi excluída, ou excluída e cadastrada de novo);
- movimentações suspensas para conferência (bloqueio de integridade).

Na revisão, uma chave inexistente, excluída ou de outra turma recebe a mesma resposta: "Chave não encontrada ou indisponível." Assim, a revisão não revela o estado de contas alheias.

**No saldo e no extrato:** o PIX concluído aparece como **Transferência (PIX por chave)**, como saída para quem paga e entrada para quem recebe.

**Para testar:** valores na fronteira (zero, centavos, saldo exato), a recusa por saldo insuficiente sem lançamento, a confirmação repetida, a chave alterada entre revisão e confirmação, e PIX entre contas de turmas diferentes.

## Histórico e comprovante

**Caminho:** **Sua conta** → **Histórico PIX** (`/inicio/pix/historico`).

- Mostra os PIX **enviados**, concluídos e recusados, do mais recente para o mais antigo. Os recebidos aparecem só no extrato.
- Colunas: **Data e hora**, **Destinatário**, **Situação** (Concluído ou Recusado) e **Valor**, com a modalidade e o tipo de chave.
- Filtros: **Status** (**Todos**, **Concluídos** ou **Recusados**) e período **De** e **Até**, pela data real, até 366 dias.
- **Detalhes** abre o **Comprovante de PIX**, com identificador, data e hora, valor, modalidade, tipo de chave, destinatário e situação. **Imprimir comprovante** gera a versão para impressão.
- Num PIX recusado, a mesma tela mostra "Tentativa não realizada: … Não há comprovante."

**Para testar:** os filtros combinados, a paginação e se o comprovante de outro cliente fica inacessível pelo endereço.

Próximo: [PIX por código](09-pix-por-codigo.md).
