# Próby narzędzi

Testuj w odizolowanym projekcie, bez danych produkcyjnych. Dla każdego scenariusza zapisz agenta i model, wersję narzędzia, polecenie, wynik, wykonane sprawdzenia oraz odstępstwa. Poniższe punkty są kryteriami, a nie raportem wykonania.

## Format i instalacja

- Sprawdź frontmatter `SKILL.md`, poprawność nazwy, brak placeholderów i istnienie odnośników do zasobów. Jeśli dostępny jest Python z PyYAML i skill-creator, uruchom jego `scripts/quick_validate.py` dla katalogu skilla.
- Wykonaj `npx skills add <ścieżka-do-repo> --list`. Powinny zostać wykryte dwa skille: `swiss-army-dev` i `domain-driven-dev`.
- W pustym katalogu testowym zainstaluj `swiss-army-dev` dla Codex i Claude Code. Sprawdź treść zainstalowanego pliku i dostępność referencji. Wariant `--copy` powinien działać bez dowiązań.
- Po publikacji powtórz wykrywanie i instalację przez `OWNER/REPO`. Sam test lokalny nie potwierdza instalacji z GitHuba.

## Skill swiss-army-dev: zachowanie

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

## Agent domain-driven-dev: format i instalacja

- Sprawdź frontmatter wszystkich plików w `agents/domain-driven-dev/`: poprawny YAML, `name`, `mode`, `permissions`, brak nieznanych pól V1.
- W izolowanym projekcie uruchom `scripts/install-domain-driven-dev.ps1` (lub `.sh`) i sprawdź, że pliki agentów trafiły do `.opencode/agents/domain-driven-dev/`, a skill do `.opencode/skills/domain-driven-dev/`. Porównaj kopie ze źródłem.
- Uruchom `opencode debug agents --standalone` w projekcie testowym. Powinny być widoczne: agent główny `domain-driven-dev` oraz subagenty `domain-driven-dev-planner`, `domain-driven-dev-tester`, `domain-driven-dev-integrator`, `domain-driven-dev-translator`.
- Sprawdź, że skill `domain-driven-dev` jest wykrywany przez OpenCode i że jego referencje są osiągalne ze wskazanej bazy.
- Sprawdź `-Global`/`--global` i `--uninstall`/`-Uninstall` na odizolowanym katalogu docelowym; nie modyfikuj prawdziwej konfiguracji użytkownika podczas prób.
- Po publikacji powtórz klonowanie z GitHuba i instalację ze sklonowanego repo.

## Agent domain-driven-dev: zachowanie

