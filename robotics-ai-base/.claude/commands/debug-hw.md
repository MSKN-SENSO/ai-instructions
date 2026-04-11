# /debug-hw — Protokół Debugowania Hardware

Użycie: `/debug-hw --komponent="Nazwa Komponentu" --problem="Opis Problemu"`

## Protokół Debugowania Hardware

> Zasada: Verify Everything na surowych danych, nie na założeniach AI.
> Zasada: Sprawdź datasheet ZANIM zaproponujesz rozwiązanie.

### Krok 1: Wczytaj Wiedzę o Komponencie
```
/knowledge-search {{komponent}}
```
Czy ten problem był już napotkany?

### Krok 2: Zbierz Surowe Dane (przed diagnozą!)
Zanim zdiagnozujesz — zbierz dane:

```bash
# Dla I2C:
i2cdetect -y {{bus_number}}
i2cdump -y {{bus}} {{address}}

# Dla SPI:
ls /dev/spidev*
dmesg | grep spi

# Dla UART:
ls -la /dev/ttyUSB* /dev/ttyACM* /dev/ttyS*
dmesg | grep tty

# Dla GPIO:
gpio readall  # jeśli wiringpi
gpioinfo      # jeśli libgpiod

# Dla ROS2:
ros2 topic list
ros2 topic echo /{{topic}} --once
ros2 node list
ros2 doctor
```

### Krok 3: Sprawdź Datasheet
**ZANIM zaproponujesz rozwiązanie** — potwierdź:
- Napięcia zasilania i logiki
- Pull-up/pull-down wymagania
- Timing requirements
- Domyślne adresy I2C / CS SPI

Pytam: "Czy masz link do datasheeta dla {{komponent}}?"

### Krok 4: Diagnoza (bottom-up)
```
Poziom 1: Zasilanie
  → Czy komponent otrzymuje właściwe napięcie?
  → Zmierz multimetrem, nie zakładaj.

Poziom 2: Połączenia fizyczne
  → Czy przewody są dobrze podłączone?
  → Czy pinout jest zgodny z datasheet?

Poziom 3: Interfejs komunikacyjny
  → Czy interfejs (I2C/SPI/UART) jest aktywny w OS?
  → Czy adres/prędkość są poprawne?

Poziom 4: Software
  → Czy sterownik/biblioteka jest zainstalowana?
  → Czy uprawnienia są poprawne?

Poziom 5: Konfiguracja
  → Czy parametry konfiguracyjne są zgodne z datasheet?
```

### Krok 5: Zaloguj Rozwiązanie
Po rozwiązaniu: `/note --typ=bledy --tytul="{{komponent}}: {{opis problemu}}"`

---
*Zasada: Verify Everything (LLMs-aren't-Scientists) + Hierarchia Zaufania Źródeł (V5)*
