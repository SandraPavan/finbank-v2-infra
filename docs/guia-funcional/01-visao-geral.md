# 1. Visão geral

[Voltar ao índice](README.md)

## O que é

O FinBank V2 é um banco simulado, feito para estudar e testar software. Ele tem uma tela web, uma API e um processo que roda em segundo plano (o worker). Tudo roda na sua máquina, com Docker.

## Para quem é

Para quem estuda qualidade de software e quer um sistema completo para explorar: telas, regras de negócio, API, banco de dados e processamento em segundo plano.

## O que dá para fazer

Como **cliente**:

- ver o saldo e o extrato da conta;
- cadastrar chaves PIX;
- fazer PIX por chave;
- pagar e receber com código PIX (Copia e Cola ou imagem de QR Code);
- consultar o histórico de PIX e os comprovantes;
- pedir, aprovar e acompanhar autorizações de PIX Automático;
- ler as notificações.

Como **facilitador**:

- preparar turmas novas com clientes prontos;
- acompanhar clientes e solicitações de abertura de conta;
- bloquear e desbloquear contas;
- conceder crédito educacional;
- mudar a data do ambiente da turma;
- conferir a integridade dos saldos;
- acompanhar o PIX Automático da turma.

A parte 1 do guia mostra o primeiro uso. As funcionalidades em detalhe estão na parte 2, a partir de [Conta e extrato](07-conta-e-extrato.md).

## O que é simulado

- **Tudo.** O sistema PIX, o diretório de chaves, os pagamentos e os participantes existem só dentro do FinBank V2.
- **Nenhum banco real.** O FinBank V2 não se conecta a nenhum banco, ao Banco Central nem a qualquer serviço de pagamento.
- **Nenhum dinheiro real.** O dinheiro só entra pelo crédito educacional, concedido pelo facilitador ou na preparação da turma. Um pagamento só vai para outra conta da mesma turma.
- **Nenhuma consulta externa.** CPF, celular e e-mail não são consultados em lugar nenhum. Use apenas dados fictícios: a própria tela lembra disso no rodapé.

## O que não existe

- Hospedagem pronta para várias pessoas. O ambiente deste guia é local e de uma pessoa só.
- Cartões, empréstimos, investimentos ou outros produtos bancários.

Próximo: [Papéis e turmas](02-papeis-e-turmas.md).
