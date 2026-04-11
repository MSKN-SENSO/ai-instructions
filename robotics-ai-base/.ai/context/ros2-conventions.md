# Konwencje ROS2 dla Projektu

> Plik kontekstowy — wczytaj gdy pracujesz nad kodem ROS2.
> Konwencje obowiązujące w tym projekcie.

---

## Wersja i Środowisko

```
ROS2 Distro: Jazzy (Ubuntu 24.04)
C++:         C++17
Python:      3.12
Build:       colcon + ament_cmake / ament_python
```

**REGUŁA**: Nigdy nie używaj API sprzed Jazzy. Sprawdź changelog jeśli nie jesteś pewny.

---

## Konwencje Nazewnictwa

```
Node name:     snake_case   → amr_navigation_node
Topic:         /snake/case  → /amr/uwb_distance
Service:       /snake/case  → /amr/set_goal
Action:        /snake/case  → /amr/navigate_to_pose
Package:       snake_case   → amr_navigation
Namespace:     snake_case   → /amr
```

---

## Struktura Pakietu (Standard)

```
amr_package/
├── package.xml
├── CMakeLists.txt
├── include/amr_package/
│   └── node_name.hpp
├── src/
│   └── node_name.cpp
├── launch/
│   └── node_name.launch.py
├── config/
│   └── params.yaml
├── msg/          ← custom messages
├── srv/          ← custom services
└── test/
```

---

## QoS Profiles (Wybrane)

```cpp
// Sensor data (real-time, może gubić)
auto qos_sensor = rclcpp::SensorDataQoS();

// System-critical (niezawodne, kolejkowane)
auto qos_reliable = rclcpp::QoS(10).reliable();

// Latched (ostatnia wartość dla nowych subskrybentów)
auto qos_latched = rclcpp::QoS(1)
    .reliability(rclcpp::ReliabilityPolicy::Reliable)
    .durability(rclcpp::DurabilityPolicy::TransientLocal);
```

---

## Szablony Kodu

### Node z Timerem
```cpp
class MyNode : public rclcpp::Node {
public:
    MyNode() : Node("my_node") {
        timer_ = create_wall_timer(
            std::chrono::milliseconds(100),
            std::bind(&MyNode::timer_callback, this));
    }
private:
    void timer_callback() { /* ... */ }
    rclcpp::TimerBase::SharedPtr timer_;
};
```

### Launch File (Python)
```python
from launch import LaunchDescription
from launch_ros.actions import Node

def generate_launch_description():
    return LaunchDescription([
        Node(
            package='my_package',
            executable='my_node',
            name='my_node',
            parameters=[{'param': 'value'}],
            remappings=[('/old_topic', '/new_topic')]
        )
    ])
```

---

## Topiki Standardowe AMR

```
/scan              → sensor_msgs/LaserScan     (LiDAR 2D)
/points            → sensor_msgs/PointCloud2   (LiDAR 3D)
/imu/data          → sensor_msgs/Imu           (IMU)
/odom              → nav_msgs/Odometry         (odometria)
/cmd_vel           → geometry_msgs/Twist       (prędkość)
/map               → nav_msgs/OccupancyGrid    (mapa)
/tf                → tf2_msgs/TFMessage        (transformacje)
/amr/uwb/distance  → custom_msgs/UWBDistance   (UWB)
```

---

## Typowe Problemy i Rozwiązania

### TF Tree
```bash
# Wizualizacja drzewa TF
ros2 run tf2_tools view_frames

# Debug transformacji
ros2 run tf2_ros tf2_echo source_frame target_frame
```

### Diagnostics
```bash
# Sprawdź czy node działa
ros2 lifecycle list /node_name

# Sprawdź parametry
ros2 param list /node_name
ros2 param get /node_name param_name
```

---

*Aktualizuj gdy dodajesz nowe konwencje lub odkryjesz ważne wzorce*
