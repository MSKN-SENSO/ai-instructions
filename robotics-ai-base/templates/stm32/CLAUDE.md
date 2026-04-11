# CLAUDE.md — Szablon STM32 Project
# Projekt: {{NAZWA_PROJEKTU}} | STM32 | {{DATA}}

## Konfiguracja Sprzętowa

```yaml
mcu: {{STM32F4xx | STM32H7xx | STM32G4xx}}
clock: {{168 | 400 | 170}} MHz
flash: {{512K | 1M | 2M}}
ram: {{128K | 512K | 128K}}
debugger: {{ST-Link V2 | J-Link}}
toolchain: arm-none-eabi-gcc
hal: STM32CubeHAL
rtos: {{FreeRTOS | bare-metal}}
```

## CRISPY RULES — STM32

1. **WATCHDOG** — Każdy safety-critical kod ma IWDG
2. **HAL FIRST** — HAL/LL zanim rejestry bezpośrednio
3. **VOLTAGE CHECK** — Zawsze potwierdź napięcia przed połączeniem
4. **DMA FOR UART** — UART ciągły = DMA, nie polling
5. **SCIF MANDATORY** — Każdy kod z nagłówkiem SCIF

## Interfejsy

| Interfejs | Instance | Pins | Urządzenie | Adres/Speed |
|-----------|----------|------|------------|-------------|
| I2C | I2C1 | PB8/PB9 | {{urządzenie}} | {{addr}} @ 400kHz |
| SPI | SPI1 | PA5/PA6/PA7 | {{urządzenie}} | {{CS: PA4}} |
| UART | USART2 | PA2/PA3 | {{urządzenie}} | 115200 8N1 |

## Build

```bash
# CMake + OpenOCD
mkdir build && cd build
cmake .. -DCMAKE_TOOLCHAIN_FILE=../cmake/stm32.cmake
make -j$(nproc)

# Flash
openocd -f interface/stlink.cfg -f target/stm32f4x.cfg \
  -c "program build/firmware.elf verify reset exit"
```

---
*Inherit from: robotics-ai-base CLAUDE.md (pełna wersja)*
