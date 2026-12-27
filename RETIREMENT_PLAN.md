# Karenz Wizard – Retirement Plan

**Stand:** 2026-12-27  
**Ausgangsbasis:** `main` @ `562fa9d`  
**Umsetzung:** Feature-Branch `feat/retirement` (von `main`); dieser Plan liegt als `RETIREMENT_PLAN.md` auf `main`  
**Ziel:** Die Website als klar gekennzeichneten, nicht mehr gepflegten Bestand online lassen, unfertige Inhalte entfernen und die Inhalte über zwei PDF-Ratgeber dauerhaft verfügbar machen.

**Bereits erledigt:** Schritt 6 (Planer-Layoutbug bei > 12 Monaten) ist laut Nutzer am 2026-12-27 bereits behoben und nicht mehr Teil der offenen Umsetzung.

## Leitplanken

- Das Projekt wird **eingestellt, nicht gelöscht**: Die Seiten bleiben als Archiv erreichbar, werden aber sichtbar als nicht mehr aktualisiert gekennzeichnet.
- Kein Redesign, keine neue Rechtsprüfung, keine inhaltliche Aktualisierung der Altinhalte und keine neuen Features außer dem zweiten PDF und der Abschluss-Kommunikation.
- Bestehende Layout-/Barrierefreiheitsregeln aus `AGENTS.md` gelten weiter: ein Root-Layout, `<header> → <main id="main"> → <footer>`, `data-layout` pro Route, Skip-Link zuerst, keine DOM-Formänderung zwischen Routen, `lang="de-AT"`, Trailing Slash `'always'`.
- Arbeitssprache ist Deutsch. Ein Datum (Einstellungsdatum) und die Links (Blogbeitrag, PDF-Hub) werden zentral gepflegt.
- `chore/typst-cli-npm` ist bereits nach `main` gemerged (Merge `562fa9d`); das neue PDF-Build-Tooling und die CI sind damit Basis für `feat/retirement`. Der Planer-Layoutbug (> 12 Monate) ist ebenfalls bereits auf `main` behoben (siehe Schritt 6).

## Vor Umsetzung zu klären

| ID | Entscheidung | Empfehlung / Annahme für diesen Plan |
|---|---|---|
| D1 | Slug, Titel und Datum des Archiv-Blogbeitrags | `/blog/karenz-wizard-eingestellt/`, Datum `2026-12-27`; finale Formulierung von dir freigeben |
| D2 | Endgültiger Titel des neuen PDFs | „Gleichberechtigte Karenz Planung Schritt für Schritt“; klären, ob „Gleichberechtigte“ in Klammern gesetzt werden soll |
| D3 | Ziel der Redirects eingestellter Seiten | `/pdf-ratgeber/` (Hub mit beiden Ratgebern), nicht direkt auf eine PDF-Datei – so bleiben beide Ratgeber erreichbar |
| D4 | Was gilt als „nicht fertig“ und fliegt raus? | Siehe Schritt 5; insbesondere `/pensionssplitting/`, `/online-berater/`, unfertige FAQ-Einträge und ggf. `TimelineSummary` („Noch in Arbeit“) |
| D5 | Zweites PDF wirklich umsetzen? | Ja, als druckbare Kurzfassung der bereinigten Webseiten-Inhalte (Schritte 1–8 inkl. Optionen 5.1–5.4); Aufwand vorab auf 1–2 Tage begrenzen |
| D6 | `llms.txt` einbauen? | Optional, aber empfohlen: eine kleine statische Datei mit Status, Kurzinhalt und Links auf Hub, PDFs und Blogbeitrag |
| D7 | Basis-Branch für `feat/retirement` | Von aktuellem `main` @ `562fa9d` starten; `chore/typst-cli-npm` ist bereits gemerged |

## Schritte

