# 3. Regras gerais

[Voltar ao índice](README.md)

Estas regras valem em todas as funcionalidades.

## Valores em reais, com centavos

- A tela mostra valores em reais, como R$ 10,50. Por dentro, o sistema guarda centavos inteiros.
- Um valor digitado aceita no máximo duas casas decimais. Um valor com mais casas é recusado, e não arredondado: "Informe um valor maior que zero, com até duas casas decimais."

## Data do ambiente

- Cada turma tem a sua data, chamada "Data do ambiente". Vencimentos, prazos e a idade de quem abre conta usam essa data, e não a do seu computador.
- Só o facilitador muda a data, em "Configurações da turma". Ela avança no máximo 366 dias por vez.
- Mudar a data de uma turma não afeta as outras.

## Uma operação acontece uma vez

- Antes de um PIX, a tela mostra uma revisão: "Confira antes de confirmar. Nada foi movimentado ainda."
- Se a resposta se perder, por exemplo por uma queda de conexão, a tela avisa e orienta a tentar de novo, "sem risco de pagar duas vezes". Repetir a mesma operação mostra o resultado já gravado e não movimenta de novo.
- O mesmo vale para o crédito educacional e para outros pedidos: repetir não duplica.

## Mensagens claras

- Uma recusa explica o motivo na tela, como saldo insuficiente ou conta bloqueada.
- Um erro inesperado mostra "Algo deu errado." e um código para suporte. O código ajuda a encontrar o caso nos registros técnicos e não revela dados.

## Quem decide é o servidor

- Saldo, permissões e regras são decididos pela API, nunca pelo navegador. A tela só mostra.
- Esconder ou mostrar um botão não muda o que cada pessoa pode fazer: a API confere de novo a cada pedido.
- Se algo mudou enquanto a tela estava aberta, a API recusa ou mostra o estado atual. Nesse caso, vale o que a API diz.

## Sessões e senhas

- Senhas têm de 12 a 128 caracteres.
- Quem entra com uma credencial temporária precisa escolher uma senha nova antes de continuar.
- "Trocar senha" encerra as outras sessões da mesma pessoa. "Sair de todas as sessões" encerra todas.
- Uma conta bloqueada pode consultar, mas não movimentar.

## Instalação de uma pessoa só

- O ambiente deste guia roda na sua máquina e atende só a você: as portas ficam ligadas a `127.0.0.1` e não aparecem na rede.
- Não publique essas portas em rede nem use esta instalação para várias pessoas. Uma instalação compartilhada exige outra configuração, descrita no README deste repositório.

Próximo: [Instalação](04-instalacao.md).
