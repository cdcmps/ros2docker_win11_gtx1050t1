# Guia Completo: Testar SLAM e Nav2 com TurtleBot3

## 🗺️ Parte 1: Testar SLAM Toolbox

SLAM (Simultaneous Localization and Mapping) permite que o robô mapeie o ambiente enquanto se localiza.

---

### **1.1 Iniciar Gazebo com TurtleBot3**

Terminal 1:
```bash
source /opt/ros/jazzy/setup.bash
source ~/ros2_ws/install/setup.bash
ros2 launch turtlebot3_gazebo turtlebot3_world.launch.py
```

---

### **1.2 Iniciar SLAM Toolbox**

Terminal 2:
```bash
source /opt/ros/jazzy/setup.bash
source ~/ros2_ws/install/setup.bash
ros2 launch slam_toolbox online_async.launch.py slam_params_file:=/opt/ros/jazzy/share/slam_toolbox/config/mapper_params_online_async.yaml
```

Se o arquivo não existir, tente:
```bash
ros2 launch slam_toolbox online_async.launch.py
```

---

### **1.3 Iniciar RViz para Visualizar o Mapa**

Terminal 3:
```bash
source /opt/ros/jazzy/setup.bash
source ~/ros2_ws/install/setup.bash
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

---

### **1.4 Controlar o Robô para Mapear**

Terminal 4:
```bash
source /opt/ros/jazzy/setup.bash
source ~/ros2_ws/install/setup.bash
ros2 run turtlebot3_teleop teleop_keyboard
```

Use as teclas para mover o robô e mapear o ambiente:
- `i` - Frente
- `j` - Girar esquerda
- `l` - Girar direita
- `u`, `o` - Movimento diagonal
- `k` - Parar
- `space` - Parar

Conforme o robô se move, o mapa será construído no RViz.

---

### **1.5 Salvar o Mapa**

Terminal 5:
```bash
source /opt/ros/jazzy/setup.bash
source ~/ros2_ws/install/setup.bash
ros2 service call /slam_toolbox/save_map slam_toolbox/srv/SaveMap "{name: {data: '/home/ros/my_map'}}"
```

Isso salvará o mapa em `/home/ros/my_map.pgm` e `/home/ros/my_map.yaml`.

---

## 🧭 Parte 2: Testar Nav2 (Navegação Autônoma)

Nav2 permite que o robô navegue autonomamente para um ponto de destino.

---

### **2.1 Pré-requisito: Ter um Mapa**

Você pode usar o mapa criado com SLAM ou usar o mapa padrão do Gazebo:

```bash
ls /opt/ros/jazzy/share/turtlebot3_navigation2/maps/
```

---

### **2.2 Iniciar Gazebo**

Terminal 1:
```bash
source /opt/ros/jazzy/setup.bash
source ~/ros2_ws/install/setup.bash
ros2 launch turtlebot3_gazebo turtlebot3_world.launch.py
```

---

### **2.3 Iniciar Nav2**

Terminal 2:
```bash
source /opt/ros/jazzy/setup.bash
source ~/ros2_ws/install/setup.bash
ros2 launch nav2_bringup bringup_launch.py use_sim_time:=true map:=/opt/ros/jazzy/share/turtlebot3_navigation2/maps/map.yaml
```

Se esse arquivo não existir, tente:
```bash
ros2 launch nav2_bringup bringup_launch.py use_sim_time:=true
```

---

### **2.4 Iniciar RViz para Nav2**

Terminal 3:
```bash
source /opt/ros/jazzy/setup.bash
source ~/ros2_ws/install/setup.bash
rviz2 -d /opt/ros/jazzy/share/nav2_bringup/rviz/nav2_default_view.rviz
```

---

### **2.5 Definir Posição Inicial (2D Pose Estimate)**

No RViz:
1. Clique em "2D Pose Estimate" (botão superior)
2. Clique no mapa onde o robô está
3. Arraste para indicar a direção que o robô está apontando

---

### **2.6 Enviar Meta de Navegação (Nav2 Goal)**

No RViz:
1. Clique em "Nav2 Goal" (botão superior)
2. Clique no ponto do mapa onde você quer que o robô vá
3. Arraste para indicar a orientação desejada

O robô começará a se mover autonomamente para o ponto!

---

### **2.7 Cancelar Navegação**

Se quiser parar a navegação:
```bash
ros2 action cancel_goal /navigate_to_pose
```

---

## 🔄 Teste Completo: SLAM + Nav2

### **Fluxo Completo:**

1. **Terminal 1:** Iniciar Gazebo
   ```bash
   ros2 launch turtlebot3_gazebo turtlebot3_world.launch.py
   ```

2. **Terminal 2:** Iniciar SLAM
   ```bash
   ros2 launch slam_toolbox online_async.launch.py
   ```

3. **Terminal 3:** Iniciar RViz
   ```bash
   rviz2
   ```

4. **Terminal 4:** Controlar robô (mapear)
   ```bash
   ros2 run turtlebot3_teleop teleop_keyboard
   ```

5. **Depois de mapear, salvar o mapa:**
   ```bash
   ros2 service call /slam_toolbox/save_map slam_toolbox/srv/SaveMap "{name: {data: '/home/ros/my_map'}}"
   ```

6. **Terminal 5:** Iniciar Nav2 com o mapa salvo
   ```bash
   ros2 launch nav2_bringup bringup_launch.py use_sim_time:=true map:=/home/ros/my_map.yaml
   ```

7. **No RViz:** 
   - Definir posição inicial com "2D Pose Estimate"
   - Enviar meta com "Nav2 Goal"

---

## 🐛 Troubleshooting

### **SLAM não inicia:**

```bash
ros2 pkg list | grep slam
```

Se não aparecer, instale:
```bash
sudo apt install ros-jazzy-slam-toolbox
```

### **Nav2 não inicia:**

```bash
ros2 pkg list | grep nav2
```

Se não aparecer, instale:
```bash
sudo apt install ros-jazzy-navigation2 ros-jazzy-nav2-bringup
```

### **RViz não mostra o mapa:**

1. Verifique se o tópico `/map` existe:
   ```bash
   ros2 topic echo /map
   ```

2. Se não existir, SLAM não está publicando. Verifique se está rodando:
   ```bash
   ros2 node list | grep slam
   ```

### **Robô não se move em Nav2:**

1. Verifique se a posição inicial foi definida
2. Verifique se o mapa foi carregado
3. Verifique se `/cmd_vel` está sendo publicado:
   ```bash
   ros2 topic echo /cmd_vel
   ```

---

## 📊 Verificar Tópicos Importantes

```bash
# SLAM
ros2 topic echo /map              # Mapa
ros2 topic echo /scan             # Laser scan
ros2 topic echo /odom             # Odometria

