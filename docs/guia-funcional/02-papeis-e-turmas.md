# 2. Papéis e turmas

[Voltar ao índice](README.md)

## Os três papéis

### Operador local

É você, na linha de comando, na pasta `finbank-v2-infra`. O operador:

- instala, sobe, para e recomeça o ambiente;
- cria o primeiro facilitador e a primeira turma com `scripts/admin.sh bootstrap`;
- emite uma credencial temporária para um facilitador que esqueceu a senha.

O operador não tem tela própria.

### Facilitador

Administra turmas pela tela, em `http://127.0.0.1:18080/facilitador`. Depois de entrar, vê a lista "Workspaces", com as turmas às quais está vinculado. Em cada turma, o menu tem:

- **Clientes:** a lista de clientes, a conta de cada um, bloqueio e crédito educacional. Também emite credencial temporária para um cliente que esqueceu a senha.
- **Solicitações:** pedidos de abertura de conta, para aprovar ou rejeitar.
- **Configurações da turma:** aprovação de novas contas, código de inscrição e data do ambiente.
- **Integridade**, **Modo educacional** e **PIX Automático:** veja [Integridade](12-integridade.md), [Modo educacional](13-modo-educacional.md) e [PIX Automático](10-pix-automatico.md#visão-do-facilitador).

O facilitador não faz PIX pelos clientes e não vê as senhas deles.

### Cliente

Usa a própria conta. Entra pelo endereço da turma, `http://127.0.0.1:18080/t/<código-da-turma>`, ou pela tela inicial, digitando o código da turma. Vê e movimenta só a própria conta.

## Turmas

- Cada turma tem um código (alias), como `turma-exemplo`: de 3 a 40 letras minúsculas, números ou hífens.
- Clientes, contas, chaves PIX e configurações pertencem a uma turma.
- **Isolamento:** o que acontece numa turma não aparece em outra. Um cliente só entra na turma em que foi cadastrado. Um facilitador só administra as turmas a que está vinculado. Um pagamento só vai para uma conta da mesma turma.
- O mesmo e-mail pode existir em turmas diferentes, como pessoas diferentes. As turmas preparadas usam sempre os mesmos e-mails (`ana@example.test`, `bruno@example.test`…): a Ana de uma turma e a Ana de outra são clientes diferentes, cada uma com conta, saldo e senha próprios. No login, o código da turma diz em qual se entra.
- **Turma arquivada:** quando o facilitador reinicia uma turma, nasce uma turma nova com o mesmo código, e a anterior fica arquivada. Ela continua na lista do facilitador como "código (arquivada)", só para consulta: nada é apagado, mas ninguém escreve nela e os clientes dela não entram mais. Veja [Reiniciar turma](11-facilitador.md#reiniciar-turma).

## Como uma pessoa vira cliente

Há três caminhos:

1. **Turma preparada pela tela:** o facilitador cria uma turma nova com clientes prontos, cada um com conta, crédito inicial e credencial temporária. É o caminho do [primeiro acesso](05-primeiro-acesso.md).
2. **Solicitação de abertura:** a pessoa usa "Abrir conta" na tela de entrada da turma, e a solicitação é aprovada conforme a política escolhida pelo facilitador. Veja [Abrir conta por solicitação](07-conta-e-extrato.md#abrir-conta-por-solicitação).
3. **Linha de comando:** o operador cria um cliente com `scripts/admin.sh customer create`. Esse cliente entra, mas ainda não tem conta.

Próximo: [Regras gerais](03-regras-gerais.md).
