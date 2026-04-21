# ROS 2 Docker para Windows 10 e Windows 11 Pro

Bem-vindo! Este pacote contém tudo o que você precisa para executar o ambiente ROS 2 com Docker Desktop no Windows, com suporte completo a **aceleração de GPU** e **dispositivos USB** (como o RPLidar).

---

## Qual Arquivo Devo Usar?

Este pacote fornece duas versões otimizadas do `docker-compose.yml`:

### Se você usa **Windows 11 Pro**
1. Leia o arquivo: **`Guia_Windows_11_Pro.md`**
2. Use o arquivo: **`docker-compose-win11.yml`**
3. Renomeie para: `docker-compose.yml`

### Se você usa **Windows 10 Pro**
1. Leia o arquivo: **`Guia_Windows_10_Pro.md`**
2. Use o arquivo: **`docker-compose-win10.yml`**
3. Renomeie para: `docker-compose.yml`

---

## Documentação Incluída

- **Guia_Windows_11_Pro.md** - Guia completo de instalação para Windows 11 Pro
- **Guia_Windows_10_Pro.md** - Guia completo de instalação para Windows 10 Pro
- **RESUMO_TECNICO.md** - Comparação técnica entre as duas versões
- **docker-compose-win11.yml** - Arquivo de configuração otimizado para Windows 11
- **docker-compose-win10.yml** - Arquivo de configuração otimizado para Windows 10
- **LEIA_ME.md** - Guia geral (Linux/Ubuntu)
- **VERIFICACAO_POS_INSTALACAO.md** - Testes de verificação pós-instalação

---

## Resumo Rápido

### Windows 11 Pro
- WSLg nativo (sem software adicional)
- Simples de configurar
- Excelente performance gráfica

### Windows 10 Pro
- Requer VcXsrv (servidor X11)
- Configuração um pouco mais complexa
- Boa performance gráfica

---

## Importante: Performance

**Coloque seus arquivos DENTRO do WSL, não em C:\**

Caminho correto: `\\wsl.localhost\Ubuntu\home\seu_usuario\ros2docker_user`
Caminho lento: `C:\Users\seu_usuario\ros2docker_user`

---

## Próximos Passos

1. Escolha seu guia (Windows 10 ou Windows 11)
2. Siga todos os passos do guia
3. Renomeie o arquivo `docker-compose-win*.yml` apropriado para `docker-compose.yml`
4. Execute `docker compose up -d` para iniciar
5. Consulte `VERIFICACAO_POS_INSTALACAO.md` para testes

---

**Boa sorte! 🚀**
