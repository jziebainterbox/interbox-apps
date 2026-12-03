-- =====================================================================
--  PLAN PRODUKCJI, część E — Kontrahent na zleceniu
--  Supabase → SQL Editor → New query → wklej CAŁY plik → Run.
--  Można uruchomić ponownie. Wymaga: 04-plan-dane.sql i 07-plan-podglad-okno.sql.
--
--  Co robi (tylko dokłada, nic nie kasuje):
--    * nowa kolumna plan_zlecenia.kontrahent (puste = brak kontrahenta),
--    * plan_podglad() zwraca też pole "contractor" — chyba że planista wyłączy
--      „Kontrahent” w panelu „Sprzedaż widzi” (ustawienie pokaz_sprzedazy,
--      klucz contractor; brak klucza = widoczny).
--
--  Kolejność wdrożenia: najpierw ten plik, potem nowe wersje planera i podglądu.
--  Planer w nowej wersji zapisuje kolumnę kontrahent — bez tego pliku zapis
--  zleceń zgłosi błąd „column kontrahent does not exist”.
-- =====================================================================

alter table public.plan_zlecenia add column if not exists kontrahent text not null default '';


create or replace function public.plan_podglad(p_od date default null, p_do date default null)
returns jsonb
language plpgsql stable security definer set search_path = public as $$
declare
  pokaz jsonb;
  od    date;
  doo   date;
begin
  if public.plan_moja_rola() is null then
    raise exception 'Brak dostępu do planu.';
  end if;

  od  := coalesce(p_od, current_date - 14);
  doo := coalesce(p_do, current_date + 60);
  if doo - od > 400 then
    raise exception 'Zakres dat jest za duży (maksymalnie 400 dni).';
  end if;

  select wartosc into pokaz from public.plan_ustawienia where klucz = 'pokaz_sprzedazy';
  pokaz := coalesce(pokaz, '{"note": true, "qty": true, "materialQty": true}'::jsonb);

  return jsonb_build_object(
    'publishedAt', now(),
    'machines', (select coalesce(jsonb_agg(m.nazwa order by m.kolejnosc, m.nazwa), '[]'::jsonb)
                   from public.plan_maszyny m where m.aktywna),
    'tasks', (select coalesce(jsonb_agg(
                jsonb_strip_nulls(jsonb_build_object(
                  'id', z.id,
                  'machine', z.maszyna,
                  'date', z.data,
                  'start', z.start_h,
                  'end', z.koniec_h,
                  'endNextDay', z.po_polnocy,
                  'label', z.nazwa,
                  'contractor', case when coalesce((pokaz ->> 'contractor')::boolean, true) then nullif(z.kontrahent, '') end,
                  'orderNumber', nullif(z.nr_zlecenia, ''),
                  'materialType', nullif(z.typ_surowca, ''),
                  'materialQty', case when coalesce((pokaz ->> 'materialQty')::boolean, false) then nullif(z.ilosc_surowca, '') end,
                  'qty', case when coalesce((pokaz ->> 'qty')::boolean, false) then z.ilosc end,
                  'note', case when coalesce((pokaz ->> 'note')::boolean, false) then nullif(z.uwagi, '') end,
                  'color', z.kolor,
                  'done', z.zrobione
                )) order by z.data, z.start_h), '[]'::jsonb)
              from public.plan_zlecenia z
              where z.data between od - 1 and doo)
  );
end $$;

revoke all on function public.plan_podglad(date, date) from public, anon;
grant execute on function public.plan_podglad(date, date) to authenticated;

select 'kontrahent gotowy' as wynik,
       (select count(*) from information_schema.columns
         where table_schema = 'public' and table_name = 'plan_zlecenia' and column_name = 'kontrahent') as kolumna;
