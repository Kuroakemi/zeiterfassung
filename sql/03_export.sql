-- SCHRITT 3: Export für die nächtliche Sicherung ausserhalb von Supabase
-- Das private Repository "sicherungen" ruft diese Funktion jede Nacht auf.
-- Sie liefert alle Stempel und Orte als ein Paket, aber NUR mit dem geheimen Schlüssel.
-- Hier steht nur der "Fingerabdruck" (SHA-256) des Schlüssels, nicht der Schlüssel selbst.
-- Die Funktion kann nur lesen, nichts ändern oder löschen.

create or replace function public.export_sicherung(p_schluessel text)
returns jsonb
language plpgsql
security definer
set search_path = public
as $$
begin
  if p_schluessel is null
     or encode(sha256(convert_to(p_schluessel, 'UTF8')), 'hex')
        <> 'c7a637478a8848572f7070914b016605a3c6decec2c3a362f85003b55c9f3963' then
    raise exception 'Kein Zugriff' using errcode = '42501';
  end if;

  return jsonb_build_object(
    'orte',    (select coalesce(jsonb_agg(to_jsonb(t) order by t.id), '[]') from orte t),
    'stempel', (select coalesce(jsonb_agg(to_jsonb(t) order by t.id), '[]') from stempel t)
  );
end;
$$;

revoke execute on function public.export_sicherung(text) from public;
grant execute on function public.export_sicherung(text) to anon, authenticated;
