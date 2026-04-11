# /ros2-check — Weryfikacja Środowiska ROS2

Użycie: `/ros2-check [--full]`

## Protokół Weryfikacji ROS2

### Sprawdzenie Podstawowe
```bash
# Wersja ROS2
echo $ROS_DISTRO
ros2 --version

# Workspace
echo $AMENT_PREFIX_PATH | tr ':' '\n' | head -5

# Aktywne node'y
ros2 node list

# Aktywne topiki
ros2 topic list

# Status systemu
ros2 doctor
```

### Sprawdzenie Środowiska (--full)
```bash
# Zmienne środowiskowe
printenv | grep ROS
printenv | grep AMENT
printenv | grep COLCON

# Zainstalowane pakiety
ros2 pkg list | grep {{projekt}}

# Build workspace
cd ~/ros2_ws && colcon build --dry-run 2>&1 | head -20

# Zależności
rosdep check --from-paths src --ignore-src 2>&1
```

### Weryfikacja Hardware-Specific
Jeśli projekt ma sensory — sprawdź ich tematy:
```bash
# LiDAR
ros2 topic echo /scan --once 2>/dev/null || echo "Brak /scan"
ros2 topic echo /points --once 2>/dev/null || echo "Brak /points"

# IMU
ros2 topic echo /imu --once 2>/dev/null || echo "Brak /imu"
ros2 topic echo /imu/data --once 2>/dev/null || echo "Brak /imu/data"

# Odometria
ros2 topic echo /odom --once 2>/dev/null || echo "Brak /odom"

# TF
ros2 run tf2_tools view_frames 2>/dev/null
```

### Raport
```
ROS2 Status:
  Distro: {{ROS_DISTRO}} (oczekiwane: jazzy)
  Workspace: {{status}}
  Node'y aktywne: {{N}}
  Topiki aktywne: {{N}}
  Problemy: {{lista lub "brak"}}
```

### Typowe Problemy
- `command not found: ros2` → `source /opt/ros/jazzy/setup.bash`
- Brak workspace → `source ~/ros2_ws/install/setup.bash`
- Brak pakietu → `cd ~/ros2_ws && colcon build --packages-select {{pkg}}`

---
*Zasada JAZZY FIRST: Zawsze weryfikuj że używamy ROS2 Jazzy*
