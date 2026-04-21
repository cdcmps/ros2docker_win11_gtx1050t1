## Instalação e Configuração do Docker

O primeiro passo para estabelecer nosso ambiente de desenvolvimento é a instalação do Docker no sistema hospedeiro. O Docker permite o empacotamento de aplicações e suas dependências em contêineres isolados, garantindo consistência entre diferentes ambientes de execução [2].

Para sistemas baseados em Ubuntu ou Debian, a instalação requer a adição do repositório oficial do Docker e a instalação dos pacotes necessários. É fundamental também configurar as permissões de usuário para permitir a execução de comandos Docker sem a necessidade de privilégios de superusuário (root).

Execute os seguintes comandos no terminal do seu sistema hospedeiro para instalar o Docker e configurar as permissões adequadas:

```bash
# Atualizar o índice de pacotes
sudo apt update

# Instalar dependências necessárias
sudo apt install -y apt-transport-https ca-certificates curl software-properties-common

# Adicionar a chave GPG oficial do Docker
curl -fsSL https://download.docker.com/linux/ubuntu/gpg | sudo gpg --dearmor -o /usr/share/keyrings/docker-archive-keyring.gpg

# Adicionar o repositório do Docker
echo "deb [arch=$(dpkg --print-architecture) signed-by=/usr/share/keyrings/docker-archive-keyring.gpg] https://download.docker.com/linux/ubuntu $(lsb_release -cs) stable" | sudo tee /etc/apt/sources.list.d/docker.list > /dev/null

# Atualizar o índice novamente e instalar o Docker
sudo apt update
sudo apt install -y docker-ce docker-ce-cli containerd.io docker-compose-plugin

# Adicionar o usuário atual ao grupo docker para evitar o uso de sudo
sudo usermod -aG docker $USER
```

Após executar estes comandos, é necessário reiniciar a sessão do usuário ou executar `newgrp docker` para que as alterações de grupo entrem em vigor. Para verificar se a instalação foi bem-sucedida, execute `docker run hello-world`.
