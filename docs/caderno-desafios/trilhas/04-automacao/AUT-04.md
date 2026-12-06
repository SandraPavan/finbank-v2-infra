# AUT-04: Primeiros testes

[Voltar à trilha](README.md)

- **Trilha:** Automação
- **Nível:** avançado
- **Módulo:** C, arquitetura
- **Objetivos CTAL-TAE:** TAE-3.1.1 a TAE-3.1.5 (mapeamento a conferir no syllabus)

## Objetivo

Implementar os primeiros testes automatizados seguindo a arquitetura do AUT-03, executá-los de forma repetível contra o ambiente local e documentar o projeto para que outra pessoa consiga rodar.

## Pré-requisitos

- AUT-03 concluído.
- Ambiente do FinBank V2 no ar, com um facilitador ([Primeiro acesso](../../../guia-funcional/05-primeiro-acesso.md)).

## Passos

1. Escolha os testes da primeira versão a partir do escopo do AUT-01 e dos seus planos das trilhas 2 e 3. No mínimo:
   - **três testes de API e um de tela**, ou
   - **cinco testes de API**, se a sua decisão no AUT-01 deixou a tela para depois.
2. Pelo menos um teste confere **efeito financeiro** (por exemplo, saldo e extrato dos dois lados de um PIX) e pelo menos um confere uma **recusa** sem movimentação.
3. Implemente a preparação: cada execução cria os seus dados pela API, numa turma nova.
4. Implemente os testes nas camadas do AUT-03. Se precisar mudar a arquitetura, registre a mudança num registro de decisão.
5. Execute a suíte **três vezes seguidas**. Todas precisam passar sem intervenção manual entre elas.
6. Gere o relatório da execução.
7. Escreva o `README.md` do projeto: o que ele testa, o que precisa estar instalado, como configurar (sem segredos), como rodar e como ler o relatório.
8. Peça para alguém seguir o seu README, ou siga você mesmo numa pasta nova clonada do seu repositório.

## Entregáveis

- O código da automação no seu repositório.
- `README.md` do projeto.
- `relatorio-execucao.md`: as três execuções, com o resultado de cada uma, e o relatório gerado pela ferramenta.
- `decisoes/RD-xx.md`: para as mudanças de arquitetura, se houver.
- `autoavaliacao.md`: com o [modelo de autoavaliação](../../modelos/autoavaliacao.md).

## Ajuda 1

A entrada pela API, com sessão e CSRF, está em [Contratos públicos](../../../guia-funcional/14-contratos-publicos.md). Uma turma nova se prepara com a mesma rota que a tela usa: procure "workspace-preparations" na especificação OpenAPI. Os clientes de uma turma preparada entram com credencial temporária e precisam trocar a senha antes de qualquer outra coisa.

## Ajuda 2

Sintomas comuns e onde procurar:

| Sintoma | Provável causa |
|---|---|
| Passa sozinho e falha na suíte | Teste depende de dados ou da ordem de outro |
| Passa na primeira e falha na segunda execução | Dados fixos (o mesmo código de turma, a mesma chave de idempotência) |
| Falha às vezes, sem mudar nada | Espera por tempo fixo em vez de condição |
| 403 em todo `POST` | Token CSRF antigo, de antes da entrada |
| 403 logo depois de entrar | Troca de senha obrigatória ainda pendente |

## Critérios de conclusão

- Pelo menos o mínimo de testes do passo 1, com um de efeito financeiro e um de recusa.
- Cada execução cria os próprios dados; nenhum teste depende de outro.
- Três execuções seguidas passaram, com evidência.
- Nenhuma senha, token ou `.env` no repositório.
- Nada copiado dos repositórios do FinBank V2.
- O README permite que outra pessoa rode o projeto.
- A autoavaliação está preenchida.

## Autoavaliação

- O que foi mais difícil: a ferramenta, os dados ou a aplicação?
- Que teste você escreveria a seguir, e por quê?
- O que a arquitetura do AUT-03 acertou, e o que você mudaria agora?
