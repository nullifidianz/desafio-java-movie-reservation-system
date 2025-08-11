# 🐳 Docker - Sistema de Reservas de Cinema

## 📋 Pré-requisitos

- Docker Desktop instalado e rodando
- Java 21 instalado
- Maven instalado

## 🔧 **Configuração Inicial (OBRIGATÓRIA)**

### 1. **Configurar Variáveis de Ambiente:**

#### Windows:
```bash
setup-env.bat
```

#### Linux/Mac:
```bash
chmod +x setup-env.sh
./setup-env.sh
```

### 2. **Editar arquivo .env:**
Após executar o script, edite o arquivo `.env` com suas configurações:
- Senhas do banco
- Chaves JWT
- Portas desejadas
- Configurações de logging

## 🚀 Como Executar

### Opção 1: Script Automático (Recomendado)

#### Windows:
```bash
build-and-run.bat
```

#### Linux/Mac:
```bash
chmod +x build-and-run.sh
./build-and-run.sh
```

### Opção 2: Comandos Manuais

1. **Build do projeto:**
```bash
mvn clean package -DskipTests
```

2. **Iniciar containers:**
```bash
docker-compose up --build -d
```

3. **Verificar status:**
```bash
docker-compose ps
```

4. **Ver logs:**
```bash
docker-compose logs -f
```

5. **Parar containers:**
```bash
docker-compose down
```

## 🌐 Acessos

- **Aplicação:** http://localhost:8080
- **Banco PostgreSQL:** localhost:5432
- **Usuário admin:** admin@movies.com
- **Senha admin:** admin123

## 🗄️ Banco de Dados

O PostgreSQL será inicializado automaticamente com:
- Tabelas criadas conforme `init.sql`
- Usuário admin padrão
- Dados de exemplo (filmes, teatros)

## 🔧 Configurações

### Profiles Disponíveis:
- **dev:** H2 em memória (desenvolvimento local)
- **docker:** PostgreSQL (ambiente Docker)
- **prod:** PostgreSQL (produção)

### Variáveis de Ambiente:
- `POSTGRES_DB`: movies_db
- `POSTGRES_USER`: movies_user
- `POSTGRES_PASSWORD`: movies_password

## 📁 Estrutura de Arquivos Docker

```
├── Dockerfile              # Imagem da aplicação
├── docker-compose.yml      # Orquestração dos serviços
├── init.sql               # Script de inicialização do banco
├── .dockerignore          # Arquivos ignorados no build
├── .env-model             # Modelo de variáveis de ambiente
├── .env                   # Configurações atuais (criar com setup-env)
├── setup-env.bat          # Script Windows para configurar .env
├── setup-env.sh           # Script Linux/Mac para configurar .env
├── build-and-run.bat      # Script Windows
└── build-and-run.sh       # Script Linux/Mac
```

## 🐛 Troubleshooting

### Container não inicia:
```bash
docker-compose logs app
```

### Banco não conecta:
```bash
docker-compose logs postgres
```

### Porta já em uso:
```bash
# Parar aplicação local na porta 8080
# Ou alterar porta no docker-compose.yml
```

### Limpar tudo:
```bash
docker-compose down -v
docker system prune -f
```

## 📊 Monitoramento

### Ver uso de recursos:
```bash
docker stats
```

### Acessar banco diretamente:
```bash
docker exec -it movies_postgres psql -U movies_user -d movies_db
```

### Backup do banco:
```bash
docker exec movies_postgres pg_dump -U movies_user movies_db > backup.sql
```
