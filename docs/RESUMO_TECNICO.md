# Resumo Técnico: Docker ROS 2 no Windows 10 vs Windows 11

## Comparação de Características

| Característica | Windows 11 Pro | Windows 10 Pro |
|---|---|---|
| **Interface Gráfica** | WSLg nativo (automático) | Servidor X11 externo (VcXsrv) |
| **Aceleração de GPU** | DirectX via `/dev/dxg` | DirectX via `/dev/dxg` |
| **Suporte USB** | usbipd-win 5.0.0+ | usbipd-win 5.0.0+ |
| **Configuração** | Simples | Moderada |
| **Performance Gráfica** | Excelente | Boa |
| **Requisito WSL** | WSL 2.1.5+ | WSL 2.1.5+ (via Microsoft Store) |
| **Docker Compose** | `docker-compose-win11.yml` | `docker-compose-win10.yml` |

---

## Revisão dos Arquivos Fornecidos

### 1. `docker-compose-win11.yml`
Otimizado para Windows 11 Pro com WSLg nativo.

**Principais características:**
- Usa `DISPLAY=:0` (padrão do WSLg)
- Inclui variáveis `WAYLAND_DISPLAY`, `XDG_RUNTIME_DIR`, `PULSE_SERVER` para suporte completo do WSLg
- Mapeia `/mnt/wslg` para acesso aos recursos gráficos do Windows 11
- Inclui `/dev/dxg` para aceleração de GPU

### 2. `docker-compose-win10.yml`
Otimizado para Windows 10 Pro com servidor X11 externo.

**Principais características:**
- Usa `DISPLAY=${DISPLAY}` (variável de ambiente configurada no WSL)
- Não inclui variáveis do WSLg (Windows 10 não as possui)
- Mapeia `/tmp/.X11-unix` para comunicação com VcXsrv
- Inclui `/dev/dxg` para aceleração de GPU

---

## Configuração de Acesso a USB

Ambas as versões utilizam o **usbipd-win** para conectar dispositivos USB ao container.

### Processo Padrão:
1. Instalar `usbipd-win` via PowerShell (admin)
2. Listar dispositivos: `usbipd list`
3. Fazer bind: `usbipd bind --busid <id>`
4. Anexar ao WSL: `usbipd attach --wsl --busid <id>`
5. Descomente `/dev/ttyUSB0` no `docker-compose.yml`
6. Reinicie o container

---

## Performance: Localização de Arquivos

**CRÍTICO PARA PERFORMANCE:** Coloque os arquivos do projeto dentro do WSL, não em `C:\`.

| Localização | Performance | Recomendação |
|---|---|---|
| `C:\Users\...` | Muito lenta | ❌ Evitar |
| `\\wsl.localhost\Ubuntu\home\...` | Rápida | ✅ Recomendado |
| `\\wsl$\Ubuntu\home\...` | Rápida | ✅ Recomendado |

---

## Diferenças na Configuração de Interface Gráfica

### Windows 11 Pro
O WSLg (Windows Subsystem for Linux GUI) é nativo e automático. Não requer instalação de software adicional. O Docker acessa automaticamente os recursos gráficos do Windows 11 através de `/mnt/wslg`.

### Windows 10 Pro
Requer instalação do **VcXsrv** (servidor X11 externo). O processo é:
1. Instalar VcXsrv
2. Executar XLaunch com as configurações corretas
3. Configurar a variável `DISPLAY` no WSL para apontar para o IP do Windows
4. O container se conecta ao servidor X11 via rede TCP/IP

---

## Checklist de Instalação

### Windows 11 Pro
- [ ] Docker Desktop instalado com WSL 2 backend
- [ ] WSL 2 versão 2.1.5 ou superior
- [ ] Drivers de GPU atualizados
- [ ] Pasta do projeto em `\\wsl.localhost\Ubuntu\home\...`
- [ ] Arquivo `docker-compose-win11.yml` renomeado para `docker-compose.yml`
- [ ] usbipd-win instalado (se usando USB)
- [ ] Dispositivo USB anexado ao WSL (se usando USB)

### Windows 10 Pro
- [ ] Docker Desktop instalado com WSL 2 backend
- [ ] WSL 2 versão 2.1.5 ou superior (via Microsoft Store)
- [ ] Drivers de GPU atualizados
- [ ] VcXsrv instalado e configurado
- [ ] Variável `DISPLAY` configurada no `~/.bashrc`
- [ ] Pasta do projeto em `\\wsl.localhost\Ubuntu\home\...`
- [ ] Arquivo `docker-compose-win10.yml` renomeado para `docker-compose.yml`
- [ ] usbipd-win instalado (se usando USB)
- [ ] Dispositivo USB anexado ao WSL (se usando USB)

---

## Troubleshooting Comum

### Interface Gráfica não aparece
- **Windows 11:** Verifique se `/mnt/wslg` está acessível dentro do container
- **Windows 10:** Certifique-se de que XLaunch está rodando e a variável `DISPLAY` está correta

### GPU não é reconhecida
- Verifique se `/dev/dxg` está mapeado no `docker-compose.yml`
- Atualize os drivers da GPU no Windows
- Reinicie o Docker Desktop

### USB não é reconhecido
- Verifique se `usbipd list` mostra o dispositivo no PowerShell (admin)
- Certifique-se de que o dispositivo foi feito bind: `usbipd bind --busid <id>`
- Verifique se o dispositivo foi anexado: `usbipd attach --wsl --busid <id>`
- Dentro do container, execute `lsusb` para confirmar

---

## Próximos Passos

1. Escolha o guia apropriado para seu sistema (Windows 10 ou Windows 11)
2. Siga todos os passos do guia
3. Teste a instalação com os comandos de verificação fornecidos
4. Consulte o arquivo `VERIFICACAO_POS_INSTALACAO.md` para testes adicionais
