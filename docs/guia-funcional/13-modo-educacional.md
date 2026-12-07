# 13. Modo educacional

[Voltar ao índice](README.md)

O FinBank V2 é usado para estudar testes. Por isso, cada turma tem uma configuração educacional, que o facilitador pode mudar. **O padrão é sem defeitos:** com a configuração padrão, o sistema funciona como descrito neste guia.

Este capítulo descreve só a tela e as regras gerais. O que cada configuração faz faz parte do material de estudo, e não deste guia.

## A tela

**Quem usa:** só o facilitador da turma. Clientes não têm acesso.

**Caminho:** turma → **Modo educacional**.

A seção **Valendo agora** mostra:

- **Modo:** **Estudante** ou **Controlado**;
- **Ambiente:** **Isolado (instância de uma pessoa)** ou **Compartilhado**;
- **Revisão:** o número da configuração gravada. "0 (padrão)" quando nada foi gravado;
- **Escolha:** a opção que está valendo.

Na seção **Mudar**, em **O que vale na turma**, há quatro opções:

- **Padrão, sem defeitos:** volta ao comportamento descrito neste guia.
- **Laboratório por código:** ativa a configuração ligada a um código que vem do material de estudo ou do facilitador. Preencha o campo **Código do laboratório**, que aparece com a opção; o código tem de 8 a 32 letras, números ou hífen.
- **Todos os permitidos neste ambiente:** pede confirmação ("Ativar todos os defeitos permitidos?") e vale para todos os participantes da turma até a volta ao padrão.
- **Seleção controlada:** escolha item a item, entre os disponíveis no ambiente, identificados por códigos que não descrevem o comportamento. Sem itens disponíveis, a tela mostra "Nenhum defeito disponível neste ambiente."

Clique em **Gravar**. A tela mostra "Revisão … gravada."

## Regras

- **Padrão sem defeitos:** uma turma nova começa no padrão e só sai dele por escolha explícita do facilitador.
- **Vale na próxima operação:** a mudança, inclusive a volta ao padrão, vale a partir da próxima operação dos participantes.
- **Só a própria turma:** a configuração de uma turma não afeta outra.
- **Depende do ambiente:** a instalação local deste guia é **Isolado (instância de uma pessoa)**. Uma instalação **Compartilhada** permite menos opções.
- **O código não é senha:** ele só escolhe uma configuração. Não dá acesso a nada nem substitui a entrada do facilitador.
- **Revisões:** cada gravação cria uma revisão nova, e as anteriores ficam registradas. Se outra sessão gravou antes, a tela recarrega os valores atuais: "A configuração mudou enquanto você editava. Os valores atuais foram carregados; escolha de novo."
- **Versão desatualizada:** se a configuração foi gravada com outra versão do sistema, nada vale até uma nova escolha. A tela avisa: "A configuração foi gravada com outra versão do catálogo: nenhum defeito vale até uma nova escolha."
- **Nada aparece fora desta tela:** mensagens de erro, registros técnicos e a tela dos clientes não mostram qual configuração está valendo.

**Recusas que a tela mostra:** "Código não aceito.", "Use de 8 a 32 letras, números ou hífen." e "Configuração recusada pelas regras do ambiente."

**Para testar:** a volta ao padrão e a operação seguinte, duas sessões de facilitador gravando ao mesmo tempo, um cliente tentando abrir esta tela pelo endereço, e se uma turma é afetada pela configuração de outra.

Próximo: [Contratos públicos](14-contratos-publicos.md).
