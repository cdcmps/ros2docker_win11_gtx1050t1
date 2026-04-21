#!/bin/bash

# Script de Correção de Permissões para ROS 2 Docker no WSL 2
# Versão 2.0 - Funciona de qualquer lugar
# Autor: Manus AI
# Data: 14 de Abril de 2026

echo "============================================================"
echo "Corretor de Permissões - ROS 2 Docker no WSL 2"
echo "============================================================"
echo ""

# Verifica se um caminho foi fornecido como argumento
if [ -z "$1" ]; then
    # Se não foi fornecido, usa o diretório atual
    PROJECT_DIR=$(pwd)
    echo "Nenhum caminho fornecido. Usando o diretório atual:"
    echo "  $PROJECT_DIR"
else
    # Se foi fornecido, usa o caminho especificado
    PROJECT_DIR="$1"
    echo "Usando o caminho fornecido:"
    echo "  $PROJECT_DIR"
fi

echo ""

# Verifica se o diretório existe
if [ ! -d "$PROJECT_DIR" ]; then
    echo "ERRO: O diretório '$PROJECT_DIR' não existe."
    echo ""
    echo "Uso:"
    echo "  bash corrigir_permissoes_v2.sh                    # Usa o diretório atual"
    echo "  bash corrigir_permissoes_v2.sh ~/ros2docker_user  # Usa um diretório específico"
    exit 1
fi

# Verifica se o diretório contém um docker-compose.yml (para confirmar que é o projeto correto)
if [ ! -f "$PROJECT_DIR/docker-compose.yml" ]; then
    echo "AVISO: Não encontrei 'docker-compose.yml' em '$PROJECT_DIR'"
    echo "Tem certeza de que este é o diretório correto? (s/n)"
    read -r response
    if [[ ! "$response" =~ ^[Ss]$ ]]; then
        echo "Operação cancelada."
        exit 1
    fi
fi

CURRENT_USER=$(whoami)

echo "Diretório do projeto: $PROJECT_DIR"
echo "Usuário atual: $CURRENT_USER"
echo ""

# 1. Altera o dono de todos os arquivos para o usuário atual
echo "[1/4] Alterando o dono dos arquivos para $CURRENT_USER..."
sudo chown -R $CURRENT_USER:$CURRENT_USER "$PROJECT_DIR"
if [ $? -eq 0 ]; then
    echo "  ✓ Sucesso!"
else
    echo "  ✗ Falha ao alterar o dono. Verifique se você tem permissões de sudo."
    exit 1
fi

# 2. Corrige permissões de leitura/escrita para o dono
echo "[2/4] Corrigindo permissões de leitura e escrita..."
chmod -R u+rwX "$PROJECT_DIR"
if [ $? -eq 0 ]; then
    echo "  ✓ Sucesso!"
else
    echo "  ✗ Falha ao corrigir permissões."
    exit 1
fi

# 3. Torna os scripts .sh executáveis
echo "[3/4] Tornando scripts (.sh) executáveis..."
find "$PROJECT_DIR" -type f -name "*.sh" -exec chmod +x {} +
if [ $? -eq 0 ]; then
    echo "  ✓ Sucesso!"
else
    echo "  ✗ Falha ao tornar scripts executáveis."
    exit 1
fi

# 4. Adiciona o usuário ao grupo dialout (para acesso USB/RPLidar)
echo "[4/4] Verificando acesso ao grupo dialout (para RPLidar)..."
if groups $CURRENT_USER | grep &>/dev/null '\bdialout\b'; then
    echo "  ✓ O usuário $CURRENT_USER já pertence ao grupo dialout."
else
    echo "  → Adicionando $CURRENT_USER ao grupo dialout..."
    sudo usermod -aG dialout $CURRENT_USER
    if [ $? -eq 0 ]; then
        echo "  ✓ Sucesso! NOTA: Você precisará reiniciar o terminal (ou o WSL) para que esta alteração tenha efeito."
    else
        echo "  ✗ Falha ao adicionar ao grupo dialout."
    fi
fi

echo ""
echo "============================================================"
echo "✓ Correção de permissões concluída com sucesso!"
echo "============================================================"
echo ""
echo "Próximos passos:"
echo "  1. Editar o docker-compose.yml:"
echo "     nano $PROJECT_DIR/docker-compose.yml"
echo ""
echo "  2. Descomente a linha do RPLidar (remova o #):"
echo "     - /dev/ttyUSB0:/dev/ttyUSB0:rw"
echo ""
echo "  3. Inicie o Docker:"
echo "     cd $PROJECT_DIR"
echo "     docker compose down"
echo "     docker compose up -d"
echo ""
echo "  4. Verifique se tudo está funcionando:"
echo "     docker compose exec ros2docker bash"
echo "     ls -l /dev/ttyUSB0"
echo ""