# Nav2
ros2 topic echo /cmd_vel          # Comando de velocidade
ros2 topic echo /tf               # Transformações
ros2 topic echo /amcl_pose        # Posição estimada
```

---

## 🎯 Próximos Passos

1. **Teste SLAM** - Mapeie o ambiente e salve o mapa
2. **Teste Nav2** - Use o mapa para navegação autônoma
3. **Combine ambos** - Use SLAM para mapear e Nav2 para navegar
4. **Experimente parâmetros** - Ajuste velocidade, tolerância, etc.

---

## 📚 Documentação Oficial

- SLAM Toolbox: https://github.com/SteveMacenski/slam_toolbox
- Nav2: https://navigation.ros.org/
- TurtleBot3: https://emanual.robotis.com/docs/en/platform/turtlebot3/

---

## 💡 Dicas

1. **Use headless mode** se o Gazebo ficar lento:
   ```bash
   ros2 launch turtlebot3_gazebo turtlebot3_world.launch.py headless:=true
   ```

2. **Aumente a velocidade** do robô para mapear mais rápido:
   ```bash
   ros2 topic pub --rate 10 /cmd_vel geometry_msgs/msg/TwistStamped "header: {stamp: {sec: 0}, frame_id: 'base_link'}
   linear: {x: 0.5, y: 0.0, z: 0.0}
   angular: {x: 0.0, y: 0.0, z: 0.0}"
   ```

3. **Visualize o grafo TF** em RViz para entender as transformações
