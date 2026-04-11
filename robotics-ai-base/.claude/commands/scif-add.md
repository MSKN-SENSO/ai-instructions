# /scif-add — Wstaw Kod z SCIF Formatem

Użycie: `/scif-add --plik="ścieżka" --akcja=ADD|REPLACE|REMOVE|REFACTOR --opis="opis"`

## SCIF — Structured Code Insertion Format

Każdy wstawiany lub modyfikowany kod musi być opatrzony nagłówkiem SCIF.

### Krok 1: Wygeneruj Nagłówek SCIF
```
// SCIF: {{AKCJA}} | Plik: {{ŚCIEŻKA}} | Linia: {{OD}}-{{DO}}
// Powód: {{uzasadnienie zmiany}}
// Zależności: {{inne pliki wymagające zmiany, lub "brak"}}
```

### Krok 2: Przeczytaj Plik Docelowy
Przeczytaj aktualną zawartość pliku (lub relevantną sekcję jeśli duży plik).
Zrozum kontekst ZANIM dodasz kod.

### Krok 3: Zaproponuj Zmianę
Format propozycji:
```
SCIF: {{AKCJA}} | Plik: {{ścieżka}} | Linia: {{N}}-{{M}}
Powód: {{uzasadnienie}}
Zależności: {{lista lub "brak"}}

---PRZED---
{{stary kod jeśli REPLACE/REMOVE}}

---PO---
{{nowy kod}}
```

### Krok 4: Sprawdź Zależności
Jeśli SCIF wskazuje zależności — zaktualizuj je też (z własnymi nagłówkami SCIF).

### Przykłady

#### ADD — Nowa Funkcja
```cpp
// SCIF: ADD | Plik: src/uwb_driver/src/uwb_node.cpp | Linia: 89-115
// Powód: Dodanie obsługi callbacku dla ramek UWB z interfejsu SPI
// Zależności: include/uwb_driver/uwb_types.hpp (dodać UWBFrame struct)
void UWBNode::spi_callback(const std::vector<uint8_t>& raw_data) {
    UWBFrame frame = parse_uwb_frame(raw_data);
    publish_uwb_measurement(frame);
}
```

#### REPLACE — Modyfikacja
```python
# SCIF: REPLACE | Plik: scripts/imu_processor.py | Linia: 45-52
# Powód: Zmiana filtru Kalmana na Madgwick dla lepszej wydajności na ARM64
# Zależności: requirements.txt (dodać ahrs==0.3.1)

# PRZED:
def update_filter(self, accel, gyro):
    return self.kalman.update(accel, gyro)

# PO:
def update_filter(self, accel, gyro):
    return self.madgwick.updateIMU(gyro, accel)
```

---
*SCIF jest obowiązkowe w tym projekcie — bez SCIF kod nie jest wstawiany*
