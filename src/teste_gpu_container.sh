#!/bin/bash
# Script para testar GPU dentro do Container Docker
#  
# Como usar: docker exec -it ros2docker bash /home/rosdev/ws/src/test_gpu_container.sh 
# Se necessario: chmod +x test_gpu_container.sh e depois ./test_gpu_container.sh
#



echo "--- Verificando Hardware no Container ---"

# Tenta rodar glxinfo (requer mesa-utils instalado no container)
if command -v glxinfo &> /dev/null; then
    RENDERER=$(glxinfo | grep "OpenGL renderer string")
    echo "Renderer: $RENDERER"
    
    if [[ $RENDERER == *"NVIDIA"* ]] || [[ $RENDERER == *"D3D12"* ]]; then
        echo "✅ SUCESSO: Gazebo terá aceleração por hardware."
    else
        echo "❌ FALHA: Container usando renderização por software."
    fi
else
    echo "⚠️ AVISO: mesa-utils não instalado. Rode 'sudo apt install mesa-utils'."
fi

echo -e "\n--- Verificando Bibliotecas Críticas ---"
if [ -d "/usr/lib/wsl/lib" ]; then
    echo "✅ Caminho /usr/lib/wsl/lib montado corretamente."
else
    echo "❌ ERRO: Bibliotecas da GPU não encontradas. Verifique o docker-compose."
fi
