# CLAUDE.md — Szablon ESP32 Project
# Projekt: {{NAZWA_PROJEKTU}} | ESP32 | {{DATA}}

## Konfiguracja

```yaml
mcu: {{ESP32 | ESP32-S3 | ESP32-C3}}
framework: {{Arduino | ESP-IDF}}
flash: {{4M | 8M | 16M}}
connectivity: {{WiFi | BLE | WiFi+BLE}}
```

## CRISPY RULES — ESP32

1. **CORE PINNING** — Realtime tasks on Core 1, WiFi/BT on Core 0
2. **WATCHDOG** — esp_task_wdt_add() dla każdego tasku
3. **VOLTAGE CHECK** — GPIO max 3.3V (nie 5V tolerant!)
4. **HEAP MONITOR** — esp_get_free_heap_size() w logach
5. **SCIF MANDATORY** — Każdy kod z nagłówkiem SCIF

## Połączenia

| GPIO | Funkcja | Urządzenie | Uwagi |
|------|---------|------------|-------|
| GPIO21 | SDA (I2C) | {{urządzenie}} | 4.7kΩ pull-up |
| GPIO22 | SCL (I2C) | {{urządzenie}} | 4.7kΩ pull-up |

## Build & Flash

```bash
# Arduino CLI
arduino-cli compile --fqbn esp32:esp32:esp32 .
arduino-cli upload --fqbn esp32:esp32:esp32 --port /dev/ttyUSB0 .

# ESP-IDF
idf.py build
idf.py -p /dev/ttyUSB0 flash monitor
```