| # | Schritt | Konkret / Ergebnis | Relevante Dateien | Abhängig von | Fertig, wenn … |
|---|---|---|---|---|---|
| 1 | **Feature-Branch anlegen** | `RETIREMENT_PLAN.md` ist im Repo-Root auf `main` abgelegt (Commit dieses Plans). Danach von `main` den Branch `feat/retirement` anlegen. Keine Codeänderungen direkt auf `main`. Baseline prüfen: `npm run check` und `npm run build`. | `RETIREMENT_PLAN.md`, Git | – | Plan ist auf `main`; Branch `feat/retirement` existiert von `main`; Baseline-Checks laufen durch |
| 2 | **Statusdaten und Entscheidungen fixieren** | Ein Einstellungsdatum, den Blog-Slug, die PDF-Pfade und die Texte für „Stand“, „Entwurf“ und „Prototyp“ festlegen. Zentrale Status-Konstanten (z. B. `src/data/projectStatus.ts`) für Banner, Status-Hinweise und Seiten-Metadaten anlegen; Typst-Daten (Datum/Version) separat dokumentieren, da Typst TypeScript nicht importiert. | `src/data/projectStatus.ts` (neu), Plan | D1–D4, D7 | Alle Statusangaben nutzen dieselbe Quelle bzw. dasselbe Datum; keine widersprüchlichen Stände |
| 3 | **Archiv-Blogbeitrag schreiben** | Neuen Beitrag in der Blog-Collection anlegen: Grund („keine Zeit mehr“), was mit der Seite passiert (Archiv, keine Updates), was bleibt (beide PDFs, Inhalte), Links zum PDF-Hub und zu beiden Ratgebern, Hinweis „keine Rechtsberatung“. Keine neuen fachlichen Aussagen, keine Zukunftsversprechen. | `src/content/blog/2026-12-27-karenz-wizard-eingestellt.md` (neu) | 2, D1 | Beitrag unter `/blog/karenz-wizard-eingestellt/` erreichbar, im Blog-Index gelistet, verlinkt den PDF-Hub |
| 4 | **Archiv-Banner global einbauen** | Neue Komponente `ArchiveBanner.astro`: **ein Satz** mit genau einem Link auf den Blogbeitrag („Dieses Projekt ist eingestellt und wird nicht mehr aktualisiert – warum und was bleibt, steht im Blogbeitrag.“). In `Layout.astro` nach dem Skip-Link und **vor** `HeaderKW` rendern, damit es auf jeder Route identisch erscheint (`data-layout` unverändert). Nicht schließbar, kein JavaScript, volle Breite, kontrastreich, umbrechend auf 320 px, Fokus sichtbar. | `src/components/widgets/ArchiveBanner.astro` (neu), `src/layouts/Layout.astro` | 3 | Banner auf allen Seiten (inkl. 404, Blog, Planer); Skip-Link bleibt erstes fokussierbares Element; ein Satz/ein Link; kein horizontales Scrollen bei 320 px; Tastaturfokus sichtbar |
| 5 | **Unfertige Inhalte entfernen (Content-Audit)** | Inventur aller sichtbaren Marker `🚧 In Arbeit`, `Beta`, `Noch in Arbeit`, `Punkt 1`, `TODO`-Platzhalter. Danach entfernen bzw. sauber ausblenden: <br>• `/pensionssplitting/` (Schritt 9, nur Platzhalter): Seite löschen, Schritt 9 aus `steps.ts` entfernen, `totalMainSteps` auf 8 setzen – Navigation und „nächster Schritt“ folgen automatisch. <br>• `/online-berater/` (Beta, dev-only): Seite, Wizard-Komponenten/JSON und den Dev-Link in `HeaderKW.astro` entfernen, falls nirgends sonst genutzt. <br>• `faq.astro`: Einträge, die nur „In Arbeit“ enthalten, löschen; beantwortete Fragen behalten oder auf existierende Ziele verlinken. <br>• Nach D4: `TimelineSummary` („Noch in Arbeit, kann Fehler enthalten!“) entfernen oder bewusst als Prototyp behalten. <br>• Toten/unfertigen Code entfernen, soweit er nicht zum Prototyp gehört: `TodoIntegrate.astro`, ungenutzte `keyFacts`/`KeyFacts`-Importe, auskommentierte und `display:none`-Blöcke im Planer. | `src/pages/pensionssplitting.astro` (löschen), `src/pages/online-berater.astro` (löschen), `src/lib/components/wizard/*` (löschen, falls ungenutzt), `src/components/widgets/HeaderKW.astro`, `src/data/steps.ts`, `src/pages/faq.astro`, ggf. `src/lib/components/EaKbgPlaner.svelte`, `TimelineSummary.svelte`, `src/components/widgets/TodoIntegrate.astro` | 2, D4 | Keine sichtbaren „In Arbeit“/„Beta“/„Punkt 1“-/Platzhalter mehr im Production-Build (außer bewusst als Prototyp gekennzeichnet); Schritt 9 ist aus Menü und Übersicht verschwunden; `npm run build` erfolgreich |
| 6 | **Planer-Bug „> 12 Monate“** | **✅ Bereits erledigt** (laut Nutzer, 2026-12-27). Keine Umsetzung in diesem Vorhaben. Die Testmatrix unten bleibt als Referenz erhalten, falls Schritt 5 den Planer berührt. | – | – | Erledigt; keine offene Arbeit |
| 7 | **Stand-Disclaimer und Prototyp-Kennzeichnung** | Wiederverwendbare Status-Komponente (z. B. `StatusNotice.astro`) mit Varianten `stand`, `entwurf`, `prototyp` erstellen; rechtskonform als `<aside role="note">` mit Datum und klarer Aussage. Einsetzen bei: <br>• `/schritte-im-ueberblick/`: „Stand: [Datum] – wird nicht mehr aktualisiert, Angaben ohne Gewähr.“ <br>• `/pdf-ratgeber/`: alter Ratgeber = Entwurf v0.1 (Mai 2026), nicht mehr aktualisiert; neuer Ratgeber = Stand [Datum]. <br>• `/eakbg-planer/`: sichtbares Badge **„Prototyp“** direkt am Titel plus Hinweis „Dieser Planer ist ein Prototyp, wird nicht mehr weiterentwickelt; Angaben ohne Gewähr.“ Auch Seitentitel/Description klar als Prototyp kennzeichnen. <br>• Bestehende PDFs: im Typst-Quelltext Version/Impressum auf „Stand [Datum], Entwurf, nicht mehr aktualisiert“ setzen; neues PDF erhält denselben Stand-/Disclaimer-Block. | `src/components/widgets/StatusNotice.astro` (neu), `src/pages/schritte-im-ueberblick.astro`, `src/pages/eakbg-planer.astro`, `src/pages/pdf-ratgeber.astro`, `typst/*.typ` | 2, 3, 5 | Alle vier genannten Stellen zeigen konsistenten Stand/Entwurf/Prototyp; Kontrast und Fokus sichtbar; keine Rechtsberatungs-Anmutung; PDF-Impressum enthält Stand und Disclaimer |
| 8 | **Neuen Ratgeber „Gleichberechtigte Karenz Planung Schritt für Schritt“ als PDF erstellen** | Druckbare Kurzfassung aus dem bereinigten Webseitenstand (nach Schritt 5): Einstieg, Schritte 1–8 inkl. Optionen 5.1–5.4 (Papamonat, eaKBG/182-Tage-Regel, Karenzaufteilung, unbezahlte Karenz, Eltern-Teilzeit, Urlaub, Arbeitssuche, Fremdbetreuung, Partnerschaftsbonus), Checkliste/Entscheidungshilfe, Quellen/QR-Codes, Impressum mit Stand, Entwurf-/Prototyp-Hinweis, CC0 und „keine Rechtsberatung“. Kein Pensionssplitting, keine „In Arbeit“-Inhalte. Toner-/druckfreundlich (A4, wenig Farbflächen, lesbare Links/QR), Fokus auf Lesbarkeit. Neues Typst-Dokument anlegen; vorhandene Assets/Fonts und Gestaltungsregeln aus `typst/README.md` nutzen; altes PDF nur um den Stand-Hinweis ergänzen, nicht inhaltlich umbauen. Build: `npm run pdf:ratgeber` erzeugt beide PDFs (oder separater Script-Eintrag) und kopiert sie vor dem Website-Build nach `public/pdf-ratgeber/`; Workflows und Doku entsprechend erweitern. | `typst/ratgeber-karenzplanung.typ` (neu), `typst/README.md`, `package.json`, `.github/workflows/build-and-deploy.yml`, ggf. `.github/workflows/ci.yml`, `public/pdf-ratgeber/cover-karenzplanung.png` (optional) | 5, 7, D5 | Beide PDFs werden lokal und in CI gebaut und ins Deploy-Verzeichnis kopiert; neues PDF ist vollständig, ohne Platzhalter, mit Stand/Disclaimer, druckbar und per QR/Link geprüft; bestehende PDF-URL funktioniert weiter |
| 9 | **PDF-Hub `/pdf-ratgeber/` auf zwei Ratgeber erweitern** | Seite als zentrale Anlaufstelle „Ratgeber & PDF-Downloads“ aufbauen (URL beibehalten). Zwei klar getrennte Karten/Blöcke: (1) „Wie man als Vater mehr als zwei Monate Karenz nimmt – oder anderweitig mehr Verantwortung übernimmt in den ersten Jahren mit Kind“ – Entwurf v0.1 (Mai 2026); (2) „Gleichberechtigte Karenz Planung Schritt für Schritt“ – Stand [Datum]. Jeweils Status-Hinweis, Download-Button, kurze Einordnung. Beide Ratgeber auch aus dem Archiv-Blogbeitrag verlinken; Header-/Home-Labels von „Ratgeber-Download“ auf „Ratgeber (PDFs)“ o. ä. anpassen. | `src/pages/pdf-ratgeber.astro`, `src/components/widgets/HeaderKW.astro`, `src/pages/index.astro`, ggf. `src/pages/ueber.astro` | 3, 7, 8, D2 | Beide PDFs sind vom Hub aus mit korrektem Titel, Status und funktionierendem Link erreichbar; alte Links auf `/pdf-ratgeber/` funktionieren; Metadaten beschreiben beide Ratgeber |
| 10 | **Redirects für eingestellte Inhalte** | Für jede in Schritt 5 entfernte Route (mindestens `/pensionssplitting/`, `/online-berater/`; ggf. weitere) eine Weiterleitung auf den PDF-Hub `/pdf-ratgeber/` eintragen (Entscheidung D3). Projektstandard: `redirects` in `astro.config.ts` (funktioniert in Dev/Preview/Build). Für echte serverseitige 301 im Apache-Hosting zusätzlich passende Regeln in `public/.htaccess` pflegen und mit `astro.config.ts` synchron halten. Alle internen Links auf entfernte Routen suchen und ersetzen; bestehende Redirects nicht kaputt machen. | `astro.config.ts`, `public/.htaccess`, Link-Audit in `src/` | 5, 9, D3 | Aufruf jeder eingestellten URL führt zum PDF-Hub (lokal/Preview und Produktion); keine internen Links zeigen mehr auf gelöschte Seiten; Sitemap enthält nur gültige Seiten; keine Redirect-Schleifen |
| 11 | **Optional: `llms.txt` einbauen** | Statische Datei `public/llms.txt` nach Konvention (H1, Kurzbeschreibung, Status „Projekt eingestellt, Stand [Datum], keine Rechtsberatung“) mit Links auf PDF-Hub, beide PDFs, Schritte-Überblick, Planer (Prototyp), Über-Seite und Archiv-Blogbeitrag. Keine automatische Generierung aus veralteten Routen. Optional in README erwähnen. | `public/llms.txt` | 3, 8, 9, D6 | `/llms.txt` liefert 200 mit aktuellem Stand und gültigen Links; keine Inhalte, die nicht auch auf der Seite stehen |
| 12 | **Doku, Qualitätssicherung und Deployment** | `README.md`, `AGENTS.md` (Seitenanzahl nach Umbau, neue PDF-Build-Schritte, Status-Konventionen) und `typst/README.md` aktualisieren. Checks: `npm run check` (0 Fehler/0 Warnungen), `npm run build`, PDF-Build; **Broken-Link-Check** über die gebaute Website (`dist/`) **und über die Typst-PDFs**: alle URLs, QR-Code-Ziele, internen Verweise/Anker in beiden PDF-Quellen und gerenderten PDFs prüfen; Tastatur-/Screenreader-Stichprobe für Banner, Status-Hinweise, Planer; Browser-Matrix 375/768/1440 px (kein horizontaler Overflow, Redirects, PDFs). PR gegen `main` mit Screenshots (Banner, Status) und PDF-Artefakten; nach Merge Deploy prüfen: Banner überall, Redirects, beide PDFs, Statusangaben, ggf. `llms.txt`, keine „In Arbeit“-Reste. | `README.md`, `AGENTS.md`, `typst/README.md`, PR/Deploy | 4–5, 7–11 | Alle Checks clean (inkl. Broken-Link-Check in Website und Typst-PDFs); PR gemerged; Live-Smoke-Test bestanden; keine 404/Redirect-Fehler in den geprüften Pfaden |

