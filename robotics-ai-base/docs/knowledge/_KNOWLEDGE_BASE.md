# Baza Wiedzy Projektu — Skompilowana Wiedza
# Projekt: {{NAZWA_PROJEKTU}} | Wersja: 1.0 | Data: {{DATA}}

> **Przeznaczenie**: Centralne miejsce skompilowanej, zweryfikowanej wiedzy projektu.
> Nie duplikuj tu zawartości innych plików — tylko podsumowania + linki.
> Aktualizuj gdy wiedza z konkretnego pliku staje się "fundamentalna" dla projektu.

---

## 1. Środowisko i Narzędzia

### Wersje i Konfiguracja
```
ROS2:       {{np. Jazzy (ROS2 version 0.11.x)}}
OS:         {{np. Ubuntu 24.04 LTS (Noble)}}
Python:     {{np. 3.12}}
C++:        {{np. C++17}}
CMake:      {{np. 3.22+}}
```

### Workspace
```bash
# Workspace ROS2
{{/home/user/ros2_ws}}

# Aktywacja środowiska
source /opt/ros/jazzy/setup.bash
source ~/ros2_ws/install/setup.bash
```

---

## 2. Hardware — Podsumowanie

*(wypełnij po skonfigurowaniu hardware)*

### Mapa Połączeń
```
Komponent → Interface → Adres/Port → Status
{{np. UWB DW3000 → SPI0 → CE0 → ✓ działa}}
```

---

## 3. Kluczowe Pakiety ROS2

*(wypełnij po dodaniu pakietów)*

| Pakiet | Rola | Node | Topic/Service |
|--------|------|------|---------------|
| *(brak)* | | | |

---

## 4. Znane Problemy i Obejścia

> Append-only. Każdy wpis = problem który warto pamiętać.

*(brak wpisów — dodaj pierwszy problem po napotkaniu)*

---

## 5. Decyzje Architektoniczne (Skrót)

> Pełne ADR w `docs/knowledge/architecture/`. Tu tylko esencja.

*(brak decyzji — dodaj pierwszą decyzję architektoniczną)*

---

## 6. Testy i Weryfikacja

### Procedura Uruchomienia Systemu
*(wypełnij po określeniu procedury startowej)*

```bash
# Start systemu:
{{komenda}}

# Test komponentu X:
{{komenda}}

# Sprawdzenie topicw:
ros2 topic list
ros2 topic echo /{{topic_name}}
```

### Kryteria Akceptacji
*(wypełnij gdy system jest testowany)*

---

## 7. Linki do Szczegółowej Wiedzy

*(aktualizuj automatycznie przez /knowledge-add)*

| Temat | Plik | Data |
|-------|------|------|
| *(brak)* | | |

---

*Zaktualizuj tę bazę gdy projekt osiągnie stabilność.*
*Komenda: `/knowledge-add --update-base`*
