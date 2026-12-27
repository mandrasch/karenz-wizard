# /llms.txt und /llms-full.txt

Quellen für die Build-Endpoints `src/pages/llms.txt.ts` und
`src/pages/llms-full.txt.ts` (ausgeliefert als
`https://karenz-wizard.at/llms.txt` bzw. `/llms-full.txt`).

- `index.ts` setzt Kopf, Links, Quellen und Projektangaben zusammen.
- `ratgeber-vaeterkarenz.md` enthält die kompakte Kernfassung des
  PDF-Ratgebers.
- `ratgeber-vaeterkarenz-full.md` enthält den vollständigen Ratgebertext.

Die Ratgeber-Inhalte wurden einmalig aus `typst/ratgeber-vaeterkarenz.typ`
übernommen. Der Volltext entstand über den Typst-HTML-Export (mit einer
kleinen Anpassung für die vom HTML-Export ausgelassenen QR-Boxen) und wurde
für Markdown bereinigt; im Build wird Typst nicht erneut ausgewertet. Da das
Projekt eingestellt ist, bleiben die Dateien stabil. Bei späteren Änderungen
an der Typst-Quelle müssen die Markdown-Dateien hier von Hand mitgepflegt
werden.