## Reihenfolge / Abhängigkeiten (Kurzfassung)

1. **Grundlage:** 1 → 2
2. **Öffentlicher Abschluss oben:** 3 → 4
3. **Aufräumen:** 5 (Planer-Bug 6 ist bereits erledigt)
4. **Kennzeichnung:** 7 (braucht Stand/Entwurf/Prototyp-Entscheidungen)
5. **Inhalte retten:** 8 → 9
6. **Weiterleitungen:** 10 (braucht gelöschte Routen und PDF-Hub)
7. **Optional:** 11
8. **Abschluss:** 12

## Testmatrix für den Planer-Bug (> 12 Monate) – Referenz, Bug bereits erledigt

| Fall | Mutter | Vater | Zusatz |
|---|---|---|---|
| Standard | 12 | 2 | – |
| Knapp über 12 | 13 | 2 | – |
| Deutlich über 12 | 16 | 2 | – |
| Mehrere unbezahlte Monate | 18 | 4 | – |
| Halbe-halbe mit unbezahlter Karenz | 12 | 12 | Preset „12 + 12“ |
| Maximalbereich | 22 | 2 | – |
| Sonderfälle | je Fall | je Fall | Mutterschutz 12 Wochen an/aus; „Gemeinsamer Monat“ an/aus; Zoom 75 %/100 %/175 % |

