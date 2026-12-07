# 10. PIX Automático

[Voltar ao índice](README.md)

No PIX Automático, quem recebe pede uma autorização mensal e quem paga aprova, com o limite que escolher. Os pagamentos são feitos pelo próprio banco no vencimento de cada mês, sem ação do pagador.

Três ideias ajudam a entender:

- **Autorização:** o acordo entre as duas partes, com valor, limite, dia de vencimento e datas.
- **Competência:** cada mês da autorização, como 2027-03, com o próprio vencimento e valor.
- **Worker:** o processo que roda em segundo plano e paga as competências vencidas. No ambiente local, ele trabalha em ciclos de 30 segundos.

Os vencimentos seguem a **data do ambiente** da turma. Para ver um pagamento acontecer, o facilitador avança a data até o vencimento.

## Pedir uma autorização (quem recebe)

**Caminho:** **Sua conta** → **PIX Automático** → **Pedir autorização a um pagador**.

**Passo a passo:**

1. Escolha o **Tipo de chave do pagador** e preencha a **Chave PIX do pagador**. O pagador precisa ter essa chave cadastrada na turma.
2. Preencha:
   - **Descrição da cobrança:** até 140 caracteres; aparece para o pagador;
   - **Valor padrão de cada mês (R$)**;
   - **Limite sugerido ao pagador (R$):** igual ou maior que o valor padrão;
   - **Dia de vencimento:** de 1 a 31. Em mês sem esse dia, vence no último dia do mês;
   - **Data inicial:** pela data do ambiente, não anterior à data atual da turma. Sem decisão do pagador até ela, a solicitação expira;
   - **Data final (opcional):** sem data final, vale até ser cancelada.
3. Clique em **Enviar solicitação**. A tela mostra "Solicitação enviada. Aguarde a decisão do pagador."

**Regras:**

- Nada é cobrado até a aprovação e o primeiro vencimento.
- Pode haver várias autorizações entre as mesmas duas pessoas.
- Enviar de novo depois de uma resposta perdida não duplica: "Esta solicitação já tinha sido registrada; nada foi feito de novo."
- Conta bloqueada não pede autorizações.

**Recusas:** "Chave não encontrada ou indisponível.", "Não é possível pedir autorização para uma chave sua.", "O limite sugerido não pode ser menor que o valor padrão.", "A data final não pode ser anterior à inicial." e "Termos recusados. Confira as datas, os valores e o dia de vencimento."

## Decidir (quem paga)

**Caminho:** **PIX Automático** → a autorização com situação **Aguardando decisão do pagador** → **Detalhes**.

- **Aprovar:** em **Sua decisão**, preencha **Limite que você autoriza (R$)**, entre o valor padrão e o limite sugerido, e confirme. **Depois de aprovado, o limite não pode ser aumentado.**
- **Rejeitar:** confirme. A solicitação é encerrada e nada é cobrado.

Conta bloqueada não aprova, mas pode rejeitar e cancelar.

## Acompanhar e cancelar (as duas partes)

O **Detalhes** de uma autorização mostra a descrição, o seu papel, a outra parte (mascarada), a situação, a periodicidade ("Mensal, todo dia …"), o valor padrão, o início, o fim e a data do pedido.

**Situações da autorização:** **Aguardando decisão do pagador**, **Ativa**, **Rejeitada**, **Cancelada** e **Expirada**.

- **Cancelar autorização:** enquanto a solicitação aguarda a decisão do pagador, só quem recebe pode cancelá-la; o pagador, nesse momento, rejeita. Depois de ativa, qualquer uma das partes pode cancelar. As competências ainda não pagas são canceladas; os pagamentos já feitos não são estornados.
- **Expiração:** quando o facilitador avança a data do ambiente, expiram as solicitações cuja data inicial passou sem decisão e as autorizações cuja data final passou. Voltar a data não reativa nada.

A lista do PIX Automático filtra por **Papel** (**Você recebe** ou **Você paga**) e por **Situação**.

## Competências e pagamento

Depois da aprovação, a seção **Competências** do detalhe mostra cada mês, com **Competência**, **Vencimento**, **Situação** e **Valor**.

- O sistema gera as competências que já venceram e mais a próxima. A primeira é a do primeiro vencimento a partir da data inicial.
- **Situações da competência:** **Agendada**, **Vencida, aguardando pagamento**, **Paga** (com o número da operação), **Não paga** e **Cancelada**.
- **Ajustar valor (quem recebe):** antes do pagamento, quem recebe pode mudar o valor de uma competência em **Novo valor (R$)**, até o limite aprovado pelo pagador, e clicar em **Salvar valor**.

