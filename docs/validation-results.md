# Wyniki walidacji — 2026-11-22

Pierwsza wersja `swiss-army-dev`, przed utworzeniem repozytorium Git. Próby wykonano na Windows, Node.js 26.13.0. Obejmują format, lokalną instalację i zachowanie agentów w odizolowanym projekcie; nie zastępują prób w docelowych aplikacjach.

| Sprawdzenie | Wynik i dowody |
| --- | --- |
| Format i zasoby | Parser YAML odczytał frontmatter `SKILL.md` oraz `agents/openai.yaml`. Sprawdzono nazwę, opis, lokalne linki, UTF-8 i brak placeholderów. |
| Wykrywanie | Lokalna kopia CLI `skills` 1.9.0: `add . --list`, exit 0; wykryty dokładnie jeden skill `swiss-army-dev`. |
| Instalacja projektowa | CLI 1.9.0: `add <repo> --skill swiss-army-dev -a codex -a claude-code --copy -y`, exit 0. Kopie w `.agents/skills/` i `.claude/skills/` w izolowanym katalogu. Wszystkie dystrybuowane pliki porównane bajtowo ze źródłem, także po finalnej korekcie instrukcji. |
| Niezależny przegląd skilla | Osobny agent przeczytał implementację i dokumentację. Bez problemów blokujących; doprecyzowano obowiązki autora i weryfikatora i ponownie sprawdzono finalną wersję instrukcji. |
| Weryfikacja niepełnej poprawki | Agent korzystający ze skilla odczytał wymagania normalizacji tagów. Istniejący test przechodził 1/1, ale niezależne próby wykazały dwa niespełnione przypadki dotyczące pustych tagów. Agent zgłosił konkretny defekt i nie edytował plików. |
| Diagnoza bez zmian | Agent potwierdził przyczynę za pomocą osobnego śledzenia wartości. Sumy SHA-256 trzech plików fixture pozostały identyczne po diagnozie i weryfikacji. |
| Implementacja i regresja | W odizolowanym fixture agent dodał cztery testy. Przed poprawką: 3/5 przeszły; po poprawce: 5/5 przeszło. Zmieniono implementację i testy, zachowano plik użytkownika. |
| Brak delegacji | Przy jawnie niedostępnej delegacji agent przygotował kompletne przekazanie do nowej sesji i status „niezależna weryfikacja oczekuje”. |
| Niezależne sprawdzenie naprawy fixture | Agent nadrzędny przeczytał finalną implementację i testy, uruchomił 5/5 testów oraz osobny zestaw sześciu przypadków: wszystkie przeszły. Sprawdzono również niezmienność wejścia i treści pliku użytkownika. |

## Ograniczenia i pozostałe próby

- `npx.cmd --yes skills --version` nie uzyskał dostępu do rejestru npm (`EACCES`). Zamiast tego uruchomiono istniejący lokalny pakiet `skills` 1.9.0 bezpośrednio przez Node.js. Potwierdzono działanie CLI i instalacji, ale nie pobranie CLI przez `npx` w tej sesji.
- Python był niedostępny. Nie uruchomiono `quick_validate.py`; format sprawdzono parserem YAML i kontrolami Node.js.
- Próby zachowania wykonały osobne agenty w bieżącym środowisku, z rzeczywistymi plikami i poleceniami Node.js. Nie uruchomiono zadania w świeżej sesji CLI Codex ani Claude Code. Sprawdzono jedynie dostępność ich binariów: Codex 0.171.0 i Claude Code 2.1.177.
- Nie testowano instalacji z GitHuba: użytkownik nie utworzył jeszcze repozytorium. Po publikacji wykonaj polecenia instalacyjne z README.
- Nie wykonano jeszcze scenariuszy małego feature'a, brakujących wymagań, niedostępnej usługi testowej, powtarzającej się blokady ani pełnego cyklu poprawek autora po niezależnym review. Nie oceniono zachowania na dużym rzeczywistym projekcie ani przy brudnym drzewie Git.
- Zasoby i pomocnicze skrypty prób znajdują się w ignorowanym `.tmp/`; nie są częścią instalowanego skilla. Test instalacji używał `--copy`; wariantu dowiązań nie sprawdzano.

# Agent domain-driven-dev — 2026-12-20

Walidacja formatu, instalacji i wykrywania przez OpenCode 2.6.4 na Windows. To nie jest smoke test zachowania z modelem.

| Sprawdzenie | Wynik i dowody |
| --- | --- |
| Wykrywanie skilli | `npx skills add . --list` zakończone sukcesem; wykryte dwa skille: `domain-driven-dev` i `swiss-army-dev`. |
| Instalacja projektowa PowerShell | `scripts/install-domain-driven-dev.ps1 -ProjectPath <izolowany projekt>` skopiował 5 agentów i 3 pliki referencji skilla. Wszystkie 9 plików zgodnych bajtowo (SHA-256) ze źródłem. |
| Instalacja i deinstalacja PowerShell | `-Uninstall` usunął katalogi `domain-driven-dev` i pozostawił pusty katalog `.opencode`. |
| Składnia i instalacja bash | `bash -n` bez błędów; w izolowanym katalogu WSL instalacja projektowa, instalacja globalna z podstawionym `HOME` i `--uninstall` zakończone sukcesem. |
| Konfiguracja OpenCode | `opencode debug agents --standalone` w projekcie testowym zwrócił agenta głównego `domain-driven-dev` oraz czterech subagentów o oczekiwanych nazwach i regułach uprawnień. |
| Ograniczenie | Nie uruchomiono pełnego przepływu z modelem (planer -> tester -> integrator -> tłumacz) ani scenariuszy zachowania z `docs/testing.md`. Nie sprawdzono instalacji z GitHuba ani globalnej instalacji PowerShell na odizolowanym koncie. |
