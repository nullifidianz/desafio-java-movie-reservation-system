@echo off
echo ========================================
echo Configurando Variáveis de Ambiente
echo ========================================
echo.

if exist .env (
    echo Arquivo .env já existe!
    echo Deseja sobrescrever? (S/N)
    set /p choice=
    if /i "%choice%"=="S" (
        echo Sobrescrevendo .env...
    ) else (
        echo Operação cancelada.
        pause
        exit /b 0
    )
)

echo Copiando .env-model para .env...
copy .env-model .env

if %ERRORLEVEL% EQU 0 (
    echo.
    echo ========================================
    echo Arquivo .env criado com sucesso!
    echo ========================================
    echo.
    echo IMPORTANTE: Edite o arquivo .env com suas configurações
    echo antes de executar o projeto.
    echo.
    echo Para editar: notepad .env
    echo.
) else (
    echo.
    echo ERRO: Falha ao criar arquivo .env
    echo.
)

pause
