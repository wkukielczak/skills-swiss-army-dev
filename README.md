# Swiss Army Dev

Skill do codziennej pracy w istniejących projektach: diagnozowania błędów, bugfixów i mniejszych funkcjonalności. Wymagania biznesowe dostarcza użytkownik. Agent rozpoznaje technologię i konwencje projektu, implementuje rozwiązanie i przekazuje je do niezależnej weryfikacji.

Instrukcje skilla są po angielsku; agent odpowiada w języku rozmowy. Skill nie wymaga dodatkowego pluginu ani własnego serwera.

Repozytorium: [wkukielczak/skills-swiss-army-dev](https://github.com/wkukielczak/skills-swiss-army-dev). Adres SSH: `git@github.com:wkukielczak/skills-swiss-army-dev.git`.

## Zgodne środowiska

Wszystkie poniższe narzędzia korzystają z tych samych instrukcji w [SKILL.md](skills/swiss-army-dev/SKILL.md) w formacie [Agent Skills](https://agentskills.io/). Plik [openai.yaml](skills/swiss-army-dev/agents/openai.yaml) zawiera tylko opcjonalne ustawienia interfejsu Codexa.

| Środowisko | Opcja instalatora |
|---|---|
| OpenAI Codex | `-a codex` |
| Google Gemini CLI | `-a gemini-cli` |
| Google Antigravity | `-a antigravity` |
| GitHub Copilot | `-a github-copilot` |
| Claude Code | `-a claude-code` |
| OpenCode | `-a opencode` |

W przykładach instalacji lokalnej i z GitHuba zostaw tylko opcje `-a` dla wybranych narzędzi. Możesz podać kilka naraz, np. `-a github-copilot -a opencode`. [Instalator skills](https://github.com/vercel-labs/skills/blob/main/docs/agents.md) dobierze katalogi docelowe.

## Instalacja lokalna

Potrzebujesz Node.js, npm i Git. Wymagania aktualnej wersji CLI sprawdzisz w [dokumentacji skills](https://github.com/vercel-labs/skills). Używaj aktualnej wspieranej wersji Node.js.

W katalogu projektu testowego wykonaj (podstaw rzeczywistą ścieżkę do tego repo):

```powershell
$env:DISABLE_TELEMETRY = '1'
npx skills add 'C:\sciezka\skills-swiss-army-dev' --skill swiss-army-dev -a codex -a claude-code
```

Na Windows, jeśli PowerShell blokuje `npx.ps1`, użyj `npx.cmd` zamiast `npx`. Nie musisz zmieniać polityki wykonywania skryptów. Gdy tworzenie dowiązań jest niedostępne, dodaj `--copy`.

Instalacja domyślnie dotyczy bieżącego projektu. Dodaj `-g`, aby zainstalować skill dla użytkownika we wszystkich projektach. Podczas pierwszych prób zalecana jest instalacja projektowa w osobnym projekcie testowym.

Na macOS/Linux telemetrię wyłączysz przez `export DISABLE_TELEMETRY=1`. Ustawienie obowiązuje w danej sesji powłoki. Instalator może zapisać katalogi skilli i plik blokady w projekcie docelowym.

## Instalacja z GitHuba

Po udostępnieniu repozytorium na GitHubie wykonaj w katalogu projektu docelowego:

```powershell
npx skills add wkukielczak/skills-swiss-army-dev --list
npx skills add wkukielczak/skills-swiss-army-dev --skill swiss-army-dev `
  -a codex -a gemini-cli -a antigravity `
  -a github-copilot -a claude-code -a opencode
```

Nie trzeba publikować pakietu npm ani dodawać skilla do centralnego repozytorium. Publiczne repo może zostać znalezione lub zindeksowane niezależnie od zgłoszenia do katalogu. Wyłączenie telemetrii ogranicza raportowanie przez CLI, nie ukrywa publicznego repo.

Źródła: [instalacja i opcje](https://github.com/vercel-labs/skills/blob/main/docs/commands.md), [format skilla](https://github.com/vercel-labs/skills/blob/main/docs/creating-skills.md), [telemetria](https://github.com/vercel-labs/skills/blob/main/docs/troubleshooting.md).

## Użycie

Po instalacji rozpocznij nową sesję agenta w projekcie. Wywołaj skill przez mechanizm dostępny w danym agencie lub wskaż go w poleceniu, np.:

```text
Użyj swiss-army-dev. Zdiagnozuj, dlaczego zapis formularza kończy się błędem
dla pustego pola telefonu. Na razie nie zmieniaj kodu.

Użyj swiss-army-dev. Napraw ten błąd i sprawdź regresję.
Oczekiwane zachowanie: brak telefonu jest dozwolony.

Użyj swiss-army-dev. Dodaj filtrowanie po statusie do istniejącej listy.
Wymagania i przykłady odpowiedzi: [wklej opis zadania].

Użyj swiss-army-dev. Niezależnie zweryfikuj poniższą poprawkę.
[wklej przekazanie z sesji autora]
```

Prośba o diagnozę kończy się ustaleniami bez zmian w kodzie. Prośba o naprawę lub funkcjonalność prowadzi do implementacji i testów bez obowiązkowego zatwierdzania każdego planu. Agent pyta o istotne braki wymagań lub decyzje techniczne.

Po implementacji autor uruchamia własne sprawdzenia. Następnie osobny agent czyta zmianę i weryfikuje zachowanie, bez poprawiania kodu. Autor usuwa znalezione problemy, a weryfikator sprawdza poprawioną wersję. Jeśli delegacja jest niedostępna, otrzymasz przekazanie do nowej sesji i status „niezależna weryfikacja oczekuje”. Samodzielne sprawdzenie autora nie zastępuje tej weryfikacji.

Skill nie nadaje agentowi uprawnień do delegacji ani publikowania zmian; obowiązują możliwości i ograniczenia używanego środowiska. Notatki pozostają w rozmowie, chyba że potrzebny jest plik do przekazania albo o niego poprosisz.

## Aktualizacja i usuwanie

Po instalacji z GitHuba:

```powershell
npx skills check
npx skills update swiss-army-dev
npx skills remove swiss-army-dev
```

Dla instalacji globalnej użyj odpowiednich opcji `-g` opisanych przez `npx skills <komenda> --help`. Lokalną kopię po zmianach odśwież, ponawiając instalację ze ścieżki. Nie edytuj zainstalowanej kopii jako źródła skilla.

## Pierwsze próby

Zacznij od małego projektu z działającymi testami. Poproś o samą diagnozę znanego błędu, potem o naprawę i niezależne sprawdzenie. Porównaj efekt z kryteriami w [scenariuszach testowych](docs/testing.md). Zapisuj rzeczywiście wykonane próby i ograniczenia, zamiast traktować sam poprawny format skilla jako dowód skuteczności.

Wykonane sprawdzenia i pozostałe ograniczenia opisuje [raport walidacji](docs/validation-results.md).
