#!/bin/bash

echo "========================================"
echo "Sistema de Reservas de Cinema"
echo "========================================"
echo

echo "1. Fazendo build do projeto..."
mvn clean package -DskipTests

if [ $? -ne 0 ]; then
    echo "ERRO: Falha no build do projeto!"
    exit 1
fi

echo
echo "2. Parando containers existentes..."
docker-compose down

echo
echo "3. Iniciando containers..."
docker-compose up --build -d

echo
echo "4. Aguardando aplicacao inicializar..."
sleep 30

echo
echo "5. Verificando status dos containers..."
docker-compose ps

echo
echo "========================================"
echo "Aplicacao disponivel em: http://localhost:8080"
echo "Banco PostgreSQL: localhost:5432"
echo "Usuario admin: admin@movies.com"
echo "Senha admin: admin123"
echo "========================================"
echo
echo "Para parar os containers: docker-compose down"
echo "Para ver logs: docker-compose logs -f"
