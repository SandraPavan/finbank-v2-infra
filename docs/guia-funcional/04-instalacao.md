# 4. Instalação

[Voltar ao índice](README.md)

Este capítulo leva você do zero ao ambiente funcionando, e mostra como parar e recomeçar. Os detalhes técnicos de cada passo estão no [README deste repositório](../../README.md).

## O que você precisa

- **Docker Engine com Compose v2.** Confira com `docker compose version`.
- **Git**, para baixar os repositórios.
- **Internet só no primeiro build**, para baixar imagens e pacotes. Depois, o ambiente funciona sem rede externa.
- **macOS ou Linux.** No Windows, use o WSL 2 com o Docker Desktop, como indica o README deste repositório.

## 1. Baixar os três repositórios lado a lado

Os repositórios `finbank-v2-api`, `finbank-v2-web` e `finbank-v2-infra` precisam ficar na mesma pasta, um ao lado do outro:

```
<pasta>/
├── finbank-v2-api/
├── finbank-v2-web/
└── finbank-v2-infra/
```

Crie a pasta e clone os três repositórios nela, trocando `<remoto>` pelo endereço de onde você os obteve:

```sh
mkdir finbank && cd finbank
git clone <remoto>/finbank-v2-api.git
git clone <remoto>/finbank-v2-web.git
git clone <remoto>/finbank-v2-infra.git
cd finbank-v2-infra
```

Todos os comandos deste guia rodam dentro de `finbank-v2-infra`.

## 2. Criar o arquivo de configuração

```sh
cp .env.example .env
```

Abra o `.env` num editor e troque as duas senhas:

- `POSTGRES_PASSWORD`: a senha do dono do banco;
- `RUNTIME_DB_PASSWORD`: a senha que a API usa no banco, com 16 a 128 caracteres.

Use só letras, números, `-`, `_` e `.` nas senhas. Os demais valores podem ficar como estão. O `.env` fica só na sua máquina: o Git o ignora.

Se a sua máquina já usa as portas 15432, 13000 ou 18080, troque `POSTGRES_HOST_PORT`, `API_HOST_PORT` ou `WEB_HOST_PORT` no mesmo arquivo. Nesse caso, use as suas portas no lugar das portas deste guia.

## 3. Subir o ambiente

```sh
docker compose up -d --build --wait
```

A primeira vez demora alguns minutos, porque as imagens são construídas. O comando só termina quando tudo está pronto ou quando algo falha.

## 4. Conferir

```sh
docker compose ps -a
```

O resultado esperado:

- `api`, `worker`, `web` e `postgres` com `healthy`;
- `migrate` com `Exited (0)`: ele prepara o banco e termina.

Confira também a API:

```sh
curl http://127.0.0.1:13000/health/ready
```

A resposta esperada é `{"status":"ok","checks":{"database":"up"}}`.

Por fim, abra `http://127.0.0.1:18080` no navegador. A tela "Entrar no FinBank V2" deve aparecer.

O ambiente sobe sem nenhum usuário. Para criar o primeiro acesso, siga o [Primeiro acesso](05-primeiro-acesso.md).

## 5. Parar sem perder dados

```sh
scripts/down.sh
```

Para e remove os containers, mas preserva os dados: turmas, clientes, saldos e senhas continuam lá. Para voltar, rode de novo o `docker compose up -d --build --wait`.

## 6. Recomeçar do zero

Use quando quiser apagar tudo e começar de novo. **Esta operação apaga todos os dados do ambiente e não pode ser desfeita.**

Primeiro, veja o que seria apagado. Este comando não remove nada e termina com "Nada foi removido.":

```sh
scripts/reset-data.sh
```

Depois, se tiver certeza, apague:

```sh
scripts/reset-data.sh --confirm-destroy-finbank-v2-data
```

Para usar de novo, volte ao passo 3 e refaça o [Primeiro acesso](05-primeiro-acesso.md).

## 7. Liberar espaço no Docker

Depois de muitas execuções, o Docker acumula imagens e cache. Para ver o que pode ser limpo:

```sh
scripts/cleanup-advice.sh
```

O script só recomenda: ele lista o que o FinBank V2 deixou, mostra os comandos de limpeza e não remove nada. Revise antes de copiar qualquer comando.

## Opcional: observabilidade

Há uma stack opcional com Grafana, para ver métricas, logs e traces do ambiente. Ela não é necessária para usar o FinBank V2. Como ligar e o que ela mostra estão na seção "Stack de observabilidade" do [README deste repositório](../../README.md). O uso está em [Observabilidade](15-observabilidade.md).

Próximo: [Primeiro acesso](05-primeiro-acesso.md).
