# Historia zmian

## 2026-12-23 — planer v27: podpisy zleceń
- W dymku i oknie zlecenia: „Utworzył: login, data” oraz „Edytował: login, data” (tylko gdy zmieniał ktoś inny niż autor).
- Baza: `sql/planowanie/12-plan-podpisy.sql` (podpisy wpisuje baza z zalogowanego konta), wycofanie `12-wycofanie.sql`. Uruchomione na produkcji przed wgraniem planera.

## 2026-12-07 — podgląd v9: pełny ekran
- Przycisk „Pełny ekran” na pasku (pod mysz i dotyk) i klawisz F (włącz / wyłącz).

## 2026-12-04 — planer v26: widok tygodnia pon–nd
- Planer pokazuje zawsze jeden tydzień (poniedziałek–niedziela); „‹ dzień / dzień ›” przesuwają w jego obrębie, a za niedzielą / przed poniedziałkiem przechodzą do tygodnia obok.
- „Dziś” i pole daty otwierają tydzień wybranej daty; przycisk „Dni 14” usunięty; przesuwanie o dzień natychmiastowe (bez animacji).

## 2026-12-04 — planer v25: napis z widocznymi dniami
- Napis pod tytułem pokazuje dni faktycznie widoczne na ekranie (zmienia się przy przewijaniu), a nie cały tydzień daty startowej.
- Przyciski „Dni 1/3/7/14” zostają na tym samym pierwszym dniu i liczą prawdziwą szerokość kolumny maszyn.

## 2026-12-04 — kafelek AWARIA, przyciski „dzień” bez zatrzymania
- Planer: czerwony przycisk **AWARIA** pod polem Notatka w oknie zadania; kafelek awarii jest tęczowy (maszyna, dzień, godziny Od/Do, opis w notatce). Zapisuje się w kolumnie koloru jako „awaria” — bez zmian w bazie.
- Planer: przyciski „‹ dzień” / „dzień ›” nie zatrzymują się już na brzegu widoku (przesuwają dzień startowy).
- Podgląd: tęczowy kafelek AWARIA (planer i podgląd wgrywać razem).

## 2026-12-03 — kontrahent, trzy kolory, przyciski i wyszukiwanie w podglądzie
- Planer: pole **Kontrahent** na zleceniu (podpowiedzi z już użytych nazw), kontrahent w dymku; paleta kolorów zawężona do czerwonego, zielonego i pomarańczowego + wolny wybór.
- Podgląd: kontrahent w karcie szczegółów, przyciski dzień/tydzień i widok 1/2/3/5/7 dni (pod mysz i dotyk, pilot bez zmian), wyszukiwanie po nazwie i kontrahencie.
- Baza: `sql/planowanie/09-plan-kontrahent.sql` (uruchomić przed wgraniem nowego planera).

## 2026-11-19 — wspólne repozytorium
- Awizacje, Planer produkcji i podgląd planu przeniesione do jednego repozytorium `interbox-apps`.
- Wzornik **INTER-BOX UI v1** (`wspolne/interbox-ui-v1.css`, `katalog/`).
- Struktura bazy w `sql/` (bez danych firmy).

## Planer produkcji
- **v27** — podpisy: kto utworzył / kto edytował zlecenie.
- v26 — widok tygodnia pon–nd, „dzień” w obrębie tygodnia, bez „Dni 14”.
- v25 — napis z faktycznie widocznymi dniami; „Dni 1/3/7/14” bez przeskoków.
- v24 — przycisk AWARIA (tęczowy kafelek), przyciski „dzień” bez zatrzymania na brzegu widoku.
- v20 — pole „Kontrahent” na zleceniu, trzy kolory + wolny wybór.
- v19 — wygląd INTER-BOX UI (jak Awizacje); zrobione zlecenia przekreślone i wyszarzone.
- v18 — nazwa „Planer produkcji”.
- v17 — logowanie w stylu Awizacji, bez mignięcia po F5.
- v16 — szersze okno zadania; zamyka je tylko Zapisz / Anuluj.
- v15 — „dzwonek”: po zapisie podgląd na TV odświeża się w kilka sekund; zapas co godzinę.
- v14 — plan w bazie Supabase, logowanie, praca na żywo kilku planistów.

## Plan produkcji (podgląd TV / sprzedaż)
- **v9** — przycisk „Pełny ekran” i klawisz F.
- v8 — tęczowy kafelek AWARIA.
- v7 — wyszukiwanie po nazwie i kontrahencie (reszta zleceń znika).
- v6 — przyciski dzień/tydzień i widok 1/2/3/5/7 dni pod mysz i dotyk.
- v5 — kontrahent w karcie szczegółów.
- v4.2 — pola logowania tej samej wielkości co w pozostałych aplikacjach.
- v4.1 — godziny widoczne na każdym kafelku (także krótkich zleceń).
- v4 — logowanie w stylu Awizacji.
- v3 — dzwonek z planera zamiast odświeżania co 5 minut.

## Awizacje
- **v1.13** — „zrealizowane” w liście tygodnia; czyszczenie wszystkich awizacji (tylko konto admin).
- v1.12 — administrator wylogowuje dowolnego użytkownika.
- v1.11 — „Dostawcy”, kropki ONLINE/OFFLINE (dla administratora).
- v1.10 — usuwanie dostawców (tylko konto admin); logo w nagłówku; nazwa dostawcy pogrubiona; biały tekst na kafelkach.
- v1.9 — odblokowanie pojedynczego okna z blokady; dostawca widzi tylko „Niedostępne”.
- v1.8 — większe czcionki, plakietka DOSTAWA / ODBIÓR.
- v1.7 — stałe blokady (co tydzień).
- v1.6 — przerwy i ręczne blokady okien; logo na ekranie logowania.
- v1.5 — usuwanie kont (tylko konto admin).
- v1.4 — dni wolne zakreskowane, blokują wszystkich; nazwa „Awizacje”.
- v1.3 — administrator i uprawnienia.
- v1.2 — kolor dla każdej firmy.
- v1.1 — połączenie z bazą Supabase.
- v1 — kafelki, logowanie, tryb demo.
