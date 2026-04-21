#!/bin/bash
# Script para testar GPU no Host WSL2
#
# Como usar: 
#   chmod +x test_gpu_host.sh
#   ./test_gpu_host.sh.


echo "--- Verificando Variáveis de Ambiente ---"
export MESA_D3D12_DEFAULT_ADAPTER_NAME=NVIDIA
export GALLIUM_DRIVER=d3d12

echo "--- Teste de Renderização (OpenGL) ---"
RENDERER=$(glxinfo | grep "OpenGL renderer string")
echo "Resultado: $RENDERER"

if [[ $RENDERER == *"NVIDIA"* ]]; then
    echo "✅ SUCESSO: OpenGL está usando a GPU NVIDIA."
else
    echo "❌ FALHA: OpenGL está em modo software (llvmpipe)."
fi

echo -e "\n--- Teste de Computação (CUDA) ---"
if command -v nvidia-smi &> /dev/null; then
    nvidia-smi --query-gpu=name,driver_version,memory.total --format=csv,noheader
    echo "✅ SUCESSO: CUDA disponível."
else
    echo "❌ FALHA: nvidia-smi não encontrado."
fi