**Como o pagamento acontece:**

1. Na data do vencimento (data do ambiente), a competência passa a **Vencida, aguardando pagamento**.
2. No ciclo seguinte do worker, o banco tenta pagar: debita o pagador e credita quem recebe.
3. A competência termina **Paga** ou **Não paga**, com o motivo: saldo insuficiente do pagador, conta do pagador bloqueada, conta do recebedor bloqueada, pagador indisponível ou recebedor indisponível. Uma competência não paga não é tentada de novo.

Casos especiais:

- **Bloqueio de integridade:** a competência fica vencida e é paga depois que o operador libera o bloqueio. Veja [Integridade](12-integridade.md).
- **Falha técnica** (banco fora, por exemplo): não vira pagamento nem recusa. O worker tenta de novo e, se não conseguir, a competência fica suspensa até o facilitador pedir uma nova série.
- **Voltar a data** antes do vencimento devolve a competência a **Agendada**, sem pagar.

**No extrato:** o pagamento aparece nas duas contas como **Transferência**, sem modalidade. Ele não aparece no Histórico PIX, que lista só os PIX enviados pela tela.

## Notificações

**Caminho:** **Sua conta** → **Notificações** (`/inicio/notificacoes`). O cabeçalho mostra a quantidade de não lidas.

| Fato | Quem recebe | Texto |
|---|---|---|
| Pedido de autorização | Pagador | "Você recebeu um pedido de autorização de PIX Automático." |
| Aprovação | Quem recebe | "Sua solicitação de PIX Automático foi aprovada pelo pagador." |
| Rejeição | Quem recebe | "Sua solicitação de PIX Automático foi rejeitada pelo pagador." |
| Cancelamento | A outra parte | "Uma autorização de PIX Automático foi cancelada pela outra parte." |
| Expiração | Quem recebe | "Uma autorização de PIX Automático expirou." |
| Aviso de vencimento | Pagador | "Pagamento de R$ … da competência … vence em …" |
| Pagamento concluído | As duas partes | "Pagamento de R$ … da competência … concluído." |
| Pagamento não realizado | As duas partes | "Pagamento de R$ … da competência … não realizado: …" |

**Regras:**

- As notificações são entregues pelo worker, num ciclo depois do fato: podem levar até cerca de 30 segundos para chegar.
- A contagem de não lidas no cabeçalho se atualiza a cada 30 segundos. **A lista é carregada ao abrir a página:** para ver uma notificação nova, abra a página de novo.
- O aviso de vencimento chega uma vez por competência, quando a data do ambiente chega à véspera do vencimento ou depois dela.
- Use **Só não lidas** para filtrar e **Marcar todas como lidas** para limpar a contagem.
- Notificação não é fonte de verdade: o que vale é a situação da competência e o extrato.

## Visão do facilitador

**Caminho:** na turma, **PIX Automático** (`PIX Automático da turma`).

O facilitador acompanha, mas não aprova nem paga pelos clientes.

- **Processamento:** a situação (**Ativo** ou "Pausado: nenhuma execução nova começa até a retomada."), a **Última mudança**, o **Último ciclo** e as **Execuções em curso**. **Atualizar** recarrega.
- **Pausar** e **Retomar**, com confirmação. Na pausa, a execução em curso termina e nenhuma nova começa. Na retomada, as competências vencidas voltam a ser pagas no próximo ciclo.
- **Pedir varredura:** gera as competências e pede um ciclo imediato ao worker. A tela mostra "Varredura feita: … competência(s) gerada(s), … vencida(s) e … agendada(s)."
- **Competências da turma:** com filtro por **Situação**, mostrando **Competência**, **Cobrança** (de qual e-mail para qual), **Vencimento**, **Valor**, **Situação** e **Tentativas técnicas**.
- **Nova série:** aparece numa competência suspensa por falha técnica (por exemplo, "Suspensa: tentativas esgotadas."). Pede uma nova tentativa pelas mesmas regras, que pode terminar paga ou não paga.

**Para testar:** os limites dos termos (dia 31 em fevereiro, data inicial no passado, limite abaixo do valor padrão), a aprovação com limite fora da faixa, o ajuste acima do limite, saldo insuficiente no vencimento, cancelamento por cada parte, antes da decisão e depois de um pagamento, avanço e retrocesso da data, pausa durante o vencimento e as notificações de cada parte.

Próximo: [Facilitador](11-facilitador.md).
