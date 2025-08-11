#!/bin/bash

echo "========================================"
echo "Configurando Variáveis de Ambiente"
echo "========================================"
echo

if [ -f .env ]; then
    echo "Arquivo .env já existe!"
    echo "Deseja sobrescrever? (S/N)"
    read -r choice
    if [[ $choice =~ ^[Ss]$ ]]; then
        echo "Sobrescrevendo .env..."
    else
        echo "Operação cancelada."
        exit 0
    fi
fi

echo "Copiando .env-model para .env..."
cp .env-model .env

if [ $? -eq 0 ]; then
    echo
    echo "========================================"
    echo "Arquivo .env criado com sucesso!"
    echo "========================================"
    echo
    echo "IMPORTANTE: Edite o arquivo .env com suas configurações"
    echo "antes de executar o projeto."
    echo
    echo "Para editar: nano .env ou code .env"
    echo
else
    echo
    echo "ERRO: Falha ao criar arquivo .env"
    echo
fi
