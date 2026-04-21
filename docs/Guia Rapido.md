# Pontifícia Universidade Católica de Minas Gerais

## Curso de Engenharia Robótica

### Autor: Cláudio Dias Campos (cdc2026)

# 🚀 Guia Rápido: Instalação para Novos Usuários

Você recebeu um arquivo chamado `ros2_jazzy_docker_cdc2026.tar.gz`. Este guia explica como instalá-lo em 5 passos simples.

---

## ✅ Pré-requisito: Docker Instalado

Antes de começar, certifique-se de que o Docker está instalado:

```bash
docker --version
```

Se receber um erro "command not found", instale o Docker primeiro. Consulte a seção "Instalação do Docker" em `LEIA_ME.md`.

---

## 5 Passos para Instalar

### Passo 1: Descompactar o Arquivo

Abra um terminal e execute:

```bash
# Navegue até onde o arquivo foi baixado
cd ~/Downloads  # ou onde você salvou o arquivo

# Descompactar
tar -xzf ros2_jazzy_docker_cdc2026.tar.gz

# Entrar no diretório
cd ros2_jazzy_distribuicao
```

### Passo 2: Executar o Instalador

```bash
bash instalar.sh
```

Este script copiará a configuração do Docker para `~/ros2_jazzy_ws`.

### Passo 3: Permitir Interface Gráfica (Importante!)

Abra um **novo terminal** e execute:

```bash
xhost +local:root
```

*Você precisa fazer isso toda vez que reiniciar o computador.*

### Passo 4: Construir o Ambiente (Pode Levar 10-30 Minutos)

```bash
cd ~/ros2_jazzy_ws
docker compose up -d --build
```

Este comando fará o download de vários gigabytes e construirá a imagem Docker. **Seja paciente!**

### Passo 5: Acessar e Testar

```bash
# Acessar o container
docker compose exec ros2_jazzy_dev bash

# Dentro do container, testar:
printenv ROS_DISTRO
ros2
```

Se você ver a versão do ROS 2, está funcionando! 🎉

---

## ✓ Validação Rápida

Após a instalação, valide que tudo funciona:

```bash
# Abra dois terminais diferentes

# Terminal 1
docker compose exec ros2_jazzy_dev bash
ros2 run demo_nodes_cpp talker

# Terminal 2
docker compose exec ros2_jazzy_dev bash
ros2 run demo_nodes_py listener
```

Se o Terminal 2 receber mensagens "Hello World", tudo está perfeito!

---

## 🆘 Problemas Comuns

### Erro: "Docker not found"

Instale o Docker. Consulte Docker.md.

### Erro: "Permission denied"

Execute:

```bash
sudo usermod -aG docker $USER
newgrp docker
```

### Erro: "Cannot open display"

## ATENÇÃO

Você esqueceu de executar `xhost +local:root` no seu terminal (fora do container).

---

## 💡 Dicas

- **Espaço em disco:** Certifique-se de ter pelo menos 20GB livres
- **Conexão:** Use uma conexão de internet rápida (o download é grande)
- **Tempo:** A primeira construção pode levar 30 minutos. Não cancele!
- **Depois:** Próximas vezes que você iniciar, será muito mais rápido

---

## ✨ Próximos Passos

Após a instalação bem-sucedida, consulte **NEXT_STEPS.md** para:

- Criar seu primeiro pacote ROS 2
- Trabalhar com SLAM e Navegação
- Usar simulação (Gazebo)
- Integrar hardware (RPLiDAR, TurtleBot3)

---

**Boa sorte! 🚀**

Se tiver problemas, consulte os arquivos de documentação incluídos no pacote.
