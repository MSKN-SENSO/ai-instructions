# Stan Projektu: {{NAZWA_PROJEKTU}}
# Ostatnia aktualizacja: {{DATA_CZAS}} | Sesja: {{NUMER_SESJI}}

> Plik aktualizowany przez `/session-end` na końcu każdej sesji.
> To jest jedyne źródło prawdy o aktualnym stanie projektu.

---

## Aktualny Status

```
Faza:       {{inicjalizacja / development / testowanie / produkcja}}
Priorytet:  {{co jest teraz najważniejsze}}
Blokery:    {{co blokuje postęp, lub "brak"}}
```

---

## Ostatnio Zrobione (z ostatniej sesji)

*(wypełniane przez /session-end)*

---

## W Toku (niezakończone)

*(wypełniane przez /session-end)*

---

## Następne Zadania (priorytetyzowane)

1. {{zadanie 1 — najważniejsze}}
2. {{zadanie 2}}
3. {{zadanie 3}}

---

## Znane Problemy

| Problem | Priorytet | Status | Notatka |
|---------|-----------|--------|---------|
| *(brak)* | | | |

---

## Konfiguracja Środowiska

```bash
# Aktywacja workspace (wklej do ~/.bashrc lub uruchamiaj ręcznie)
source /opt/ros/jazzy/setup.bash
source ~/ros2_ws/install/setup.bash
export ROS_DOMAIN_ID={{ID}}
```

---

## Historia Sesji

| Sesja | Data | Cel | Wynik |
|-------|------|-----|-------|
| 001 | {{DATA}} | Inicjalizacja projektu | ✓ |

Szczegółowe logi: `docs/sessions/`

---

*Template V5.1 | Wzorzec: InfiAgent file-centric state*