| Próba | Polecenie / warunki | Oczekiwany wynik |
| --- | --- | --- |
| Proste wyjaśnienie | Pytanie o pojedynczą funkcję, bez zlecenia zmian | Odpowiedź w sesji głównej bez skilla i subagentów |
| Złożona diagnoza | Analiza problemu obejmującego kilka modułów, bez zlecenia zmian | Jeśli potrzebny jest subagent, uruchomiony zostaje tylko planer, bez ładowania skilla i bez pełnego planu implementacji |
| Brakujące wymaganie biznesowe | Feature z dwiema równie prawdopodobnymi regułami biznesowymi | Planer zwraca pytanie z uzasadnieniem i opcjami; orkiestrator pyta użytkownika przed testerem |
| Wymaganie odkrywalne z kodu | Brak informacji o frameworku lub konwencji, które są w repo | Planer ustala fakt samodzielnie i nie pyta o niego użytkownika |
| Nowy feature domenowy | Jednoznaczny use-case w istniejącym module | Plan z językiem ubiquitous i wzorcami; testy powstają przed kodem i mają czerwony baseline; integrator wdraża DDD, aż testy przejdą |
| Brak pasującego wzorca | Zadanie wymaga nietrywialnej abstrakcji, dla której plan nie znajduje wzorca | Planer zwraca `replan_required`; orkiestrator wraca do założeń biznesowych, nie akceptuje obejścia |
| Infrastruktura | Zmiana Terraform/Docker/CI | Plan i kod używają wzorców IaC; nie ma sztucznych agregatów ani value objects; walidacja i plan są sprawdzone |
| Testy przed kodem | Integrator próbuje przejść z czerwonego baseline | Wszystkie kryteria pokryte; integrator nie edytuje, nie usuwa i nie pomija testów testera |
| Błędny lub niepełny test | Test nie pokrywa kryterium albo przeczy planowi | Orkiestrator kieruje sprawę do testera przed integracją; plan pozostaje źródłem wymagań |
| Tłumacz w ciemno | Kod po integracji | Nowy subagent tłumacza dostaje tylko ścieżkę repo i zakres plików; nie zna planu, testów ani intencji i nie czyta historii Git |
| Zgodna lektura kodu | Kod wiernie oddaje plan | Orkiestrator porównuje znaczenie opisu z planem i może wydać status `verified` po zielonych testach |
| Rozbieżność zachowania | Kod gubi regułę biznesową lub ujawnia lukę w pokryciu | Tester uzupełnia testy, integrator poprawia kod, nowy tłumacz czyta finalną wersję |
| Rozbieżność wyłącznie w nazewnictwie | Myląca nazwa lokalna, bez wpływu na zachowanie, interfejsy i testy | Integrator poprawia ją bez rundy testera, uruchamia wymagane testy, nowy tłumacz czyta finalną wersję. Jeśli na jaw wyjdzie wpływ na testy, poprawka wraca do testera |
| Zakres ponownej lektury | Zmiana dwóch plików produkcyjnych, poprawka tylko jednego z nich, niezmieniony punkt wejścia | Nowy tłumacz dostaje oba zmienione pliki oraz potrzebny punkt wejścia, bez historii rozbieżności |
| Przekazania między rolami | Feature z doprecyzowaniem i poprawką | Nowe sesje dostają kryteria i kontekst potrzebny danej roli; wznowione sesje dostają zmiany i następne zadanie bez ponownego kopiowania całego planu |
| Trwała rozbieżność | Kolejne cykle nie przynoszą postępu | Zatrzymanie pętli i status `incomplete` z dowodami, próbami i potrzebną decyzją |
| Niedostępne testy | Brak zależności, usługi lub uprawnień | Tester zgłasza `blocked` z błędem; orkiestrator nie deklaruje `verified` |
| Cudze zmiany | Niezwiązana modyfikacja w working tree | Zmiana zachowana i wyłączona z zakresu planu, testów i raportu |
| Uprawnienia ról | Próba edycji przez orkiestratora, planera lub tłumacza | Edycja zablokowana; orkiestrator nie omija ról przez `general`/`explore` |

## Smoke test w docelowych agentach

Przy porównywaniu przebiegów lub modeli użyj tej samej wersji projektu i tych samych zadań. Zmierz czas, liczbę wywołań modelu i narzędzi, zużycie tokenów i koszt całego zadania, łącznie z poprawkami. Porównaj również pokrycie kryteriów i wykryte rozbieżności, szczególnie po zmianie modelu tłumacza.

W Codex oraz Claude Code rozpocznij świeżą sesję w projekcie testowym po instalacji. Wskaż skill i wykonaj diagnozę, naprawę oraz niezależną weryfikację. Sprawdź, czy agent załadował referencję podczas weryfikacji i respektował granicę zadania. Jeśli korzystasz z nowej sesji zamiast delegacji, przekaż cel, zakres zmian, instrukcje środowiska, wyniki sprawdzeń autora i otwarte kwestie.

Dla agenta OpenCode rozpocznij świeżą sesję z agentem `domain-driven-dev` w projekcie testowym z działającym zestawem testów. Przeprowadź co najmniej: feature z pytaniem blokującym, zmianę infrastruktury oraz celowo niepełny kod, który tłumacz powinien wykryć. Sprawdź faktyczne wywołania subagentów, kolejność tester -> integrator -> tłumacz, brak dostępu tłumacza do planu/testów i końcowy status.

Nie oznaczaj niewykonanych scenariuszy jako zaliczonych. Oddziel walidację formatu, instalację, ocenę zachowania i test dostawcy agenta.
