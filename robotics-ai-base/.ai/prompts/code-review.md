# Code Review Prompt — Robotics/Embedded

> Użyj gdy chcesz przeglądu kodu. Adaptowany z przeprogramowani/claude-code-gha.

---

Przeprowadź code review poniższego kodu z perspektywy inżyniera robotyki/embedded.

## Kod do Review
```{{język}}
{{wklej kod}}
```

## Kontekst
- **Platforma**: {{RPi5 / Jetson / STM32 / ESP32}}
- **Framework**: {{ROS2 Jazzy / FreeRTOS / Arduino}}
- **Cel kodu**: {{krótki opis}}

## Kryteria Review

### 1. Bezpieczeństwo i Niezawodność
- [ ] Czy są sprawdzenia granic (buffer overflow, array index)?
- [ ] Czy błędy są obsługiwane?
- [ ] Czy dla embedded: watchdog, timeout, graceful degradation?
- [ ] Czy dla ROS2: QoS, timeout callbacków?

### 2. Poprawność
- [ ] Czy logika jest poprawna?
- [ ] Czy typy danych są właściwe (np. int32 vs uint8)?
- [ ] Czy jednostki są konsekwentne (rad vs deg, m vs mm)?
- [ ] Czy konwersje typów są bezpieczne?

### 3. Wydajność (dla embedded/realtime)
- [ ] Czy nie ma alokacji pamięci w pętli głównej?
- [ ] Czy nie ma blokujących operacji w callbackach?
- [ ] Czy timestamp handling jest poprawny?

### 4. Styl i Utrzymywalność
- [ ] Czy nazwy są opisowe?
- [ ] Czy stałe są wyodrębnione (nie "magic numbers")?
- [ ] Czy SCIF nagłówki są obecne przy zmianach?

## Format Odpowiedzi
Dla każdego znalezionego problemu:
```
Poziom: CRITICAL / WARNING / INFO
Linia: {{N}}
Problem: {{opis}}
Sugestia: {{jak naprawić}}
```

---
*Adaptowany z: przeprogramowani/claude-code-gha/.ai/prompts/code-review.md*
