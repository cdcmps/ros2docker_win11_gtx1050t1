# Verificação Pós-Instalação: Ambiente ROS 2 Jazzy Docker

Após instalar o ambiente ROS 2 usando o script `instalar.sh`, é importante verificar se tudo está funcionando corretamente, especialmente as interfaces gráficas (RViz2 e Gazebo) e as permissões de salvamento.

Siga os passos abaixo para testar o seu ambiente.

## 1. Iniciar o Ambiente

Se você ainda não iniciou o container, abra um terminal no seu computador e execute:
```bash
cd ~/ros2docker
docker-compose up -d
```

## 2. Entrar no Terminal do ROS 2

Abra um novo terminal e entre no container:
```bash
docker-compose exec ros2_jazzy_dev bash
```
Você deve ver o prompt mudar para algo como `rosdev@ros2docker:~/ws$`.

## 3. Testar o ROS 2 Básico

Dentro do container, execute:
```bash
ros2 run demo_nodes_cpp talker
```
Você deve ver mensagens sendo impressas na tela (ex: `[INFO] [talker]: Publishing: 'Hello World: 1'`).
Pressione `Ctrl+C` para parar.

## 4. Testar a Interface Gráfica (RViz2) e Permissões

Este é o teste mais importante para garantir que o problema de "sandbox" foi resolvido.

1. Dentro do container, execute:
   ```bash
   rviz2
   ```
   A janela do RViz2 deve abrir no seu computador.

2. **Teste de Salvamento:**
   - No RViz2, clique em `File` > `Save Config As`.
   - Salve o arquivo com o nome `teste_rviz.rviz` na pasta padrão que abrir (deve ser `/home/rosdev/.rviz2/`).
   - Feche o RViz2.

3. **Verificação no seu computador (host):**
   - Abra um terminal no seu computador (fora do container).
   - Verifique se o arquivo foi salvo na pasta compartilhada:
     ```bash
     ls -la ~/ros2docker/config/.rviz2/
     ```
   - Você deve ver o arquivo `teste_rviz.rviz` lá. Isso significa que as permissões estão corretas e suas configurações não serão perdidas!

## 5. Testar o Gazebo

1. Dentro do container, execute:
   ```bash
   gazebo
   ```
   A janela do Gazebo deve abrir. Pode demorar um pouco na primeira vez, pois ele baixa alguns modelos básicos.

2. Feche o Gazebo.

## 6. Testar a Sincronização de Código (Pasta `src`)

1. No seu computador (fora do container), crie um arquivo de teste na pasta `src`:
   ```bash
   echo "Este é um teste de sincronização" > ~/ros2docker/src/teste.txt
   ```

2. Dentro do container, verifique se o arquivo apareceu:
   ```bash
   cat /home/rosdev/ws/src/teste.txt
   ```
   Você deve ver a mensagem "Este é um teste de sincronização".

Isso confirma que você pode usar o VSCode ou qualquer editor no seu computador para escrever código, e o ROS 2 dentro do container terá acesso imediato a ele.

---

## Solução de Problemas Comuns

### Erro: "Cannot connect to X server" ou "Could not connect to any X display"
Isso acontece quando o container não tem permissão para abrir janelas gráficas no seu computador.
**Solução:** No terminal do seu computador (fora do container), execute:
```bash
xhost +local:docker
```
E tente abrir o RViz2 ou Gazebo novamente.

### Erro: "Permission denied" ao tentar salvar no RViz2
Se isso acontecer, as pastas de configuração não foram criadas corretamente com as permissões do seu usuário.
**Solução:** No terminal do seu computador, execute:
```bash
sudo chown -R $USER:$USER ~/ros2docker/config/
```

Se todos os testes passaram, seu ambiente está **100% pronto** para o curso de Engenharia Robótica!
