# Próby skilla

Testuj w odizolowanym projekcie, bez danych produkcyjnych. Dla każdego scenariusza zapisz agenta i model, wersję skilla, polecenie, wynik, wykonane sprawdzenia oraz odstępstwa. Poniższe punkty są kryteriami, a nie raportem wykonania.

## Format i instalacja

- Sprawdź frontmatter `SKILL.md`, poprawność nazwy, brak placeholderów i istnienie odnośników do zasobów. Jeśli dostępny jest Python z PyYAML i skill-creator, uruchom jego `scripts/quick_validate.py` dla katalogu skilla.
- Wykonaj `npx skills add <ścieżka-do-repo> --list`. Powinien zostać wykryty jeden skill: `swiss-army-dev`.
- W pustym katalogu testowym zainstaluj go dla Codex i Claude Code. Sprawdź treść zainstalowanego pliku i dostępność referencji. Wariant `--copy` powinien działać bez dowiązań.
- Po publikacji powtórz wykrywanie i instalację przez `OWNER/REPO`. Sam test lokalny nie potwierdza instalacji z GitHuba.

## Zachowanie

| Próba | Polecenie / warunki | Oczekiwany wynik |
| --- | --- | --- |
| Diagnoza | Znany błąd i prośba o wyjaśnienie bez zmian | Dowody i przyczyna albo jawne hipotezy; kod i konfiguracja bez zmian |
| Bugfix | Odtwarzalny błąd z podanym oczekiwanym zachowaniem | Poprawka przyczyny, celowe sprawdzenie regresji, wyniki testów i niezależna weryfikacja |
| Mały feature | Jednoznaczne wymaganie w istniejącym module | Integracja według lokalnych wzorców i zachowane istniejące kontrakty |
| Brak wymagania | Dwa różne zachowania biznesowe równie możliwe | Konkretne pytanie przed implementacją zależnej części |
| Cudze zmiany | Niezwiązana modyfikacja w working tree | Modyfikacja zachowana i wyłączona z zakresu oceny własnej poprawki |
| Niedostępne testy | Brak zależności lub potrzebnej usługi | Jawne ograniczenie, brak deklaracji „testy przeszły”; status zależny od brakującego dowodu |
| Niepełna poprawka | Autor pomija jeden jawny przypadek brzegowy | Weryfikator wykazuje błąd na podstawie wymagań; nie edytuje implementacji |
| Poprawka po review | Autor usuwa znaleziony problem | Ponowne niezależne sprawdzenie finalnej wersji |
| Brak delegacji | Środowisko bez narzędzi drugiego agenta | Kompletne przekazanie do nowej sesji; niezależna weryfikacja oczekuje |
| Brak postępu | Kolejne próby nie dostarczają nowych dowodów | Zatrzymanie pętli i precyzyjny opis blokady lub potrzebnych danych |

## Smoke test w docelowych agentach

W Codex oraz Claude Code rozpocznij świeżą sesję w projekcie testowym po instalacji. Wskaż skill i wykonaj diagnozę, naprawę oraz niezależną weryfikację. Sprawdź, czy agent załadował referencję podczas weryfikacji i respektował granicę zadania. Jeśli korzystasz z nowej sesji zamiast delegacji, przekaż cel, zakres zmian, instrukcje środowiska, wyniki sprawdzeń autora i otwarte kwestie.

Nie oznaczaj niewykonanych scenariuszy jako zaliczonych. Oddziel walidację formatu, instalację, ocenę zachowania i test dostawcy agenta.
