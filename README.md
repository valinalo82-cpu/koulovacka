# Sněhová koulovačka

Vánoční webová hra: sestřel sněhovými koulemi všechny ozdoby ze stromku co nejrychleji.
Směr a sílu hodu určíš přidržením prstu nebo myši. Skřítek zpoza stromku věší nové ozdoby,
jeho zásah dává 100 bonusových bodů (−3 s z času). Hraje se na mobilu i počítači.

## Spuštění
Adresa hry: https://valinalo82-cpu.github.io/koulovacka/ (QR kód je v souboru `qr-kod.png`).

Hra je statická stránka (`index.html` + `config.js`), běží na GitHub Pages:
Settings → Pages → Source: *Deploy from a branch* → `main` / `(root)`.

## Společný žebříček (Supabase, zdarma)
1. Založ projekt na https://supabase.com.
2. V *SQL Editor* spusť obsah souboru `supabase.sql`.
3. V *Project Settings → API* zkopíruj *Project URL* a *publishable key* do `config.js`.

Bez vyplněného `config.js` hra funguje dál a ukládá žebříček jen do daného zařízení.

## Smazání výsledku
V Supabase: *Table Editor → scores*, vyber řádek a smaž.
