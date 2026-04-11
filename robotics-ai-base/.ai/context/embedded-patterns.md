# Wzorce Embedded dla Projektu

> Plik kontekstowy — wczytaj gdy pracujesz nad kodem embedded (STM32/ESP32/Arduino).

---

## Zasady Bezpieczeństwa Embedded

### ZAWSZE w kodzie safety-critical
```c
// 1. Watchdog Timer
IWDG_Init(IWDG_Prescaler_256, 4095);  // ~32s timeout
// Refresh w pętli głównej: IWDG_ReloadCounter();

// 2. Timeout na komunikację
#define COMMS_TIMEOUT_MS 1000
uint32_t last_comms = HAL_GetTick();
if (HAL_GetTick() - last_comms > COMMS_TIMEOUT_MS) {
    enter_safe_mode();
}

// 3. Stack canary (GCC)
// -fstack-protector-strong w CMakeLists.txt
```

### Sprawdzenia Hardware PRZED programowaniem
```
□ Napięcie zasilania VCC verified (multimetr)
□ Poziomy logiki zgodne (3.3V vs 5V)
□ Pull-up/pull-down rezystory obecne (I2C: 4.7kΩ)
□ Bypass caps przy VCC (100nF ceramiczny blisko IC)
□ Ground loops brak (jednopunktowe uziemienie)
```

---

## STM32 — Wzorce

### Inicjalizacja Peryferiów (HAL)
```c
// I2C
HAL_I2C_Init(&hi2c1);
// Test połączenia:
if (HAL_I2C_IsDeviceReady(&hi2c1, DEVICE_ADDR << 1, 3, 100) != HAL_OK) {
    Error_Handler();
}

// SPI
HAL_SPI_Init(&hspi1);
// CS manual:
HAL_GPIO_WritePin(CS_GPIO_Port, CS_Pin, GPIO_PIN_RESET);
HAL_SPI_Transmit(&hspi1, data, size, 100);
HAL_GPIO_WritePin(CS_GPIO_Port, CS_Pin, GPIO_PIN_SET);

// UART DMA (dla ciągłych danych)
HAL_UART_Receive_DMA(&huart1, rx_buf, RX_BUF_SIZE);
```

### FreeRTOS (STM32)
```c
// Task z priorytetem
osThreadId_t myTaskHandle;
const osThreadAttr_t myTask_attributes = {
    .name = "myTask",
    .stack_size = 256 * 4,
    .priority = (osPriority_t) osPriorityNormal,
};
myTaskHandle = osThreadNew(MyTask, NULL, &myTask_attributes);

// Mutex
osMutexId_t myMutex = osMutexNew(NULL);
osMutexAcquire(myMutex, osWaitForever);
// critical section
osMutexRelease(myMutex);
```

---

## ESP32 — Wzorce

### WiFi + MQTT (dla ROS2 bridge)
```cpp
#include <WiFi.h>
#include <PubSubClient.h>

WiFiClient espClient;
PubSubClient mqtt(espClient);

void setup() {
    WiFi.begin(SSID, PASSWORD);
    while (WiFi.status() != WL_CONNECTED) delay(500);
    mqtt.setServer(MQTT_BROKER, 1883);
    mqtt.setCallback(on_message);
}
```

### FreeRTOS na ESP32
```cpp
// Core pinning (dla realtime)
xTaskCreatePinnedToCore(
    myTask,     // funkcja
    "myTask",   // nazwa
    4096,       // stack
    NULL,       // parametry
    1,          // priorytet
    NULL,       // uchwyt
    1           // core 1 (core 0 = WiFi/BT)
);
```

---

## Protokoły Komunikacyjne

### I2C — Typowe Problemy
```
Problem: Brak ACK (NACK)
→ Sprawdź: adres (7-bit vs 8-bit?), pull-upy, napięcia logiki

Problem: Clock stretching timeout
→ Zwiększ timeout w HAL lub wyłącz clock stretching

Problem: Bus stuck
→ Manually toggle SCL 9 razy, potem reset
```

### SPI — Typowe Problemy
```
Problem: Brak odpowiedzi
→ Sprawdź: CPOL/CPHA (mode 0/1/2/3), prędkość (zacznij od 1MHz)
→ Sprawdź: CS polarity (active low/high)

Problem: Niepoprawne dane
→ Sprawdź kolejność bitów: MSB first vs LSB first
```

### UART — Typowe Problemy
```
Problem: Garbage data
→ Sprawdź baudrate (obie strony identyczne)
→ Sprawdź poziomy napięć (TTL vs RS-232)

Problem: Buffer overflow
→ Użyj DMA lub zwiększ bufor
```

---

## Narzędzia Debugowania

```bash
# STM32 OpenOCD
openocd -f interface/stlink.cfg -f target/stm32f4x.cfg

# ESP32 monitor
idf.py monitor
# lub: python -m serial.tools.miniterm /dev/ttyUSB0 115200

# Logic Analyzer (Sigrok)
sigrok-cli -d fx2lafw --config samplerate=1MHz --channels D0,D1,D2,D3 \
  --time 1s -o capture.sr
```

---

*Weryfikuj zawsze z datasheetem komponentu — te wzorce są punktem startowym*
