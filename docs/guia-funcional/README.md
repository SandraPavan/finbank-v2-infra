# Guia Funcional do FinBank V2

Este guia explica o que é o FinBank V2, como instalar o ambiente na sua máquina e como usá-lo. Foi escrito para quem estuda qualidade de software e não conhece o código nem o funcionamento de um banco.

O guia descreve o uso. Os detalhes técnicos, como variáveis, limites e parâmetros, ficam no [README deste repositório](../../README.md) e nos READMEs dos repositórios `finbank-v2-api` e `finbank-v2-web`.

## Como ler

Leia na ordem na primeira vez. Depois, use o índice para voltar ao que precisar.

## Parte 1: produto, acesso, instalação e primeiro uso

1. [Visão geral](01-visao-geral.md): o que é o FinBank V2, para quem é e o que é simulado.
2. [Papéis e turmas](02-papeis-e-turmas.md): quem faz o quê e como as turmas se separam.
3. [Regras gerais](03-regras-gerais.md): o que vale em todas as funcionalidades.
4. [Instalação](04-instalacao.md): preparar, subir, conferir, parar e recomeçar o ambiente.
5. [Primeiro acesso](05-primeiro-acesso.md): criar o facilitador, preparar uma turma e entrar como cliente.
6. [Problemas comuns](06-problemas-comuns.md): o que fazer quando algo não funciona.

## Parte 2: funcionalidades, jornadas e contratos públicos

7. [Conta e extrato](07-conta-e-extrato.md): abrir conta por solicitação, saldo, situação e extrato.
8. [PIX por chave](08-pix-por-chave.md): chaves, envio, recusas, histórico e comprovante.
9. [PIX por código](09-pix-por-codigo.md): receber e pagar com Copia e Cola ou QR Code.
10. [PIX Automático](10-pix-automatico.md): autorizações, competências, pagamento pelo worker, notificações e visão do facilitador.
11. [Facilitador](11-facilitador.md): clientes, conta do cliente, crédito, solicitações e configurações da turma.
12. [Integridade](12-integridade.md): reconciliação, bloqueios e liberação.
13. [Modo educacional](13-modo-educacional.md): a configuração educacional da turma.
14. [Contratos públicos](14-contratos-publicos.md): OpenAPI, entrada pela API, erros, idempotência, correlação, seletores e relógio.
15. [Observabilidade](15-observabilidade.md): a stack opcional, os dashboards, os logs e os traces.

Cada funcionalidade segue o mesmo formato: para que serve, quem faz, caminho, passo a passo, regras, recusas e um quadro "Para testar", com o que vale observar.

## Depois do guia

Para praticar, siga o [Caderno de Desafios de QA](../caderno-desafios/README.md): desafios com objetivo, passos, entregáveis, ajuda e critérios de conclusão, feitos com o ambiente instalado por este guia.

## Glossário

- **Turma (workspace):** um grupo separado de clientes, contas e configurações. Na tela do facilitador, a lista de turmas se chama "Workspaces".
- **Código da turma (alias):** o nome curto da turma, como `turma-exemplo`. O cliente usa esse código para entrar.
- **Facilitador:** quem administra uma turma pela tela.
- **Cliente:** quem usa uma conta da turma.
- **Operador local:** você, quando usa a linha de comando para instalar e preparar o ambiente.
- **Centavos:** os valores são guardados em centavos inteiros. A tela mostra reais, como R$ 10,50.
- **Data do ambiente (data simulada):** a data de cada turma, que o facilitador pode mudar. Vencimentos e prazos usam essa data, e não a do seu computador.
- **Chave PIX:** o identificador para receber um PIX: CPF, celular, e-mail ou chave aleatória.
- **BR Code (Copia e Cola e QR Code):** o código de pagamento PIX, em texto ou em imagem.
- **Competência:** cada mês de uma autorização de PIX Automático, como 2027-03.
- **Worker:** o processo em segundo plano que paga as competências vencidas e entrega as notificações.
- **Idempotência:** repetir o mesmo pedido não faz a operação de novo; devolve o resultado já gravado.
- **Código para suporte (`correlationId`):** o identificador de um pedido, usado para achá-lo nos registros técnicos.
- **Credencial temporária:** senha provisória, mostrada uma única vez, que obriga a escolher uma senha nova no primeiro uso.
