# Distro Hopper

Diário de testes de distribuições Linux, desenvolvido em **Flutter/Dart** com back-end em **Java Spring Boot** (microsserviços containerizados).

- **Desenvolvedora:** Helen Santos

## O que é "Distro Hopper"?

No mundo Linux, **distro hopping** é o hábito de ficar trocando de distribuição: a pessoa instala uma, usa por um tempo, experimenta outra, e assim por diante, em busca da que melhor combina com ela. Quem faz isso é chamado de **distro hopper**, literalmente "pulador de distros".

Como quem testa muitas distros costuma esquecer o que achou de cada uma, o app funciona como um **diário desse caminho**: registra por onde a pessoa já passou, com nota, comentário, ambiente gráfico e versão. O mascote do app é o **Tux**, o pinguim do Linux, e as cores do tema vêm dele (preto, branco e laranja).

## Capturas de tela

<table>
  <tr>
    <td align="center"><img src="assets/distro_hopper1.png" width="200" alt="Captura de tela 1"></td>
    <td align="center"><img src="assets/distro_hopper2.png" width="200" alt="Captura de tela 2"></td>
    <td align="center"><img src="assets/distro_hopper3.png" width="200" alt="Captura de tela 3"></td>
  </tr>
  <tr>
    <td align="center"><img src="assets/distro_hopper4.png" width="200" alt="Captura de tela 4"></td>
    <td align="center"><img src="assets/distro_hopper5.png" width="200" alt="Captura de tela 5"></td>
    <td align="center"><img src="assets/distro_hopper6.png" width="200" alt="Captura de tela 6"></td>
  </tr>
</table>

## Sobre o app

- **Sem login (visitante):** navega pela lista de distros (com carregamento paginado), pesquisa pelo nome e vê os detalhes de cada uma.
- **Com login:** marca distros como testadas, avalia (1 a 5 estrelas), escreve comentários, informa ambiente gráfico e versão, e acessa a tela **Meus testes**. Uma mesma distro pode ter vários testes.

### Contas fictícias

As contas vêm **do banco de dados** (seed via Liquibase). Ao tocar em **Entrar**, escolha uma delas e informe a senha exibida no diálogo:

| Conta | E-mail |
|---|---|
| Linus Pinguim | linus.pinguim@distrohopper.com |
| Tuxa Silva | tuxa.silva@distrohopper.com |

Cada conta enxerga apenas os seus próprios testes.

## Telas

1. **Distros:** lista paginada (lazy-loading) com barra de pesquisa por nome.
2. **Detalhes:** capturas de tela, informações da distro e formulário de novo teste (para quem está logado) com o histórico de testes daquela distro.
3. **Meus testes:** lista dos testes da conta logada, do mais recente para o mais antigo, com opção de remover.

## Arquitetura

O projeto é dividido em **app Flutter** (front-end) e **back-end de microsserviços**, tudo orquestrado com Docker Compose — **1 serviço = 1 container**:

| Container | Tecnologia | Porta | Responsabilidade |
|---|---|---|---|
| `banco` | PostgreSQL 16 | `${DB_PORT}` (padrão 5433) | 3 databases: `distros_db`, `testes_db`, `usuarios_db` |
| `distros` | Spring Boot | 3001 | API de distros (listagem paginada, busca, detalhes) |
| `testes` | Spring Boot | 3002 | API de testes/avaliações (CRUD por usuário e por distro) |
| `usuarios` | Spring Boot | 3003 | API de usuários (listagem e login) |
| `arquivos` | nginx | 3004 | Servidor de imagens (logos e capturas) |

Decisões de projeto:

- Cada serviço tem **seu próprio banco** — as referências entre serviços (ex.: `id_distro` em `testes`) são **lógicas**, sem chave estrangeira entre databases.
- No banco ficam **apenas os nomes dos arquivos** de imagem (ex.: `ubuntu.png`); quem serve os arquivos é o nginx, e o app monta a URL.
- Migrações de banco com **Liquibase** (create table + seed em changesets).
- Serviços Spring padronizados em camadas: `controller` → `service` → `repository`, com `entity`, `dto`, `mapper`, **Lombok** e **Bean Validation**.

## Tecnologias

**Front-end (Flutter/Dart):**

- `provider` (gerenciamento de estado)
- `http` (consumo das APIs REST)
- `intl` (formatação de datas)
- `page_view_dot_indicator` (indicador do carrossel de imagens)

**Back-end (por serviço):**

- Java 17, Spring Boot 3.3.5 (Web, Data JPA, Validation)
- Lombok
- Liquibase (migrações)
- PostgreSQL 16
- Maven (build multi-stage no Docker)

**Infraestrutura:**

- Docker e Docker Compose (5 containers)
- nginx (servidor de arquivos estáticos)

## Estrutura do projeto

