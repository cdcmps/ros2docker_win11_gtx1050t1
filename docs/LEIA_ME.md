# Guia de Instalação e Uso: Ambiente ROS 2 Jazzy Docker

Bem-vindo ao ambiente Docker para ROS 2 Jazzy, desenvolvido para o curso de Engenharia Robótica da Pontifícia Universidade Católica de Minas Gerais.

Este pacote contém tudo o que você precisa para rodar o ROS 2, RViz2 e Gazebo sem precisar instalar nada diretamente no seu sistema operacional, além do Docker.

## 1. Pré-requisitos

Antes de começar, você precisa ter o Docker e o Docker Compose instalados no seu computador.

### Instalação no Ubuntu/Linux:

Abra o terminal e execute os seguintes comandos:

```bash
# Atualizar o índice de pacotes
sudo apt update

# Instalar dependências necessárias
sudo apt install -y apt-transport-https ca-certificates 
curl software-properties-common

# Adicionar a chave GPG oficial do Docker
curl -fsSL https://download.docker.com/linux/ubuntu/gpg | 
sudo gpg --dearmor -o /usr/share/keyrings/docker-archive-keyring.gpg

# Adicionar o repositório do Docker
echo "deb [arch=$(dpkg --print-architecture) 
signed-by=/usr/share/keyrings/docker-archive-keyring.gpg] 
https://download.docker.com/linux/ubuntu $(lsb_release -cs) 
stable" | sudo tee /etc/apt/sources.list.d/docker.list > /dev/null

# Atualizar o índice novamente e instalar o Docker
sudo apt update
sudo apt install -y docker-ce docker-ce-cli containerd.io 
docker-compose-plugin

# Adicionar o usuário atual ao grupo docker para evitar o uso de sudo
sudo usermod -aG docker $USER

# IMPORTANTE: Reinicie o computador ou faça logout/login. 
```

### Instalação no Windows ou Mac:

Baixe e instale o **Docker Desktop** no site oficial:
[https://docs.docker.com/get-docker/](https://docs.docker.com/get-docker/)

---

## 2. Como Instalar o Ambiente ROS 2

1. Extraia a pasta `user` (que contém este arquivo) para um local de sua preferência.

2. Abra o terminal dentro desta pasta.

3. Execute o script de instalação:
   
   ```bash
   chmod +x instalar.sh
   ./instalar.sh
   ```

O script irá copiar os arquivos para a pasta `~/ros2docker` no seu diretório de usuário e preparar as pastas de configuração.

---

## 3. Como Iniciar e Usar o Container

Sempre que quiser usar o ROS 2, siga estes passos:

### Passo 1: Iniciar o Container

Abra o terminal e execute:

```bash
cd ~/ros2docker
docker compose up -d
```

*Nota: Na primeira vez, este comando fará o download da imagem completa da internet (pode levar alguns minutos).*

### Passo 2: Entrar no Terminal do ROS 2

Para abrir um terminal dentro do ambiente ROS 2, execute:

```bash
docker compose exec ros2docker bash
```

Você verá que o prompt mudará para `rosdev@ros2docker`. A partir daqui, você pode usar todos os comandos do ROS 2 (ex: `ros2 run`, `ros2 launch`, `rviz2`, `gazebo`).

### Passo 3: Parar o Container

Quando terminar de usar, você pode parar o container para economizar recursos do seu computador:

```bash
cd ~/ros2docker
docker compose down
```

---

## 4. Onde colocar meu código?

A pasta `~/ros2docker/src` no seu computador está **sincronizada** com a pasta `/home/rosdev/ws/src` dentro do container.

- **Para criar novos pacotes:** Crie-os dentro da pasta `src`.
- **Para editar código:** Você pode usar o VSCode ou qualquer editor no seu computador (host) para editar os arquivos na pasta `~/ros2docker/src`. As mudanças aparecerão instantaneamente dentro do container.
- **Para compilar:** Entre no container (Passo 2) e execute `colcon build`.

---

## 5. Configurações do RViz2 e Gazebo

Este ambiente foi configurado para resolver o problema comum de "sandbox" do Docker.

Quando você abrir o RViz2 ou o Gazebo e salvar uma configuração, ela será salva na pasta `~/ros2docker/config/` no seu computador. Isso significa que suas configurações **não serão perdidas** quando você desligar o container!

---

## Próximos Passos

Após a instalação, leia o arquivo `VERIFICACAO_POS_INSTALACAO.md` para testar se tudo está funcionando corretamente.
