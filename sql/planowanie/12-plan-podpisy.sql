-- =====================================================================
--  PODPISY ZLECEŃ (23.12.2026): kto utworzył + kto edytował (tylko gdy inna osoba niż autor)
--  Projekt: Awizacje Inter-Box (produkcja). Uruchomić w SQL Editor. Można uruchomić ponownie.
--
--  Co robi (tylko DOKŁADA, nic nie usuwa):
--   1. plan_zlecenia: 4 nowe kolumny  utworzyl / utworzono / edytowal / edytowano
--      (loginy jako tekst, np. 'pzalewski'; stare zlecenia zostają bez autora).
--   2. Zastępuje funkcję plan_audyt() (zapis w tle przy każdej zmianie zlecenia / prędkości):
--      - jak dotąd: zmieniono = teraz, zmienil = konto (bez zmian),
--      - NOWE przy dodaniu zlecenia: utworzyl = login dodającego, utworzono = teraz,
--      - NOWE przy zmianie: autor zostaje nienaruszony; jeśli zmienia KTOŚ INNY niż autor,
--        edytowal = jego login, edytowano = teraz. Zmiany autora nic tu nie wpisują.
--      Podpisów nie da się podrobić z programu — ustawia je baza z zalogowanego konta.
--  Wycofanie: 12-wycofanie.sql
-- =====================================================================

alter table public.plan_zlecenia add column if not exists utworzyl  text;
alter table public.plan_zlecenia add column if not exists utworzono timestamptz;
alter table public.plan_zlecenia add column if not exists edytowal  text;
alter table public.plan_zlecenia add column if not exists edytowano timestamptz;

create or replace function public.plan_audyt() returns trigger
language plpgsql set search_path = public as $$
declare
  kto text;
begin
  new.zmieniono := now();
  if tg_table_name = 'plan_zlecenia' then
    new.zmienil := auth.uid();
    -- login zalogowanego planisty (jego własny wpis w plan_dostep jest dla niego widoczny)
    select d.login into kto from public.plan_dostep d where d.user_id = auth.uid();
    if tg_op = 'INSERT' then
      new.utworzyl  := kto;
      new.utworzono := now();
      new.edytowal  := null;
      new.edytowano := null;
    else
      -- autor i data utworzenia nigdy się nie zmieniają
      new.utworzyl  := old.utworzyl;
      new.utworzono := old.utworzono;
      if kto is not null and kto is distinct from old.utworzyl then
        new.edytowal  := kto;
        new.edytowano := now();
      else
        new.edytowal  := old.edytowal;
        new.edytowano := old.edytowano;
      end if;
    end if;
  end if;
  return new;
end $$;

-- (triggery plan_zlecenia_audyt i plan_predkosci_audyt już istnieją i wołają tę funkcję)

select 'podpisy gotowe' as wynik,
       (select count(*) from information_schema.columns
         where table_schema = 'public' and table_name = 'plan_zlecenia'
           and column_name in ('utworzyl', 'utworzono', 'edytowal', 'edytowano')) as kolumny,
       (select count(*) from pg_trigger
         where tgname in ('plan_zlecenia_audyt', 'plan_predkosci_audyt') and not tgisinternal) as triggery;
