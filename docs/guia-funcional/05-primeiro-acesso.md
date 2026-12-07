# 5. Primeiro acesso

[Voltar ao índice](README.md)

O ambiente sobe sem nenhum usuário. Neste capítulo, você cria o primeiro facilitador, prepara uma turma com clientes e entra como cliente. Antes, o ambiente precisa estar no ar ([Instalação](04-instalacao.md)).

Os nomes e e-mails abaixo são exemplos fictícios. Use sempre dados fictícios, com e-mails terminados em `@example.test`.

## 1. Criar o facilitador e a primeira turma (operador)

Na pasta `finbank-v2-infra`:

```sh
scripts/admin.sh bootstrap --alias minha-turma --email facilitador@example.test
```

- O comando pede a senha do facilitador duas vezes, sem mostrar o que você digita. Use de 12 a 128 caracteres.
- Ele cria a turma `minha-turma`, o facilitador e o vínculo entre os dois.
- Repetir o comando é seguro: ele não muda uma senha que já existe.
- Rode `scripts/admin.sh` sem argumentos para ver todos os comandos. A saída começa com "Comando inválido." e traz a lista.

## 2. Entrar como facilitador

1. Abra `http://127.0.0.1:18080`.
2. Clique em **Sou facilitador**.
3. Na tela "Entrar como facilitador", preencha **E-mail** com `facilitador@example.test` e **Senha ou credencial temporária** com a senha do passo 1.
4. Clique em **Entrar**.

Você chega à tela **Workspaces**, com a turma `minha-turma`. Ela ainda não tem clientes.

## 3. Preparar uma turma nova com clientes

A forma mais rápida de ter clientes com conta e saldo é preparar uma turma nova pela tela.

1. Em **Workspaces**, clique em **Preparar nova turma**.
2. Preencha:
   - **Código da turma:** por exemplo, `turma-exemplo`. Precisa ser diferente das turmas que já existem.
   - **Modalidade:** escolha **Individual: código de inscrição opcional**.
   - **Número de clientes:** de 1 a 10.
   - **Crédito inicial por cliente (R$):** o valor que cada cliente recebe, como `100,00`. Use `0,00` para nenhum crédito.
3. Clique em **Preparar turma** e depois em **Confirmar**.

A tela **Turma preparada** mostra uma tabela com cada cliente: nome, e-mail (como `ana@example.test`), credencial temporária e saldo inicial.

Toda turma preparada usa os mesmos e-mails, e cada turma tem os seus próprios clientes ([Papéis e turmas](02-papeis-e-turmas.md#turmas)). O saldo inicial é um crédito educacional e conta no limite acumulado da conta ([Facilitador](11-facilitador.md)).

**Copie as credenciais agora.** Elas não serão mostradas de novo. O botão **Copiar tudo** copia o código da turma e, para cada cliente, o e-mail e a credencial. Cada credencial serve uma vez, vale por tempo limitado (a tela mostra até quando) e obriga o cliente a escolher uma senha nova.

Clique em **Ir para a turma** para ver a lista de clientes da turma nova. Você já é o facilitador dela.

Para recomeçar esta mesma turma depois, com clientes novos e o mesmo código, não é preciso preparar outra: use [Reiniciar turma](11-facilitador.md#reiniciar-turma).

## 4. Entrar como cliente

1. No topo da tela, clique em **Sair**.
2. Na tela "Entrar no FinBank V2", digite o **Código da turma** (`turma-exemplo`) e clique em **Continuar**. Você também pode abrir direto `http://127.0.0.1:18080/t/turma-exemplo`.
3. Na tela "Entrar", preencha **E-mail** com o e-mail de um cliente da tabela, como `ana@example.test`, e **Senha ou credencial temporária** com a credencial dele.
4. Clique em **Entrar**.

## 5. Trocar a senha temporária

Depois de entrar com uma credencial temporária, a tela **Defina uma nova senha** aparece antes de qualquer outra.

1. Preencha **Nova senha** e **Repita a nova senha**. Use de 12 a 128 caracteres e uma senha diferente da credencial temporária.
2. Clique em **Salvar**.

A credencial temporária deixa de valer. Da próxima vez, o cliente entra com a senha nova.

## 6. Ver a conta

Você chega à tela **Sua conta**, com:

- **Saldo disponível:** o crédito inicial da preparação, como R$ 100,00;
- **Situação:** Ativa;
- **Extrato:** o crédito educacional inicial;
- os atalhos para PIX, chaves, PIX Automático e notificações, explicados a partir de [Conta e extrato](07-conta-e-extrato.md).

Pronto: o ambiente está em uso. Para voltar como facilitador, clique em **Sair** e entre de novo pelo **Sou facilitador**.

## Alternativa: criar um cliente pela linha de comando

O operador também pode criar um cliente numa turma existente:

```sh
scripts/admin.sh customer create --alias minha-turma --email cliente@example.test
```

O comando pede a senha do cliente duas vezes. Esse cliente entra pela turma `minha-turma`, mas ainda não tem conta: a tela mostra "Você ainda não tem conta nesta turma." Para ter cliente com conta e saldo, prefira a turma preparada pela tela.

## Senha esquecida

- **Facilitador:** o operador emite uma credencial temporária com `scripts/admin.sh facilitator reset --email facilitador@example.test`.
- **Cliente:** o facilitador abre a turma, vai em **Clientes** e usa **Emitir credencial temporária** ao lado do cliente.

Em ambos os casos, a credencial aparece uma única vez, e a senha e as sessões anteriores deixam de valer na hora.

Próximo: [Problemas comuns](06-problemas-comuns.md).