Viewports: 375 px, 768 px, 1440 px. Prüfkriterien: keine Textüberlappungen im SVG, kein Abschneiden von Labels/Steppern, kein horizontales Scrollen der Seite, Tastaturbedienung und Fokus sichtbar, Presets setzen weiterhin korrekt zurück.

## Nicht im Scope

- Neue fachliche Inhalte oder rechtliche Aktualisierung der Altseiten.
- Komplettes Löschen der Website oder Stilllegen der Domain.
- Redesign oder Migration des Layouts.
- Aufräumen aller historischen Blogbeiträge; nur Links auf gelöschte Routen werden korrigiert.
- Weitere Umbauten oder Upgrades am Typst-Tooling (`chore/typst-cli-npm` ist bereits gemerged).
- Neue interaktive Features oder Wiederbelebung des Online-Beraters.

## Risiken / Gegenmaßnahmen

| Risiko | Gegenmaßnahme |
|---|---|
| Alte Seite/Redirect wird fälschlich gelöscht oder Link bleibt tot | Link-Audit über `src/` und `dist/`; Redirect-Ziele im Preview testen |
| Layout-/Content-Regression durch globales Banner | Banner nur im Root-Layout, ein Satz, keine Fixierung/Höhenanimation; alle Routentypen stichprobenartig prüfen |
| Neues PDF veraltet oder widersprüchlich | Inhalt als Snapshot mit Datum/Stand kennzeichnen; keine dauerhafte Pflege versprechen |
| CI baut nur eines der PDFs | Build-Skript und Workflows beide PDFs erzeugen und im CI-Artefakt/Build prüfen |
| Planer-Änderungen in Schritt 5 führen zu Regressionen | Bug ist bereits behoben; bei Eingriffen in den Planer die Referenz-Testmatrix (> 12 Monate und Standard-Presets) erneut prüfen |
| Tote Links in PDFs (URLs/QR) werden übersehen | Broken-Link-Check explizit auch für beide Typst-PDF-Quellen und gerenderten PDFs durchführen |
| Unklare Abgrenzung „nicht fertig“ | D4 vor Schritt 5 bestätigen; im Zweifel Prototyp kennzeichnen statt löschen |
