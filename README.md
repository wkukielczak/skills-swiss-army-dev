# Swiss Army Dev

Repozytorium zawiera trzy narzędzia do codziennej pracy w istniejących projektach:

- **`swiss-army-dev`** — przenośny skill do diagnozowania błędów, bugfixów i mniejszych funkcjonalności. Działa w wielu agentach przez format [Agent Skills](https://agentskills.io/).
- **[`swift-planning`](#skill-swift-planning)** — skill do planowania funkcjonalności przy zmieniających się wymaganiach. Zapisuje plan i mapę kodu w jednym pliku Markdown, żeby można było wznowić pracę w kolejnej sesji.
- **`domain-driven-dev`** — agent dla OpenCode z orkiestratorem i czterema subagentami: planerem, testerem, integratorem i niezależnym tłumaczem kodu. Wymusza Domain-Driven Design w kodzie domenowym, testy przed implementacją oraz weryfikację, czy kod samodokumentuje biznesowy use-case. Infrastruktura używa uznanych wzorców IaC zamiast sztucznego DDD.

Instrukcje narzędzi są po angielsku; agent odpowiada w języku rozmowy. Nie wymagają dodatkowego pluginu ani własnego serwera.

Repozytorium: [wkukielczak/skills-swiss-army-dev](https://github.com/wkukielczak/skills-swiss-army-dev). Adres SSH: `git@github.com:wkukielczak/skills-swiss-army-dev.git`.

## Instalator pakietów

Z lokalnej kopii repozytorium uruchom `scripts/install.ps1` (PowerShell) lub `scripts/install.sh` (Bash). Wybierz pakiet i klienta, np. `swiss-army-dev` dla Codexa lub `swift-planning` dla OpenCode. Instalator obu skilli używa `npx skills`, więc wymaga Node.js i npm; obsługuje [identyfikatory klientów CLI](https://github.com/vercel-labs/skills/blob/main/docs/agents.md) i może używać współdzielonego katalogu `.agents/skills`.

```powershell
pwsh -File 'C:\sciezka\skills-swiss-army-dev\scripts\install.ps1' -Package swiss-army-dev -Target codex -ProjectPath 'C:\sciezka\do\projektu'
```

```bash
bash /sciezka/skills-swiss-army-dev/scripts/install.sh --package swiss-army-dev --target claude-code --project /sciezka/do/projektu
```

Pomiń `-ProjectPath` / `--project`, aby użyć bieżącego katalogu, albo dodaj `-Global` / `--global` dla instalacji użytkownika. Aby zaktualizować pakiet, ponów polecenie instalacji; aby go usunąć, dodaj `-Uninstall` / `--uninstall` z tym samym pakietem, klientem i zakresem.

Pełny `domain-driven-dev` jest dostępny dla OpenCode. Wybierz `-Package domain-driven-dev` / `--package domain-driven-dev`; `opencode` jest wtedy domyślnym klientem i nie potrzeba Node.js. Dotychczasowe skrypty `install-domain-driven-dev.ps1` i `install-domain-driven-dev.sh` nadal działają.

## Skill swiss-army-dev

Skill do diagnozowania błędów, bugfixów i mniejszych funkcjonalności w istniejących projektach. Wymagania biznesowe dostarcza użytkownik. Agent rozpoznaje technologię i konwencje projektu, implementuje rozwiązanie i przekazuje je do niezależnej weryfikacji.

Instrukcje znajdują się w [SKILL.md](skills/swiss-army-dev/SKILL.md). Plik [openai.yaml](skills/swiss-army-dev/agents/openai.yaml) zawiera tylko opcjonalne ustawienia interfejsu Codexa.

### Zgodne środowiska

Wszystkie poniższe narzędzia korzystają z tych samych instrukcji w [SKILL.md](skills/swiss-army-dev/SKILL.md) w formacie [Agent Skills](https://agentskills.io/).

| Środowisko | Opcja instalatora |
|---|---|
| OpenAI Codex | `-a codex` |
| Google Gemini CLI | `-a gemini-cli` |
| Google Antigravity | `-a antigravity` |
| GitHub Copilot | `-a github-copilot` |
| Claude Code | `-a claude-code` |
| OpenCode | `-a opencode` |

W przykładach instalacji lokalnej i z GitHuba zostaw tylko opcje `-a` dla wybranych narzędzi. Możesz podać kilka naraz, np. `-a github-copilot -a opencode`. [Instalator skills](https://github.com/vercel-labs/skills/blob/main/docs/agents.md) dobierze katalogi docelowe.

### Instalacja lokalna

Potrzebujesz Node.js, npm i Git. Wymagania aktualnej wersji CLI sprawdzisz w [dokumentacji skills](https://github.com/vercel-labs/skills). Używaj aktualnej wspieranej wersji Node.js.

W katalogu projektu testowego wykonaj (podstaw rzeczywistą ścieżkę do tego repo):

```powershell
$env:DISABLE_TELEMETRY = '1'
npx skills add 'C:\sciezka\skills-swiss-army-dev' --skill swiss-army-dev -a codex -a claude-code
```

Na Windows, jeśli PowerShell blokuje `npx.ps1`, użyj `npx.cmd` zamiast `npx`. Nie musisz zmieniać polityki wykonywania skryptów. Gdy tworzenie dowiązań jest niedostępne, dodaj `--copy`.

Instalacja domyślnie dotyczy bieżącego projektu. Dodaj `-g`, aby zainstalować skill dla użytkownika we wszystkich projektach. Podczas pierwszych prób zalecana jest instalacja projektowa w osobnym projekcie testowym.

Na macOS/Linux telemetrię wyłączysz przez `export DISABLE_TELEMETRY=1`. Ustawienie obowiązuje w danej sesji powłoki. Instalator może zapisać katalogi skilli i plik blokady w projekcie docelowym.

### Instalacja z GitHuba

Po udostępnieniu repozytorium na GitHubie wykonaj w katalogu projektu docelowego:

```powershell
npx skills add wkukielczak/skills-swiss-army-dev --list
npx skills add wkukielczak/skills-swiss-army-dev --skill swiss-army-dev `
  -a codex -a gemini-cli -a antigravity `
  -a github-copilot -a claude-code -a opencode
```

Nie trzeba publikować pakietu npm ani dodawać skilla do centralnego repozytorium. Publiczne repo może zostać znalezione lub zindeksowane niezależnie od zgłoszenia do katalogu. Wyłączenie telemetrii ogranicza raportowanie przez CLI, nie ukrywa publicznego repo.

Źródła: [instalacja i opcje](https://github.com/vercel-labs/skills/blob/main/docs/commands.md), [format skilla](https://github.com/vercel-labs/skills/blob/main/docs/creating-skills.md), [telemetria](https://github.com/vercel-labs/skills/blob/main/docs/troubleshooting.md).

### Użycie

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

### Aktualizacja i usuwanie

Po instalacji z GitHuba:

```powershell
npx skills check
npx skills update swiss-army-dev
npx skills remove swiss-army-dev
```

Dla instalacji globalnej użyj odpowiednich opcji `-g` opisanych przez `npx skills <komenda> --help`. Lokalną kopię po zmianach odśwież, ponawiając instalację ze ścieżki. Nie edytuj zainstalowanej kopii jako źródła skilla.

### Pierwsze próby

Zacznij od małego projektu z działającymi testami. Poproś o samą diagnozę znanego błędu, potem o naprawę i niezależne sprawdzenie. Porównaj efekt z kryteriami w [scenariuszach testowych](docs/testing.md). Zapisuj rzeczywiście wykonane próby i ograniczenia, zamiast traktować sam poprawny format skilla jako dowód skuteczności.

Wykonane sprawdzenia i pozostałe ograniczenia opisuje [raport walidacji](docs/validation-results.md).

## Skill swift-planning

Skill do planowania funkcjonalności w istniejącym systemie, gdy wymagania biznesowe są ustalane etapami, kontrakt zewnętrzny się zmienia albo część logiki jest ukryta w kodzie legacy. Instrukcje znajdują się w [SKILL.md](skills/swift-planning/SKILL.md).

Pomocnik prowadzi jeden plik Markdown na funkcjonalność: zapisuje najbliższą partię prac i sposób jej sprawdzenia, źródła decyzji i niewiadome, mapę istotnych plików, funkcji, procedur bazodanowych i testów oraz ważne zmiany planu. W kolejnej sesji zaczyna od tego pliku i sprawdza te miejsca, których dotyczą nowe ustalenia. Niezależne pytania może badać równolegle, jeśli środowisko pozwala na delegację; za aktualizację planu odpowiada główny pomocnik.

W katalogu projektu docelowego zainstaluj skill z lokalnej kopii repozytorium, podstawiając jej ścieżkę:

```powershell
pwsh -File 'C:\sciezka\skills-swiss-army-dev\scripts\install.ps1' -Package swift-planning -Target opencode
```

```bash
bash /sciezka/skills-swiss-army-dev/scripts/install.sh --package swift-planning --target opencode
```

W OpenCode możesz użyć skilla w trybie **Plan**. Poproś wprost o zapis pliku; jego lokalizacja zależy od konwencji projektu i uprawnień agenta. W kolejnej sesji podaj ścieżkę do zapisanego planu.

```text
@swift-planning Zaplanuj obsługę korekt faktur przy niepełnej specyfikacji pośrednika.
Zapisz plan z mapą kodu i wskaż najbliższy krok, który da się zweryfikować.

@swift-planning Wznów plan z <ścieżka do planu>. Pośrednik zmienił format numeru
faktury korygowanej. Sprawdź wpływ na plan i zaktualizuj plik.
```

## Agent domain-driven-dev (OpenCode)

Agent dla OpenCode V2 do codziennej pracy z kodem i infrastrukturą. Składa się z agenta głównego (orkiestratora) i czterech wyspecjalizowanych subagentów oraz towarzyszącego skilla z zasadami pracy.

### Jak działa

Proste pytania i diagnozy orkiestrator obsługuje bez ładowania skilla. Przy złożonej diagnozie może skorzystać z planera. Pełny przebieg uruchamia przy zadaniach wymagających zmian:

1. **Planer** czyta intencję i kod projektu, tworzy założenia, proponuje model domenowy i wzorce oraz zadaje pytania, które są niezbędne do poprawnego wdrożenia. Orkiestrator zadaje je użytkownikowi i przekazuje odpowiedzi planerowi.
2. Gdy plan jest gotowy, **tester** tworzy testy akceptacyjne odpowiadające kryteriom biznesowym. Dla nowego zachowania testy mają najpierw nie przechodzić z powodu braku implementacji.
3. **Integrator** wdraża kod domenowy, aplikacyjny lub infrastrukturalny zgodnie z planem i uruchamia testy. Nie może osłabiać ani usuwać testów testera.
4. **Tłumacz kodu** czyta wyłącznie kod produkcyjny/infrastrukturalny, bez planu, testów i intencji użytkownika, i własnymi słowami rekonstruuje use-case, pojęcia domenowe, niezmienniki i wzorce. Orkiestrator porównuje ten opis z planem.
5. Jeśli tłumacz wykryje problem z zachowaniem, pokryciem lub kontraktem testów, rozbieżność trafia najpierw do testera, potem do integratora. Poprawkę samej nazwy lub struktury orkiestrator może skierować bezpośrednio do integratora, jeśli zachowanie i kontrakt testów nie ulegną zmianie. W obu przypadkach integrator ponownie uruchamia wymagane testy, a świeży tłumacz czyta pełny aktualny zakres produkcyjny zadania.

Każda rola dostaje tylko potrzebny jej kontekst. W kolejnej rundzie planer, tester i integrator dostają zmiany i następne zadanie w swoich dotychczasowych sesjach.

Agent nie wymaga zatwierdzania planu po wyjaśnieniu braków — po odpowiedziach na blokujące pytania działa autonomicznie. Kod domenowy i aplikacyjny jest modelowany zgodnie z DDD i używa języka biznesowego. Kod infrastruktury (Terraform, Docker, CI, wdrożenia) używa uznanych wzorców IaC, a nie sztucznie przeniesionego DDD. Każda nietrywialna decyzja projektowa ma wskazany wzorzec i uzasadnienie; jeśli żaden wzorzec nie pasuje, planer wraca do założeń biznesowych. Agent nie wykonuje commitów, push ani wdrożeń bez polecenia.

### Instalacja

Potrzebujesz OpenCode V2 oraz powłoki do uruchomienia instalatora (PowerShell na Windows albo bash na macOS/Linux). Instalator kopiuje agentów i skill z tego repozytorium do katalogu OpenCode:

- projektowo: `<projekt>/.opencode/agents/domain-driven-dev/` oraz `<projekt>/.opencode/skills/domain-driven-dev/`;
- globalnie: `~/.config/opencode/agents/domain-driven-dev/` oraz `~/.config/opencode/skills/domain-driven-dev/`.

#### Instalacja lokalna (z tego repozytorium)

Uruchom w katalogu projektu docelowego (podstaw rzeczywistą ścieżkę do tego repo):

```powershell
pwsh -File 'C:\sciezka\skills-swiss-army-dev\scripts\install-domain-driven-dev.ps1'
```

Na Windows możesz też użyć wbudowanego Windows PowerShell:

```powershell
powershell -ExecutionPolicy Bypass -File 'C:\sciezka\skills-swiss-army-dev\scripts\install-domain-driven-dev.ps1'
```

Aby wskazać projekt bez zmiany katalogu bieżącego, dodaj `-ProjectPath 'C:\sciezka\do\projektu'`. Aby zainstalować globalnie dla użytkownika, dodaj `-Global`.

Na macOS/Linux:

```bash
bash /sciezka/skills-swiss-army-dev/scripts/install-domain-driven-dev.sh --project /sciezka/do/projektu
```

Pomiń `--project`, jeśli uruchamiasz skrypt w katalogu projektu docelowego. Dodaj `--global` (lub `-g`), aby zainstalować globalnie.

#### Instalacja z GitHuba

Sklonuj repozytorium w wybrane miejsce i uruchom instalator w katalogu projektu docelowego:

```powershell
git clone https://github.com/wkukielczak/skills-swiss-army-dev.git C:\narzedzia\skills-swiss-army-dev
cd C:\sciezka\do\projektu
pwsh -File 'C:\narzedzia\skills-swiss-army-dev\scripts\install-domain-driven-dev.ps1'
```

Na macOS/Linux analogicznie użyj `scripts/install-domain-driven-dev.sh`. Nie ma osobnego pakietu npm dla agentów OpenCode; instalator kopiuje pliki agentów i skilla. Sam skill można też zainstalować przez `npx skills add ... --skill domain-driven-dev -a opencode`, ale to nie zainstaluje plików agentów OpenCode.

### Użycie

1. Po instalacji otwórz nową sesję OpenCode w projekcie (jeśli sesja była już otwarta, OpenCode wykryje zmiany automatycznie; możesz też użyć `/reload`).
2. Wybierz agenta **`domain-driven-dev`** z listy agentów w OpenCode albo uruchom CLI:

```powershell
opencode run --agent domain-driven-dev "Dodaj możliwość anulowania opłaconego zamówienia. Anulowanie jest dozwolone tylko przed wysyłką i musi zwolnić rezerwację magazynową."
```

Przykładowe polecenia w sesji:

```text
Dodaj do koszyka regułę: klient może użyć tylko jednego kodu rabatowego na zamówienie.
Kod rabatowy jest przypisany do koszyka, a jego usunięcie przywraca pierwotną cenę.

Dodaj moduł Terraform dla nowego środowiska stagingowego. Użyj istniejących modułów,
zachowaj separację stanu i opisz, jak będzie wyglądał plan i weryfikacja.

Dodaj walidację adresu dostawy dla rynku niemieckiego. Jeśli brakuje wymaganych danych,
zwróć błąd domenowy z listą brakujących pól i dodaj odpowiednie testy.
```

Orkiestrator sam poprosi o brakujące informacje biznesowe. Podaj wymagania i przykłady zachowania; nie musisz wskazywać wzorców ani pisać planu. Po zakończeniu otrzymasz raport z:

- podsumowaniem use-case i zmienionych plików;
- zastosowanymi decyzjami DDD/wzorców;
- faktycznie uruchomionymi testami i ich wynikami;
- wynikiem niezależnej lektury tłumacza kodu;
- statusem **verified** albo **incomplete** wraz z ograniczeniami.

### Modele poszczególnych ról

Domyślnie subagenci dziedziczą model sesji. Aby wypróbować tańszy model testera bez zmiany modelu planera, integratora i tłumacza, dodaj poniższy wpis do projektowego `.opencode/opencode.jsonc`. Podstaw identyfikator modelu dostępnego u skonfigurowanego dostawcy. Instalator nie nadpisuje tego pliku.

```jsonc
{
  "$schema": "https://opencode.ai/config.json",
  "agents": {
    "domain-driven-dev-tester": {
      "model": "provider/model"
    }
  }
}
```

W ten sam sposób można skonfigurować `domain-driven-dev-planner`, `domain-driven-dev-integrator` lub `domain-driven-dev-translator`. Porównaj koszt i czas całego zadania, łącznie z poprawkami, oraz wyniki [scenariuszy testowych](docs/testing.md#agent-domain-driven-dev-zachowanie). Przed zmianą modelu tłumacza sprawdź, czy wykrywa te same celowo wprowadzone rozbieżności.

### Aktualizacja i usuwanie

Aby zaktualizować lokalną kopię po zmianach w repozytorium, ponownie uruchom instalator. Zastępuje on tylko katalogi `domain-driven-dev` zarządzane przez instalator, więc własne modyfikacje w tych katalogach zostaną nadpisane — wprowadzaj je w repozytorium źródłowym albo poza tymi katalogami.

Usunięcie instalacji projektowej:

```powershell
pwsh -File 'C:\sciezka\skills-swiss-army-dev\scripts\install-domain-driven-dev.ps1' -Uninstall
```

Na macOS/Linux:

```bash
bash /sciezka/skills-swiss-army-dev/scripts/install-domain-driven-dev.sh --uninstall
```

Dodaj `-Global` (PowerShell) lub `--global` (bash), aby usunąć instalację globalną. Jeśli instalowałeś sam skill przez `npx skills add`, usuń go przez `npx skills remove domain-driven-dev`.
