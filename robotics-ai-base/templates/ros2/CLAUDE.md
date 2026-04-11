# CLAUDE.md — Szablon ROS2 Package
# Projekt: {{NAZWA_PROJEKTU}} | ROS2 Jazzy | {{DATA}}

## Konfiguracja Projektu

```yaml
ros_workspace: ~/ros2_ws
package_name: {{NAZWA_PAKIETU}}
target_machine: {{jetson | rpi5 | pc}}
target_arch: {{arm64 | amd64}}
ros_domain_id: {{0-232}}
```

## CRISPY RULES — ROS2

1. **JAZZY FIRST** — Tylko ROS2 Jazzy + Ubuntu 24.04
2. **ARM64 FIRST** — Sprawdź dostępność pakietów na arm64
3. **SCIF MANDATORY** — Każdy kod z nagłówkiem SCIF
4. **NO DEPRECATED** — Tylko `rclcpp`/`rclpy`, nie ROS1 API
5. **QoS EXPLICIT** — Zawsze deklaruj QoS Profile jawnie

## Pakiety w Workspace

| Pakiet | Opis | Typ Node |
|--------|------|----------|
| {{pkg_name}} | {{opis}} | rclcpp / rclpy |

## Główne Topiki

| Topic | Typ | Publisher | Subscriber |
|-------|-----|-----------|------------|
| /{{topic}} | {{msg_type}} | {{node}} | {{node}} |

## Launch

```bash
# Uruchomienie systemu
ros2 launch {{pkg}} {{launch_file}}.launch.py

# Uruchomienie pojedynczego node'a
ros2 run {{pkg}} {{node}}
```

## Często Używane Komendy

```bash
# Build
cd ~/ros2_ws && colcon build --symlink-install --packages-select {{pkg}}
source install/setup.bash

# Debug
ros2 topic list
ros2 topic echo /{{topic}}
ros2 node info /{{node}}
ros2 doctor
```

---
*Inherit from: robotics-ai-base CLAUDE.md (pełna wersja)*
