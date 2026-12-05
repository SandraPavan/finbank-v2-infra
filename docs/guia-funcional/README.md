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

## Parte 2: funcionalidades em detalhe (em preparação)

Conta, PIX por chave e por código, PIX Automático, integridade, modo educacional e contratos públicos da API. Ainda não escrita.

## Glossário

- **Turma (workspace):** um grupo separado de clientes, contas e configurações. Na tela do facilitador, a lista de turmas se chama "Workspaces".
- **Código da turma (alias):** o nome curto da turma, como `turma-exemplo`. O cliente usa esse código para entrar.
- **Facilitador:** quem administra uma turma pela tela.
- **Cliente:** quem usa uma conta da turma.
- **Operador local:** você, quando usa a linha de comando para instalar e preparar o ambiente.
- **Centavos:** os valores são guardados em centavos inteiros. A tela mostra reais, como R$ 10,50.
- **Data do ambiente (data simulada):** a data de cada turma, que o facilitador pode mudar. Vencimentos e prazos usam essa data, e não a do seu computador.
- **Credencial temporária:** senha provisória, mostrada uma única vez, que obriga a escolher uma senha nova no primeiro uso.
