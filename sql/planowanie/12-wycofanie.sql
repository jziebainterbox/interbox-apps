-- =====================================================================
--  WYCOFANIE 12-plan-podpisy.sql — przywraca poprzednią funkcję plan_audyt() z 04-plan-dane.sql.
--  Kolumny utworzyl/utworzono/edytowal/edytowano zostają (puste nie przeszkadzają);
--  żeby je usunąć, odkomentuj ostatnie linie.
-- =====================================================================

create or replace function public.plan_audyt() returns trigger
language plpgsql set search_path = public as $$
begin
  new.zmieniono := now();
  if tg_table_name = 'plan_zlecenia' then
    new.zmienil := auth.uid();
  end if;
  return new;
end $$;

-- alter table public.plan_zlecenia drop column if exists utworzyl, drop column if exists utworzono,
--   drop column if exists edytowal, drop column if exists edytowano;

select 'plan_audyt przywrócona' as wynik;
