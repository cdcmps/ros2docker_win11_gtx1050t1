#!/bin/bash

echo "======================================================="
echo "Instalador do Ambiente ROS 2 Jazzy Docker              "
echo "                                                       "
echo "Pontifícia Universidade Católica de Minas Gerais       "
echo "Curso de Engenharia Robótica                           "
echo "Autor: Cláudio Dias Campos                             "
echo "Data: Abril de 2026                                    "
echo "Versão: Ros2Docker_v1.0                                "
echo "======================================================="
echo ""

# Verificar se o Docker está instalado
if ! command -v docker &> /dev/null; then
    echo "❌ ERRO: Docker não encontrado!"
    echo "Por favor, leia o arquivo LEIA_ME.md para instruções de instalação do Docker."
    exit 1
fi

# Verificar se o Docker Compose está instalado
if ! command -v docker compose &> /dev/null; then
    echo "❌ ERRO: Docker Compose não encontrado!"
    echo "Por favor, leia o arquivo LEIA_ME.md para instruções de instalação do Docker Compose."
    exit 1
fi

echo "✅ Docker e Docker Compose encontrados."
echo ""

echo "Copiando arquivos para ~/ros2docker..."
cp -r . ~/ros2docker

echo "Configurando permissões..."
chmod -R 755 ~/ros2docker
#chmod +x ~/ros2docker/instalar.sh

# Criar subpastas de configuração se não existirem
mkdir -p ~/ros2docker/config/.rviz2
mkdir -p ~/ros2docker/config/.gazebo
mkdir -p ~/ros2docker/config/.ros
mkdir -p ~/ros2docker/config/.ignition

echo ""
echo "✅ Ambiente copiado com sucesso!"
echo ""
echo "Para iniciar o download da imagem e criar o container (pode levar 5-10 minutos):"
echo ""
echo "  cd ~/ros2docker"
echo "  docker compose up -d"
echo ""
echo "Para entrar no container:"
echo "  docker compose exec ros2docker bash"
echo ""
echo "Consulte o arquivo VERIFICACAO_POS_INSTALACAO.md para próximos passos."
echo ""
