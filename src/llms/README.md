# /llms.txt

Quelle für den Build-Endpoint `src/pages/llms.txt.ts` (ausgeliefert als
`https://karenz-wizard.at/llms.txt`).

- `index.ts` setzt Kopf, Links, Quellen und Projektangaben zusammen.
- `ratgeber-karenzplanung.md` und `ratgeber-vaeterkarenz.md` enthalten die
  kompakte Kernfassung der beiden PDF-Ratgeber.

Die Ratgeber-Inhalte wurden einmalig manuell aus
`typst/ratgeber-karenzplanung.typ` und `typst/ratgeber-vaeterkarenz.typ`
übernommen (kein experimenteller Typst-HTML-Export im Build). Da das Projekt
eingestellt ist, bleiben die Dateien stabil; bei späteren Änderungen an den
Typst-Quellen müssen die Markdown-Dateien hier von Hand mitgepflegt werden.
