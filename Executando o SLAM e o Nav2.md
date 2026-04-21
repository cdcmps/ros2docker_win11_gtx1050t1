# Pontifícia Universidade Católica de Minas Gerais

## Curso de Engenharia Robótica

### Autor: Cláudio Dias Campos (cdc2026)

# Procedimento de Mapeamento (SLAM) e Navegação (Nav2)

### **Terminal Gazebo**

```bash
source /opt/ros/jazzy/setup.bash
source ~/ros2_ws/install/setup.bash
ros2 launch turtlebot3_gazebo turtlebot3_world.launch.py
```

ou (via Docker)

```bash
# Garantindo acesso aos recursos gráficos do computador
xhost +local:root
cd ~/ros2docker
terminator

# Controle de ativação do docker 
docker ps
docker imagens
docker compose down
docker compose up -d

# Ativação do container ros2 
docker compose exec ros2docker bash 

# Abrindo aplicaç
ros2 launch turtlebot3_gazebo turtlebot3_world.launch.py
```

### **Terminal SLAM**

```bash
source /opt/ros/jazzy/setup.bash
source ~/ros2_ws/install/setup.bash
ros2 launch slam_toolbox online_async_launch.py
```

ou (via Docker)

```bash
docker compose exec ros2docker bash
ros2 launch slam_toolbox online_async_launch.py
```

### **Terminal RViz (Visualizar)**

```bash
source /opt/ros/jazzy/setup.bash
source ~/ros2_ws/install/setup.bash
rviz2
```

ou (via Docker)

```bash
xhost +local:root
docker compose exec ros2docker bash
rviz2
```

No RViz:

1. Clique em "Add" (botão inferior esquerdo)
2. Selecione "By display type"
3. Procure por "Map" e adicione
4. Na aba "Map", mude o tópico para `/map`
5. Procure por "LaserScan" e adicione
6. Na aba "LaserScan", mude o tópico para `/scan`
7. Procure por "TF" e adicione

### **Terminal Teleoperação para Mapeamento**

```bash
source /opt/ros/jazzy/setup.bash
source ~/ros2_ws/install/setup.bash
ros2 run turtlebot3_teleop teleop_keyboard
```

ou (via Docker)

```bash
docker compose exec ros2docker bash
ros2 run turtlebot3_teleop teleop_keyboard
```

**Mova o robô por toda a área para criar um mapa.**

### **Terminal Verificar o Mapa**

```bash
source /opt/ros/jazzy/setup.bash
source ~/ros2_ws/install/setup.bash
ros2 topic echo /map | head -30
```

ou (via Docker)

```bash
docker compose exec ros2docker bash
ros2 topic echo /map | head -30
```

Se `width` e `height` forem > 0, o mapa foi criado!

### **Terminal Salvar Mapa**

```bash
source /opt/ros/jazzy/setup.bash
source ~/ros2_ws/install/setup.bash
ros2 service call /slam_toolbox/save_map slam_toolbox/srv/SaveMap "{name: {data: '/home/maps/meu_mapa'}}"
```

ou (via Docker)

```bash
docker compose exec ros2docker bash
ros2 service call /slam_toolbox/save_map 
slam_toolbox/srv/SaveMap "{name: {data: '/home/maps/meu_mapa'}}"
```

### **Terminal Verificar Arquivo**

```bash
ls -la /home/maps/meu_mapa*
cat /home/maps/meu_mapa.yaml

ls -la ~/ros2_jazzy_ws/maps/
cat /home/maps/meu_mapa.yaml
```
### **Terminal Navegação com Nav2**
```bash
xhost +local:root
docker compose exec ros2docker bash
ros2 launch turtlebot3_navigation2 navigation2.launch.py use_sim_time:=True map:=/home/maps/meu_mapa.yaml
```

### **Resetando o ROS2**
Inclua esta linha no final do seu arquivo .bashrc
```bash
alias ros-kill="pkill -9 ruby && pkill -9 gzserver && pkill -9 gzclient && ros2 daemon stop"
```
Para resetar apenas a Física (Sem fechar o programa) utilize outro teminal e execute:
```bash
ros2 service call /reset_simulation std_srvs/srv/Empty {}
```
