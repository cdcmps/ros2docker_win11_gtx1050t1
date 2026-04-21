# Guia de Instalação e Configuração: ROS 2 Docker no Windows 11 Pro

Este guia foi desenvolvido especificamente para usuários do **Windows 11 Pro** que desejam executar o ambiente ROS 2 via Docker Desktop com suporte a **Aceleração de GPU** e **Dispositivos USB** (como o RPLidar).

O Windows 11 possui o **WSLg** nativo, o que facilita imensamente a execução de interfaces gráficas (como RViz2 e Gazebo) sem a necessidade de instalar servidores X11 externos.

---

## 1. Pré-requisitos do Sistema

Antes de iniciar, certifique-se de que seu sistema atende aos seguintes requisitos:
- Windows 11 Pro atualizado (Build 22000 ou superior).
- Virtualização habilitada na BIOS/UEFI.
- Drivers da placa de vídeo (NVIDIA/AMD/Intel) atualizados com suporte a WDDM.

---

## 2. Instalação do Docker Desktop e WSL 2

O Docker Desktop no Windows utiliza o WSL 2 (Windows Subsystem for Linux) como backend para máxima performance.

1. Baixe e instale o **Docker Desktop** no site oficial: [https://docs.docker.com/get-docker/](https://docs.docker.com/get-docker/)
2. Durante a instalação, certifique-se de que a opção **"Use WSL 2 instead of Hyper-V"** esteja marcada.
3. Após a instalação, abra o Docker Desktop.
4. Vá em **Settings** (ícone de engrenagem) > **General** e verifique se **"Use the WSL 2 based engine"** está ativado.
5. Vá em **Settings** > **Resources** > **WSL Integration** e ative a integração com sua distribuição Linux padrão (geralmente Ubuntu).

---

## 3. Configuração de Alta Performance (O Segredo do WSL 2)

**REGRA DE OURO:** Nunca coloque os arquivos do seu projeto ROS 2 na unidade `C:\` (ex: `C:\Users\SeuNome\Desktop\ros2docker`). O acesso do Docker a arquivos do Windows é extremamente lento.

Para obter a máxima performance, você deve colocar a pasta `ros2docker_user` **dentro do sistema de arquivos do Linux (WSL)**.

1. Abra o **Explorador de Arquivos** do Windows.
2. Na barra de endereços (ou no painel lateral esquerdo), digite `\\wsl.localhost` ou `\\wsl$`.
3. Você verá uma pasta chamada `Ubuntu` (ou o nome da sua distribuição) e outra chamada `docker-desktop-data`.
4. Entre em `Ubuntu` > `home` > `seu_usuario_linux`.
5. Copie a pasta `ros2docker_user` inteira para este local.
6. A partir de agora, você abrirá seus projetos no VSCode acessando este caminho de rede.

---

## 4. Configurando Aceleração de GPU

O Docker no Windows 11 acessa a GPU através do DirectX (D3D) mapeado para o WSL 2.

1. Abra o arquivo `docker-compose-win11.yml` que fornecemos.
2. Observe a seção `devices`. O mapeamento `/dev/dxg:/dev/dxg:rw` já está configurado. Este é o driver de aceleração gráfica do Windows (DirectX) que permite ao container acessar a GPU.
3. Renomeie o arquivo `docker-compose-win11.yml` para `docker-compose.yml` (substituindo o original).

---

## 5. Configurando Acesso a Dispositivos USB (RPLidar)

O Docker Desktop no Windows não enxerga portas USB nativamente. Para conectar seu RPLidar (ou outro dispositivo USB) ao container, usaremos a ferramenta oficial da Microsoft: **usbipd-win**.

### Passo 5.1: Instalar o usbipd-win
1. Abra o **PowerShell** como Administrador.
2. Execute o comando para instalar via Windows Package Manager:
   ```powershell
   winget install --interactive --exact dorssel.usbipd-win
   ```
3. Reinicie o computador se solicitado.

### Passo 5.2: Conectar o Dispositivo USB ao WSL
Sempre que for usar o RPLidar, você precisará "emprestar" a porta USB do Windows para o WSL.

1. Conecte o RPLidar na porta USB do computador.
2. Abra o **PowerShell** como Administrador.
3. Liste os dispositivos USB conectados:
   ```powershell
   usbipd list
   ```
4. Identifique o seu dispositivo na lista (geralmente aparece como "Silicon Labs CP210x USB to UART Bridge" ou similar) e anote o **BUSID** (ex: `2-1`).
5. Faça o "bind" do dispositivo (necessário apenas na primeira vez):
   ```powershell
   usbipd bind --busid <SEU_BUSID>
   ```
6. Anexe o dispositivo ao WSL:
   ```powershell
   usbipd attach --wsl --busid <SEU_BUSID>
   ```
7. O dispositivo agora está disponível no WSL como `/dev/ttyUSB0` (ou similar).

### Passo 5.3: Configurar o Docker Compose
1. Abra o seu `docker-compose.yml`.
2. Na seção `devices`, descomente (remova o `#`) da linha do USB:
   ```yaml
   devices:
     - /dev/dxg:/dev/dxg:rw
     - /dev/ttyUSB0:/dev/ttyUSB0:rw
   ```
3. Salve o arquivo.

---

## 6. Executando o Ambiente

1. Abra o terminal do seu WSL (Ubuntu) ou o terminal do VSCode conectado ao WSL.
2. Navegue até a pasta do projeto:
   ```bash
   cd ~/ros2docker_user
   ```
3. Inicie o container:
   ```bash
   docker compose up -d
   ```
4. Entre no terminal do ROS 2:
   ```bash
   docker compose exec ros2docker bash
   ```

Você agora está dentro do container ROS 2 com suporte a interface gráfica nativa (WSLg), aceleração de GPU e acesso ao seu RPLidar!
