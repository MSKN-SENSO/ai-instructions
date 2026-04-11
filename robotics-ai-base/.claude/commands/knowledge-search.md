# /knowledge-search — Szukaj w Bazie Wiedzy

Użycie: `/knowledge-search <słowo_kluczowe_lub_fraza>`

## Protokół Wyszukiwania

### Krok 1: Przeczytaj Indeks
Przeczytaj `docs/knowledge/_INDEX.md`. Znajdź wpisy zawierające szukane słowo kluczowe.

### Krok 2: Przeczytaj TOC
Jeśli indeks nie dał wyników, przejrzyj `docs/knowledge/_TOC.md` według kategorii.

### Krok 3: Przeszukaj Pliki
Jeśli znaleziono potencjalnie relevantne pliki — przeczytaj je.

> **WAŻNE**: Czytaj pliki bezpośrednio — nie polegaj na pamięci z kontekstu rozmowy.

### Krok 4: Sprawdź problems-solved
Zawsze sprawdź `docs/knowledge/problems-solved/` czy podobny problem był już rozwiązany.

### Krok 5: Podaj Wyniki
Format odpowiedzi:
```
Wyniki wyszukiwania dla: "{{fraza}}"

Znaleziono N wpisów:
1. [DATA] {{Temat}} → docs/knowledge/{{ścieżka}}
   Streszczenie: {{jedno zdanie}}

2. ...

Czy któryś z tych wyników jest relevantny?
```

Jeśli brak wyników:
```
Brak wyników dla: "{{fraza}}"
Sprawdziłem: _INDEX.md, _TOC.md, problems-solved/
Sugestia: To może być nowa wiedza — po rozwiązaniu użyj /knowledge-add
```

---
*Wzorzec: InfiAgent (external knowledge retrieval) + Verify Everything (czytaj pliki, nie pamięć)*
