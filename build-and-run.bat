@echo off
echo ========================================
echo Sistema de Reservas de Cinema
echo ========================================
echo.

echo 1. Fazendo build do projeto...
call mvn clean package -DskipTests

if %ERRORLEVEL% NEQ 0 (
    echo ERRO: Falha no build do projeto!
    pause
    exit /b 1
)

echo.
echo 2. Parando containers existentes...
docker-compose down

echo.
echo 3. Iniciando containers...
docker-compose up --build -d

echo.
echo 4. Aguardando aplicacao inicializar...
timeout /t 30 /nobreak > nul

echo.
echo 5. Verificando status dos containers...
docker-compose ps

echo.
echo ========================================
echo Aplicacao disponivel em: http://localhost:8080
echo Banco PostgreSQL: localhost:5432
echo Usuario admin: admin@movies.com
echo Senha admin: admin123
echo ========================================
echo.
echo Para parar os containers: docker-compose down
echo Para ver logs: docker-compose logs -f
pause