```
├── lib/                        # app Flutter
│   ├── main.dart               # app e troca de telas
│   ├── gerenciador_estado.dart # estado do app (paginação, usuário, testes)
│   ├── autenticador.dart       # login/logout via API de usuários
│   ├── repositorio.dart        # acesso HTTP às APIs
│   ├── api.dart                # endereços dos serviços
│   ├── tema.dart               # tema com as cores do Tux
│   ├── modelos/                # Distro e Teste
│   ├── telas/                  # distros, detalhes, meus_testes
│   └── componentes/            # cartões, formulário, estrelas, barra do app...
├── backend/
│   ├── db/init.sql             # cria os 3 databases (roda na 1ª subida do Postgres)
│   ├── distros/                # serviço de distros (Spring Boot)
│   ├── testes/                 # serviço de testes (Spring Boot)
│   └── usuarios/               # serviço de usuários (Spring Boot)
│       └── src/main/...        # controller, service, repository, entity, dto, mapper
├── imagens/                    # servidas pelo nginx (logos/ e capturas/)
├── recursos/imagens/           # assets locais do app (tux.png)
├── docker-compose.yml          # orquestra os 5 containers
└── .env.example                # modelo de configuração (copie para .env)
```

## Como executar

### Pré-requisitos

- **Docker** com Docker Compose
- **Flutter** instalado (o projeto usa o SDK definido em `pubspec.yaml`)
- Versão usada no desenvolvimento: Flutter 3.47.2 (canal stable) com Dart 3.13.2

### 1. Subir o back-end

```bash
git clone https://github.com/sunHelen12/distro_hopper.git
cd distro_hopper

# configura as variáveis de ambiente (senha e porta do Postgres)
cp .env.example .env
# edite o .env se quiser trocar a senha ou a porta (DB_PORT)

# sobe os 5 containers (banco, 3 APIs e nginx)
docker compose up -d --build
```

Verifique se está tudo no ar:

```bash
docker compose ps
```

Teste rápido das APIs:

```bash
curl "http://localhost:3001/distros?pagina=0&limite=4"   # lista paginada de distros
curl "http://localhost:3003/usuarios"                    # contas fictícias
curl -I "http://localhost:3004/logos/ubuntu.png"         # imagem servida pelo nginx
```

> **DBeaver / psql:** conecte em `localhost`, porta definida em `DB_PORT` (padrão 5433), usuário e senha do `.env`. Cada serviço tem seu database: `distros_db`, `testes_db`, `usuarios_db`.

### 2. Rodar o app

```bash
flutter pub get
flutter run
```

O `flutter run` usa o dispositivo disponível. Para escolher onde rodar:

```bash
flutter devices
flutter run -d <id>
```

O `lib/api.dart` já vem configurado com `10.0.2.2` (apelido do `localhost` da máquina dentro do emulador Android), que é o cenário usado no vídeo.

- **Emulador Android:** inicie o emulador e rode `flutter run` — nenhuma alteração necessária.
- **Desktop Linux:** `flutter run -d linux` — no `lib/api.dart`, troque `10.0.2.2` por `localhost`.
- **Navegador:** `flutter run -d chrome` — também troque `10.0.2.2` por `localhost`.
- **Celular físico:** troque `10.0.2.2` pelo IP do PC na rede (ex.: `192.168.0.10`).

### Como o app foi executado no vídeo

O app foi executado no **emulador Android (Medium Phone)**, **sem usar o Android Studio**: o Android SDK e o emulador foram usados apenas pela linha de comando (terminal), em Linux.

Comandos usados para iniciar o emulador e rodar o app:

```bash
# deixa o adb e o emulador acessíveis no terminal
export PATH="$PATH:$HOME/Android/Sdk/platform-tools:$HOME/Android/Sdk/emulator"

# reinicia o servidor do adb
adb kill-server
adb start-server

# lista e inicia o emulador (boot a frio)
flutter emulators
flutter emulators --launch <id_do_emulador> --cold

# confirma que o emulador aparece como "device" e roda o app
adb devices
flutter run
```

Quem preferir o Android Studio pode abrir a pasta do projeto, executar **Pub get**, escolher um emulador e rodar o `lib/main.dart`. É o mesmo processo, só que pela interface.

## Observações

- Os testes cadastrados ficam **persistidos no PostgreSQL**: ao reiniciar o app (ou abrir em outro dispositivo), os dados continuam lá.
- Se alguma imagem de logo ou captura não existir no nginx, o app mostra um ícone no lugar e continua funcionando.
- O logo do Tux é um desenho simplificado feito para este projeto e fica local no app (`recursos/imagens/`).
- Para zerar o banco (recriar tabelas e seeds), derrube os containers apagando o volume: `docker compose down -v` e suba de novo com `docker compose up -d --build`.
