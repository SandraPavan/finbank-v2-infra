# 7. Conta e extrato

[Voltar ao índice](README.md)

Este capítulo mostra como uma pessoa abre conta numa turma e o que o cliente vê na própria conta.

## Abrir conta por solicitação

**Para que serve:** uma pessoa pede uma conta numa turma existente, sem depender do operador.

**Quem faz:** a própria pessoa, sem ter entrado antes.

**Caminho:** `http://127.0.0.1:18080/t/<código-da-turma>` e **Abrir conta**.

**Passo a passo:**

1. Preencha **Nome completo**, **CPF**, **Data de nascimento**, **E-mail**, **Telefone com DDD**, **Senha** e **Repita a senha**.
2. Se o facilitador passou um código, preencha **Código de inscrição (se o facilitador informou)**.
3. Clique em **Solicitar abertura**.

O resultado depende da política da turma, escolhida pelo facilitador em "Configurações da turma":

- **Automática:** a tela mostra **Conta aberta** e "Entre com seu e-mail e a senha que você escolheu." A conta nasce com saldo zero.
- **Manual:** a tela mostra **Solicitação recebida**, com o número da solicitação e uma credencial de consulta. **Guarde os dois: eles não serão mostrados de novo.** A credencial vale por 24 horas. Para saber a decisão, use **Acompanhar solicitação** na tela de entrada da turma, com **Número da solicitação** e **Credencial de consulta**.

**Regras:**

- Use apenas dados fictícios. O CPF precisa ter dígitos verificadores válidos e não pode ter os onze dígitos iguais. Invente um CPF fictício: o guia não traz número pronto.
- O telefone tem DDD e 10 ou 11 dígitos. Com 11, começa por 9 (celular).
- É preciso ter 18 anos completos na **data do ambiente** da turma, e não na data do seu computador.
- CPF e e-mail não se repetem na mesma turma, entre solicitações não rejeitadas e clientes.
- Código de inscrição: turma **Compartilhada** sempre exige. Turma **Individual** só exige quando o facilitador gerou um código que está valendo; sem código vigente, aceita o pedido sem código. Um código informado e errado é sempre recusado. O código não diferencia maiúsculas de minúsculas e pode ser digitado com ou sem os hífens.
- A senha segue a regra de sempre: de 12 a 128 caracteres.

**Recusas que a tela mostra:**

- "CPF inválido."
- "É preciso ter 18 anos completos na data do ambiente."
- "Já existe uma solicitação ou cliente com este CPF nesta turma." (ou com este e-mail)
- "Informe o código de inscrição passado pelo facilitador." e "Código de inscrição inválido."

**Para testar:** a fronteira dos 18 anos em relação à data do ambiente, os formatos aceitos de CPF e telefone, a repetição de CPF e e-mail, a diferença entre as políticas automática e manual, e o código de inscrição nas duas modalidades, inclusive em minúsculas e sem hífens.

## Sua conta

**Caminho:** depois de entrar como cliente, a tela **Sua conta** (`/inicio`).

Ela mostra:

- **Saldo disponível:** o saldo calculado pelo servidor;
- **Situação:** **Ativa** ou **Bloqueada**;
- os atalhos: **Fazer PIX**, **Pagar com código**, **Receber com código**, **Histórico PIX**, **Minhas chaves PIX**, **PIX Automático** e **Notificações**;
- o **Extrato**.

Dois avisos podem aparecer:

- **Conta bloqueada pelo facilitador:** "Sua conta está bloqueada: você pode consultar, mas não movimentar. Procure o facilitador."
- **Bloqueio de integridade:** "Movimentações suspensas para conferência. Procure o facilitador." Veja [Integridade](12-integridade.md).

Um cliente criado pela linha de comando entra, mas vê "Você ainda não tem conta nesta turma."

## Extrato

**Para que serve:** ver as movimentações da conta, da mais recente para a mais antiga.

**Colunas:** **Data e hora**, **Movimentação**, **Entrada ou saída** e **Valor**.

**Tipos de movimentação:**

- **Crédito educacional:** dinheiro concedido pelo facilitador ou na preparação da turma;
- **Transferência:** um PIX enviado ou recebido, com a modalidade entre parênteses (PIX por chave, PIX Copia e Cola ou PIX por QR Code). Um pagamento de PIX Automático aparece como transferência sem modalidade;
- **Estorno:** devolução de uma transferência. A tela não oferece estorno, mas o tipo existe no extrato.

**Regras:**

- A lista mostra 20 movimentações por vez. Use **Carregar mais** para ver as anteriores.
- O filtro **De** e **Até** aceita até 366 dias, com o início antes do fim. Use **Filtrar** e **Limpar filtro**.
- **O período usa a data e a hora reais do lançamento**, no horário de Brasília, e não a data do ambiente da turma.
- Um PIX recusado não entra no extrato, porque nada foi movimentado. Ele aparece no [Histórico PIX](08-pix-por-chave.md#histórico-e-comprovante).
- Conta bloqueada continua com o extrato visível.

**Recusas:** "Use datas válidas, com o início antes do fim e até 366 dias." Sem movimentação no período: "Nenhuma movimentação no período."

**Para testar:** a ordem e a paginação com muitas movimentações, os limites do período, a diferença entre a data real e a data do ambiente, e se cada movimentação tem a direção e o valor corretos dos dois lados de um PIX.

Próximo: [PIX por chave](08-pix-por-chave.md).
