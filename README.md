# Zeiterfassung

Persönliche Stempel-App als Gegenkontrolle zur geschäftlichen Zeiterfassung.

- **Webseite:** `index.html` (läuft über GitHub Pages, auf dem iPhone zum Home-Bildschirm hinzufügen)
- **Datenbank:** Supabase-Projekt „zeiterfassung“ (Frankfurt), Tabellen `stempel` und `orte`, geschützt mit Login + RLS
- **SQL-Skripte:** Ordner `sql/`, der Reihe nach im Supabase SQL Editor ausführen
- **Wecker:** `.github/workflows/wecker.yml` schreibt täglich einen Zeitstempel in Supabase (`sql/02_wecker.sql`), damit das Gratis-Projekt nicht pausiert

## So funktioniert das Stempeln

| Stempel | Bedeutung |
|---|---|
| Start | Arbeit an einem Ort beginnen (Ort per GPS + Auswahl) |
| Pause | Pause beginnen |
| Weiter | Nach der Pause weiterarbeiten |
| Ende | Ort verlassen bzw. Feierabend |

Die Zeit zwischen „Ende“ und dem nächsten „Start“ erscheint als **Unterwegs** und zählt nur, wenn sie in der Tagesansicht angerechnet wird.
