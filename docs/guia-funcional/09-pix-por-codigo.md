# 9. PIX por código (Copia e Cola e QR Code)

[Voltar ao índice](README.md)

Em vez de digitar uma chave, quem paga pode usar um código gerado por quem recebe. O código vem em dois formatos com a mesma informação: um texto (**Copia e Cola**) e uma imagem (**QR Code**). No FinBank V2, o código é estático (pode ser usado várias vezes) e só funciona dentro da mesma turma.

## Receber com código

**Para que serve:** gerar um código para alguém da turma pagar.

**Quem faz:** o cliente que vai receber.

**Caminho:** **Sua conta** → **Receber com código** (`/inicio/pix/receber`).

**Passo a passo:**

1. Em **Chave que vai receber**, escolha uma das suas chaves. Sem chave, a tela pede: "Cadastre uma chave PIX para receber com código."
2. Se quiser, preencha **Valor (R$, opcional)**. Sem valor, quem paga informa.
3. Clique em **Gerar código**.

A seção **Código para receber** mostra:

- o **Valor**, quando informado;
- o **Nome exibido no código**;
- a imagem do QR Code;
- o **Código Copia e Cola**, com o botão **Copiar código**.

**Regras:**

- O nome no código vem do cadastro, sem acentos, em maiúsculas e com até 25 caracteres. Sem nome no cadastro, aparece o e-mail mascarado.
- A mesma chave com o mesmo valor gera sempre o mesmo código.
- Gerar código não grava nada nem movimenta saldo.
- Conta bloqueada não gera código: "Sua conta está bloqueada: você não pode gerar códigos."

## Pagar com código

**Para que serve:** pagar a partir de um código recebido.

**Quem faz:** o cliente que paga.

**Caminho:** **Sua conta** → **Pagar com código** (`/inicio/pix/codigo`).

**Passo a passo:**

1. Cole o texto em **Código Copia e Cola** e clique em **Ler código**. Ou, em **Ou escolha uma imagem do QR Code**, escolha um arquivo de imagem.
2. Confira a **Revisão**: o destinatário e o documento vêm do cadastro de quem recebe, nunca do texto do código.
3. Confira ou altere o valor. Mesmo quando o código traz um valor, o valor pago é o que está na revisão.
4. Clique em **Confirmar PIX**.

**Regras:**

- A imagem precisa ser PNG ou JPEG, de até 2 MB. **Ela é lida no seu navegador e não é enviada ao servidor.**
- Espaços e quebras de linha no começo e no fim do texto são ignorados.
- O código só vale se a chave dele existir na turma de quem paga.
- A confirmação tem as mesmas regras, recusas e proteção contra repetição do [PIX por chave](08-pix-por-chave.md#fazer-pix).
- Códigos de outros tipos (dinâmicos, de uso único, de saque, de outra moeda) não são aceitos.

**Recusas que a tela mostra:**

- "Código PIX inválido. Confira se copiou o código inteiro."
- "Este tipo de código PIX não é aceito aqui. Use um código estático."
- "Nenhuma chave PIX desta turma corresponde a este código."
- "Escolha uma imagem PNG ou JPEG.", "A imagem passa de 2 MB." e "Não encontramos um QR Code legível na imagem. Tente outra imagem ou cole o código."

**No saldo e no extrato:** o pagamento aparece como **Transferência (PIX Copia e Cola)** ou **Transferência (PIX por QR Code)**, conforme a origem. O histórico e o comprovante mostram a mesma modalidade.

**Para testar:** um código com um caractere alterado, o código truncado, o mesmo código pago duas vezes (cada confirmação é um pagamento), o valor do código alterado na revisão, um código gerado em outra turma e um código cuja chave foi excluída depois de gerado.

Próximo: [PIX Automático](10-pix-automatico.md).
