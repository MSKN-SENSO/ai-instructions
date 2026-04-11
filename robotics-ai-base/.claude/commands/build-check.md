# /build-check — Sprawdź Build / Kompilację

Użycie: `/build-check [--package=nazwa_pakietu]`

## Protokół Build Check

### Krok 1: Sprawdź Środowisko
```bash
echo $ROS_DISTRO
echo $AMENT_PREFIX_PATH | head -c 100
```

### Krok 2: Build (ROS2)
```bash
cd ~/ros2_ws

# Buduj wszystko (lub tylko wskazany pakiet)
colcon build --symlink-install \
  {{--packages-select PACKAGE_NAME jeśli podano}}

# Sprawdź wyniki
echo "Exit code: $?"
```

Lub dla CMake (embedded/Python):
```bash
# CMake
mkdir -p build && cd build
cmake .. -DCMAKE_BUILD_TYPE=Debug
make -j$(nproc) 2>&1 | tail -30

# Python
python -m py_compile {{plik.py}} && echo "OK" || echo "BŁĄD"
```

### Krok 3: Analiza Błędów
Jeśli build się nie powiódł:
- Wyświetl ostatnie 50 linii błędów
- Zidentyfikuj typ błędu (brakująca zależność / błąd kompilatora / linking)
- Zaproponuj rozwiązanie

Typowe błędy:
```
"Could not find package X"
→ rosdep install --from-paths src --ignore-src -r
→ lub: sudo apt install ros-jazzy-X

"undefined reference to"
→ Sprawdź CMakeLists.txt target_link_libraries()

"No module named X"
→ pip install X (w aktywnym venv)
```

### Krok 4: Weryfikacja Po Build
```bash
source ~/ros2_ws/install/setup.bash

# Sprawdź czy pakiet jest dostępny
ros2 pkg list | grep {{pakiet}}

# Sprawdź czy node można uruchomić
ros2 run {{pakiet}} {{node}} --help 2>&1 | head -10
```

### Krok 5: Jeśli Build Się Powiódł
"Build PASS. Pakiet `{{pakiet}}` gotowy."
Opcjonalnie: `/note --typ=etap --tytul="Build {{pakiet}} PASS"`

---
*Zasada ARM64 FIRST: Upewnij się że build działa na target architekturze*
