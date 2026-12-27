#set document(
  title: "Gleichberechtigte Karenz-Planung: Schritt für Schritt",
  author: "Matthias Andrasch für karenz-wizard.at",
)

#let version-info = "Stand: Dezember 2026"

#set page(
  paper: "a4",
  margin: (x: 2.2cm, top: 2.4cm, bottom: 4.0cm),
  footer: context [
    #line(length: 100%, stroke: 0.5pt + luma(205))
    #v(4pt)
    #set text(size: 8pt, fill: luma(105))
    #grid(
      columns: (1fr, auto, 1fr),
      align: (left + horizon, center + horizon, right + horizon),
      link("https://karenz-wizard.at")[karenz-wizard.at],
      version-info,
      [Seite: #counter(page).display()],
    )
  ],
)

#set text(
  lang: "de",
  size: 11pt,
  // "Inter" = Brand-Schrift der Website (gevendored in typst/fonts,
  // per --font-path eingebunden). "Noto Emoji" (statisch, monochrom)
  // liefert die 💰 / ⚠️ Glyphen im PDF.
  font: ("Inter", "Noto Emoji"),
)

// Mehr Luft: groesseres Zeilen- und Absatz-Spacing
#set par(leading: 0.8em, spacing: 1.2em, justify: true)

#set heading(numbering: none)
#show heading: set block(above: 1.3em, below: 1.2em)
#show heading.where(level: 2): set block(below: 1.3em)
#show heading.where(level: 1): set text(size: 16pt)
#show heading.where(level: 2): set text(size: 13pt)
#show heading.where(level: 3): set text(size: 11.5pt)
#set list(indent: 6pt)

// Links sichtbar machen: unterstrichen + Akzentfarbe (gut auch fuer SW-Druck)
#show link: it => underline(text(fill: rgb("#F99435"), it))

// ---- CUSTOM INFOBOXEN ----

// Finanzbox mit Geldsack-Emoji
#let finanzbox(titel, inhalt) = {
  block(
    width: 100%,
    fill: rgb("#f0fdf4"),
    inset: 12pt,
    radius: 4pt,
    stroke: (left: 4pt + rgb("#16a34a")),
    [
      #text(weight: "bold", fill: rgb("#16a34a"))[💰 #titel] \
      #v(4pt)
      #inhalt
    ],
  )
}

// Gelbe Warnungs-/Achtung-Box (Bernstein)
#let warnboxgelb(titel, inhalt) = {
  block(
    width: 100%,
    fill: rgb("#fffbeb"),
    inset: 12pt,
    radius: 4pt,
    stroke: (left: 4pt + rgb("#f59e0b")),
    [
      #text(weight: "bold", fill: rgb("#b45309"))[⚠️ #titel] \
      #v(4pt)
      #inhalt
    ],
  )
}

// Fristen- / Warnungs-Box (Rot)
#let fristbox(titel, inhalt) = {
  block(
    width: 100%,
    fill: rgb("#fef2f2"),
    inset: 12pt,
    radius: 4pt,
    stroke: (left: 4pt + rgb("#dc2626")),
    [
      #text(weight: "bold", fill: rgb("#dc2626"))[⚠️ #titel] \
      #v(4pt)
      #inhalt
    ],
  )
}

// Neutrale Hinweis- / Einordnungs-Box (Grau, dezent)
#let hinweisbox(titel, inhalt) = {
  block(
    width: 100%,
    fill: luma(245),
    inset: 12pt,
    radius: 4pt,
    stroke: (left: 4pt + luma(160)),
    [
      #text(weight: "bold", fill: luma(70))[#titel] \
      #v(4pt)
      #inhalt
    ],
  )
}

// Kleine Quellenbox am Kapitelende
#let quellen(inhalt) = {
  block(
    width: 100%,
    fill: luma(249),
    inset: 10pt,
    radius: 4pt,
    stroke: (left: 3pt + luma(185)),
    breakable: false,
    [
      #text(size: 9pt, weight: "bold", fill: luma(75))[Quellen & weiterführende Links] \
      #v(3pt)
      #set text(size: 9pt, fill: luma(55))
      #inhalt
    ],
  )
}

// Einleitungstext / Teaser eines Schritts etwas hervorheben
#let lead(inhalt) = block(below: 12pt, text(size: 11.5pt, fill: luma(55), inhalt))

// Kompakte Schrittkarte für die Überblicksseite (angelehnt an die Karten
// auf /schritte-im-ueberblick/). Die Seitenzahl wird automatisch aus dem
// Ziel-Label berechnet, damit sie sich beim Umsortieren mitaktualisiert.
#let schrittkarte(nummer, kicker, titel, ziel, sub: false) = block(
  width: 100%,
  fill: if sub { luma(251) } else { white },
  inset: (
    left: if sub { 34pt } else { 10pt },
    right: 10pt,
    top: 4pt,
    bottom: 4pt,
  ),
  radius: 5pt,
  stroke: if sub { 0.6pt + luma(220) } else { 0.7pt + luma(205) },
  above: 0pt,
  below: 3pt,
  breakable: false,
  grid(
    columns: (auto, 1fr, auto),
    column-gutter: if sub { 8pt } else { 11pt },
    align: (left + top, left + top, right + horizon),
    text(
      size: if sub { 11pt } else { 15pt },
      weight: "bold",
      fill: if sub { luma(150) } else { rgb("#C94D54") },
    )[#nummer],
    [
      #text(size: 7.2pt, weight: "bold", fill: luma(115), tracking: 0.5pt)[#upper(kicker)] \
      #v(1pt)
      #text(size: if sub { 9.8pt } else { 10.5pt }, weight: "bold", fill: luma(35))[#titel]
    ],
    context text(size: 8pt, fill: luma(125))[S. #counter(page).at(ziel).first()],
  ),
)

// QR-Box: kleiner schwarz/weisser QR-Code + Titel + Link (toner-sparsam).
// QR via Paket "tiaoma" (wird beim ersten Compile in den Typst-Cache geladen).
#import "@preview/tiaoma:0.3.0"
#let qrbox(url, titel) = {
  block(
    width: 100%,
    inset: 10pt,
    radius: 4pt,
    fill: luma(248),
    breakable: false,
    grid(
      columns: (auto, 1fr),
      column-gutter: 12pt,
      align: (center + horizon, left + horizon),
      box(width: 2cm, tiaoma.qrcode(url)),
      [
        #text(weight: "bold", fill: luma(70))[#titel] \
        #v(2pt)
        #link(url)[#text(size: 9pt, fill: rgb("#F99435"))[#url]]
      ],
    ),
  )
}

// ============================================================
//  COVER
// ============================================================
#page(footer: none, margin: (left: 3cm, right: 3cm, top: 3.2cm, bottom: 3cm))[
  #set par(justify: false, leading: 0.6em, spacing: 0.4em)
  #grid(
    rows: (1fr, auto, 1fr),
    // --- oben: Kicker ---
    align(top + left)[
      #text(size: 11pt, fill: rgb("#F99435"), weight: "bold", tracking: 1.2pt)[
        RATGEBER
      ]
    ],
    // --- Mitte: Titel + Akzentlinie + Untertitel ---
    align(horizon + left)[
      #text(size: 30pt, weight: "bold")[
        Gleichberechtigte Karenz-Planung: Schritt für Schritt
      ]
      #v(12pt)
      #text(size: 16pt, fill: luma(95), weight: "regular")[
        Die ersten Jahre mit Kind fair aufteilen –
        Optionen, Fristen und nächste Schritte
      ]
      #v(20pt)
      #line(length: 16%, stroke: 3pt + rgb("#F99435"))
      #v(20pt)
      #text(size: 13pt, fill: luma(95), weight: "regular")[
        Ein Ratgeber für werdende Eltern in Österreich
      ]
    ],
    // --- unten: Wortmarke + kleines Maskottchen ---
    align(bottom + center)[
      #grid(
        columns: 1,
        row-gutter: 8pt,
        align: center,
        image("assets/logo.png", width: 2cm),
        link("https://karenz-wizard.at")[
          #text(fill: rgb("#F99435"), weight: "bold", size: 13pt)[karenz-wizard.at]
        ],
        v(4pt),
        version-info,
      )
    ],
  )
]

// ============================================================
//  IMPRESSUM / STAND (eigene Seite nach dem Cover)
// ============================================================
#page(footer: none, margin: 2.4cm)[
  #set par(leading: 0.7em, justify: false)

  #v(26pt)

  #text(size: 13pt)[
    Dieser Ratgeber ist die Archivfassung der Schritte und Inhalte der früheren
    Übersicht „Die Schritte im Überblick“ auf karenz-wizard.at und der zugehörigen
    Unterseiten. Das Projekt wurde zum 31.12.2026 eingestellt.
  ]

  #v(1fr)

  #text(size: 11pt)[#version-info]

  #v(10pt)

  *Keine Rechts-, Steuer- oder Sozialberatung*

  Dieser Ratgeber ist ein privates, nichtkommerzielles Hobbyprojekt. Alle Angaben
  ohne Gewähr. Die Informationen sind unverbindlich und können ggf. unvollständig,
  fehlerhaft oder veraltet sein. Es handelt sich *nicht* um eine individuelle
  Rechts-, Steuer- oder Sozialberatung. Für verbindliche Auskünfte und vor jeder
  Antragstellung wende dich bitte unbedingt an die zuständigen Stellen und lass
  dich beraten (Arbeiterkammer, ÖGK, Gewerkschaft / Betriebsrat etc.).

  #v(8pt)

  *Lizenz: CC0 / Public Domain*

  #link("https://creativecommons.org/publicdomain/zero/1.0/")[
    #image("assets/cc-zero.png", width: 2.6cm)
  ]

  Autor: Matthias Andrasch für karenz-wizard.at \
  Freigeben als #link("https://creativecommons.org/publicdomain/zero/1.0/")[
    creativecommons.org/publicdomain/zero/1.0
  ]

  Erstellt und generiert mit der Open Source Software
  #link("https://github.com/typst/typst")[Typst]. Der Quelltext ist auf
  #link("https://github.com/mandrasch/karenz-wizard")[GitHub] abrufbar.
]

// ============================================================
//  INHALTSVERZEICHNIS
// ============================================================
#page(footer: none, margin: (x: 2.2cm, top: 2.4cm, bottom: 4.0cm))[
  #heading(outlined: false)[Inhalt]
  #v(6pt)
  #outline(title: none, depth: 2, indent: auto)
  #v(16pt)
  #hinweisbox("Archivfassung")[
    Dieser Ratgeber bündelt die Schritte und Inhalte der früheren Webseiten-Übersicht
    „Die Schritte im Überblick“ in einer dauerhaft lesbaren Fassung. Die
    nicht-interaktiven Webseiten-Inhalte werden offline genommen; die interaktiven
    Werkzeuge auf karenz-wizard.at – u. a. der eaKBG-Planer – bleiben verfügbar.
  ]
  #v(8pt)
  #qrbox("https://karenz-wizard.at/eakbg-planer/")[
    eaKBG-Planer – Karenz interaktiv aufteilen (bleibt online)
  ]
]

// Inhalt beginnt -> Seitenzaehler auf 1 (Cover/Impressum/Inhalt sind Frontmatter).
#counter(page).update(1)

// ============================================================
//  EINSTIEG
// ============================================================

= Die Schritte im Überblick

#lead[
  Diese Übersicht ist eine „Hilfe zur Selbsthilfe“ für werdende Eltern. Du kannst
  hier ein Gefühl für deine Möglichkeiten bekommen, um mehr als nur zwei Monate in
  Karenz zu gehen. Du findest hier auch Informationen, wie du auf anderen Wegen
  für dein Kind da sein kannst in den ersten Jahren, bspw. durch Eltern-Teilzeit.
]


#schrittkarte("1", "Schritt 1: Keine Frist verpassen", "Registriert euch beim AK Elternkalender", <step-1>)
#schrittkarte("2", "Schritt 2: Informiert euch zu Terminen", "Gibt es in nächster Zeit Info-Veranstaltungen?", <step-2>)
#schrittkarte("3", "Schritt 3: Familienzeitbonus-Anspruch prüfen für Papamonat", "Der erste (Papa-)Monat steht dir immer zu!", <step-3>)
#schrittkarte("4", "Schritt 4: eaKBG-Anspruch prüfen (182-Tage-Regel)", "Hat mindestens einer von euch Anspruch auf einkommensabhängiges Kinderbetreuungsgeld?", <step-4>)
#schrittkarte("5", "Schritt 5: Die Zeit und Aufteilung", "Wie wollt ihr die Karenzmonate aufteilen? Könnt ihr mehr als zwei Monate Väterkarenz ermöglichen?", <step-5>)
#schrittkarte("5.1", "Option: Unbezahlte Karenzmonate anhängen", "Unbezahlte Karenz: Länger in Karenz sein als Vater", <step-5-1>, sub: true)
#schrittkarte("5.2", "Option: Eltern-Teilzeit", "Das 20h/20h-Modell: Gemeinsam anpacken mit Eltern-Teilzeit!", <step-5-2>, sub: true)
#schrittkarte("5.3", "Option: Bezahlter (oder unbezahlter) Urlaub", "Väterkarenz durch Urlaub verlängern", <step-5-3>, sub: true)
#schrittkarte("5.4", "Infos zur „AMS-Karenz“", "Arbeitssuchend & „Karenz“?", <step-5-4>, sub: true)
#schrittkarte("6", "Schritt 6: Die (eigentlich) große Entscheidung", "Ab wann soll euer Kind in Fremdbetreuung / Kindergarten gehen?", <step-6>)
#schrittkarte("7", "Schritt 7: Beratung nutzen & Antrag", "Eure Planung überprüfen lassen und den Kinderbetreuungsgeld-Antrag stellen", <step-7>)
#schrittkarte("8", "Schritt 8: Kinderbetreuungsgeld 50:50 oder 60:40 aufgeteilt?", "Anspruch auf Partnerschaftsbonus", <step-8>)
#schrittkarte("9", "Schritt 9", "Pensionssplitting", <step-9>)

#pagebreak(weak: true)


// ============================================================
//  SCHRITT 1
// ============================================================

= Schritt 1: Registriert euch beim AK Elternkalender
<step-1>

#lead[
  Willkommen in deinem neuen Abenteuer! In Zukunft wird es einige Fristen geben,
  die ihr beachten müsst. Damit euch keine durchrutscht, hilft der Elternkalender
  der Arbeiterkammer.
]

Der Elternkalender zeigt wichtige Fristen (Papamonat-Vorankündigung,
Mutter-Kind-Pass, KBG-Antrag, Meldungen beim Arbeitgeber etc.) und verschickt
zudem auch Benachrichtigungen. Die Registrierung dauert nur wenige Minuten und
ist kostenfrei. Am besten noch heute erledigen:

#qrbox("https://elternkalender.arbeiterkammer.at/")[Zum AK Elternkalender]


// ============================================================
//  SCHRITT 2
// ============================================================

= Schritt 2: Gibt es in nächster Zeit Info-Veranstaltungen?
<step-2>

#lead[
  Die Arbeiterkammer in deinem Bundesland bietet in der Regel
  Informationsveranstaltungen oder auch Webinare an, bei denen die Grundlagen
  erklärt werden.
]

Falls ihr keine Infos zu Veranstaltungen findet, fragt am besten einfach kurz bei
eurer AK nach! Auch Initiativen wie der Verein Papainfo bieten Webinare an.

#hinweisbox("Wo findest du Termine?")[
  - #link("https://www.arbeiterkammer.at/")[Arbeiterkammer – Info-Veranstaltungen und Webinare]
  - #link("https://www.papainfo.at/#termine")[Papainfo – Termine & Online-Workshop für werdende Väter]
]


// ============================================================
//  SCHRITT 3
// ============================================================

= Schritt 3: Der erste (Papa-)Monat steht dir immer zu!
<step-3>

#lead[
  Die erste gute Nachricht: Du hast in Österreich – tollerweise! – das
  gesetzliche Recht auf Freistellung im ersten Lebensmonat deines Kindes. So
  kannst du den ersten Monat daheim miterleben und deine Partnerin im Wochenbett
  voll unterstützen. 💪
]

Das Recht auf einen Monat Freistellung nach der Geburt steht dir immer zu, dein
Arbeitgeber muss dich jedoch nur unbezahlt freistellen.

Es gibt jedoch hierfür eine staatliche Förderung für diesen Monat, den
Familienzeitbonus. Dieser ist an die 182-Tage-Regel (= ca. 6 Monate durchgehende
Arbeit vor Geburt) gekoppelt. Berechne mit dem interaktiven Rechner auf
karenz-wizard.at deinen 182-Tage-Zeitraum vor der Geburt und prüfe, ob du
durchgehend gearbeitet und kein AMS-/Notstands-/Weiterbildungsgeld bezogen hast. Erfüllst du die Voraussetzungen,
bekommst du im Papamonat den Familienzeitbonus vom Staat gezahlt.

Erfüllst du die Voraussetzungen nicht, kannst du den Papamonat dennoch nehmen –
finanzieren musst du dich in diesem Monat allerdings dann natürlich selber.

#fristbox("Wichtig: Ankündigungsfrist beachten")[
  Beachte die Frist, wann du den Papamonat spätestens vorankündigen musst. Der
  Papamonat ist eine unbezahlte Freistellung – der Familienzeitbonus ist die
  staatliche Förderung dafür.
]

#hinweisbox("Tipp: Urlaubstage aufheben")[
  Der Papamonat gilt erst ab der Entlassung von Mutter und Kind aus dem
  Krankenhaus. Heb dir also ein paar Urlaubstage für die Krankenhauszeit auf.
]

=== Stichtag für die 182-Tage-Regel

*Die 6 Monate (182 Tage) vor der Entlassung von Mutter und Kind aus dem
Krankenhaus sind für den Familienzeitbonus entscheidend.*

Um während des Papamonats finanziell gefördert zu werden, musst du das sogenannte
„Erwerbstätigkeitserfordernis“ erfüllen: Du musst im relevanten Zeitraum
durchgehend erwerbstätig gewesen sein und darfst keine AMS-, Notstands- oder
Weiterbildungs-Leistungen bezogen haben. Den konkreten Zeitraum kannst du auf
#link("https://karenz-wizard.at/fzb-anspruch/")[karenz-wizard.at/fzb-anspruch/]
berechnen.

#qrbox("https://karenz-wizard.at/fzb-anspruch/")[
  Familienzeitbonus-Anspruch & Stichtag berechnen
]

=== Was ist, wenn ich keinen Anspruch auf Familienzeitbonus habe?

Solltest du nicht gefördert werden können, musst du deine Krankenversicherung
abklären im Papamonat. Hier gibt es bspw. die Option Mitversicherung bei der
Partnerin – ansonsten greift aber in der Regel auch einfach die 6-wöchige
Schutzfrist der ÖGK, sobald dich dein Arbeitgeber für den Papamonat von der
Sozialversicherung abmeldet (was normalerweise der Fall ist). Sprich hier am
besten vorab mit deinem Arbeitgeber und/oder lass dich bei der ÖGK oder
Arbeiterkammer beraten.

*Erfahrungsbericht: Jobwechsel / arbeitssuchend vor Geburt – keine Förderung.*
Bei mir persönlich ergab sich wegen eines Jobwechsels und AMS-Bezug vor der
Geburt genau dieser Fall, dass ich keinen Anspruch auf Familienzeitbonus-Förderung
hatte. Ich konnte den Papamonat beim neuen Arbeitgeber aber problemlos als
unbezahlte Freistellung nehmen; mein Arbeitgeber hat mich während dieser Zeit von
der Sozialversicherung abgemeldet. Für die Krankenversicherung habe ich die
6-wöchige Schutzfrist der ÖGK genutzt (weil die Mitversicherung als unverheiratetes
Paar wegen der Haushaltsführungs-Klausel nicht ganz verständlich war – sie hätte
aber vermutlich auch funktioniert). Den
Papamonat musste ich natürlich von Ersparnissen finanzieren, Gehalt gab es ja
nicht.

Ob die 182-Tage-Frist wirklich noch zeitgemäß ist heutzutage – das wage ich sehr
stark zu bezweifeln!

=== Pro-Tipp: Urlaubstage aufheben / Sonderurlaub abklären für den Krankenhausaufenthalt

Ich dachte zuerst, der Papamonat gilt ab Geburt. Stattdessen gilt das Recht auf
Freistellung aber erst, sobald ihr euch gemeinsam in einem Haushalt befindet –
also mit der Entlassung der Partnerin sowie eures Babys aus dem Krankenhaus.

Für den Tag der Geburt sowie die Tage bis zur Entlassung kannst du abklären, ob
dir ggf. Sonderurlaub im Kollektivvertrag zusteht (falls für dich ein
Kollektivvertrag gilt). Ansonsten solltest du dir ein paar Urlaubstage aufheben,
um deine Partnerin auch im Krankenhaus unterstützen zu können nach der Geburt.

#quellen[
  - #link("https://www.arbeiterkammer.at/papamonat")[Papamonat und Familienzeitbonus – Arbeiterkammer]
  - #link("https://www.youtube.com/watch?v=IMUBAZGAER8")[Video: Papamonat in Österreich | Meldung, Antrag & Geld (AK)]
]


// ============================================================
//  SCHRITT 4
// ============================================================

= Schritt 4: Hat mindestens einer von euch Anspruch auf einkommensabhängiges Kinderbetreuungsgeld?
<step-4>

#lead[
  Finde zuerst heraus, ob mindestens einer von euch Anspruch auf
  einkommensabhängiges Kinderbetreuungsgeld (eaKBG) hat – davon hängt die weitere
  Planung ab. Beim eaKBG erhaltet ihr in der Regel deutlich mehr Förderung als
  beim pauschalen Kinderbetreuungsgeld; das eaKBG ist jedoch auf 14 Monate (ab
  Geburt) begrenzt. Es lohnt sich in der Regel trotzdem finanziell, selbst wenn
  der Vater noch einige Monate unbezahlt in Karenz dranhängt.
]

Prüft für euch die 182-Tage-Regel: 6 Monate durchgehend erwerbstätig, kein AMS-,
Notstands- oder Weiterbildungsgeld. Obacht: Die Stichtage für die 182 Tage sind
für Mutter und Vater unterschiedlich! Berechnet den Stichtag mit dem interaktiven
Rechner auf karenz-wizard.at/eakbg-anspruch/.

Falls nur einer von euch Anspruch auf eaKBG hat, bekommt der andere den
Basissatz Sonderleistung 1 (~1.200 €/Monat) für seine Karenzmonate. Dies ist
ebenso ohne aktuelles Arbeitsverhältnis möglich.

Hat keiner von euch Anspruch, dann könnt ihr nur das pauschale
Kinderbetreuungsgeld-Konto nutzen. Dieses ist nicht auf 14 Monate begrenzt wie
das eaKBG, aber die Fördersumme ist deutlich niedriger. Prüft euren Anspruch mit
dem interaktiven Rechner.

#hinweisbox("Crashkurs Kinderbetreuungsgeld")[
  - In Österreich gibt es zwei Fördermodelle: das *einkommensabhängige
    Kinderbetreuungsgeld (eaKBG)* für Erwerbstätige und das *pauschale
    Kinderbetreuungsgeld-Konto*, das allen offen steht. Als Paar muss man sich
    für eines entscheiden.
  - Das einkommensabhängige ist an die *182-Tage-Regel* geknüpft.
  - *Grobe Faustregel:* Falls ihr Anspruch auf das einkommensabhängige
    Kinderbetreuungsgeld habt, bekommt ihr in den meisten Fällen deutlich mehr
    Geld heraus. Während der Gesamttopf beim pauschalen Kinderbetreuungsgeld-Konto
    für beide Elternteile bei ca. 18.760 € gedeckelt ist (maximal 41,14 €/Tag),
    könnt ihr beim eaKBG insgesamt bis zu ca. 34.130 € an Transferleistungen
    abholen, da der Höchstsatz hier bei 80,12 €/Tag liegt (abhängig vom Gehalt).
  - Daher lohnt es sich finanziell oft mehr, die 14 Monate des eaKBG voll
    auszuschöpfen und danach noch einige Monate unbezahlte Karenz dranzuhängen.
    Selbst nach Abzug der Lebenshaltungskosten in den unbezahlten Karenzmonaten
    steht ihr damit unterm Strich oft besser da als im langgestreckten
    Pauschalmodell (bis zu 2 Jahre möglich).
]

=== Anspruch auf eaKBG prüfen

*1. Beide Elternteile müssen die allgemeinen Bedingungen erfüllen.* Hierzu zählt
u. a. gemeinsamer dauerhafter Haushalt mit dem Kind, Mittelpunkt der
Lebensinteressen in Österreich, Durchführung und Nachweis der
Eltern-Kind-Pass-Untersuchungen sowie das Einhalten von Zuverdienst-Grenzen.
Siehe #link("https://www.oesterreich.gv.at/de/themen/familie_und_partnerschaft/finanzielle_unterstuetzungen/3/2/1/Seite.080614")[Anspruchsvoraussetzungen auf oesterreich.gv.at].

*2. Mindestens ein Elternteil muss die „182-Tage-Erwerbstätigkeit“ erfüllen.*
Besondere Anspruchsvoraussetzung ist die Erwerbstätigkeit in den 182
Kalendertagen unmittelbar vor der Geburt bzw. vor Mutterschutz-Beginn – das
sogenannte „Erwerbstätigkeitserfordernis“. Wichtig: AMS-, Notstands- oder
Weiterbildungsgeld-Leistungen dürfen in diesem Zeitraum ebenfalls nicht bezogen
worden sein!

Diese Anspruchsvoraussetzung muss allerdings *nur von einem Elternteil* erfüllt
werden:

#quote(block: true)[
  Erfüllt ein Elternteil nicht das Erwerbstätigkeitserfordernis, so gebührt bei
  Erfüllung sämtlicher anderer Anspruchsvoraussetzungen auf Antrag ein
  einkommensabhängiges Kinderbetreuungsgeld in Höhe von 41,14 Euro täglich
  (Sonderleistung I).
  — #link("https://www.bundeskanzleramt.gv.at/agenda/familie/kinderbetreuungsgeld/basisinformationen-kinderbetreuungsgeld/einkommensabhaengiges-kinderbetreuungsgeld.html")[bundeskanzleramt.gv.at]
]

=== Stichtag für den 182-Tage-Zeitraum

#table(
  columns: (1fr, 1fr),
  inset: 7pt,
  align: left + top,
  stroke: 0.5pt + luma(210),
  fill: (col, row) => if row == 0 { luma(238) },
  table.header([*Mutter*], [*Vater*]),
  [
    Stichtag ist der *Beginn des Mutterschutzes*. Der Mutterschutz beginnt in der
    Regel 8 Wochen (56 Tage) vor dem errechneten Geburtstermin.

    #text(size: 9pt)[Ein Arzt / eine Ärztin kann bei besonderen Risiken ggf. auch
    einen vorzeitigen / früheren Mutterschutz anordnen.]
  ],
  [
    Stichtag ist die *Geburt des Kindes*. Man kann also erst einmal grob mit dem
    errechneten Geburtstermin den relevanten Zeitraum berechnen.

    #text(size: 9pt)[Bei einer früheren Geburt zählt natürlich das tatsächliche
    Geburtsdatum für den eaKBG-Antrag.]
  ],
)

#warnboxgelb("Unterbrechungen & AMS-Leistungen")[
  Unterbrechungen von 14 Tagen im Beobachtungszeitraum (182 Tage) schaden
  nicht. Auch Krankenstand oder Erholungsurlaub bei aufrechtem Dienstverhältnis
  mit Lohnfortzahlung gelten nicht als Unterbrechung. AMS-, Notstands- oder
  Weiterbildungsgeld-Leistungen dürfen aber *nicht* bezogen worden sein in
  diesem Zeitraum.
]

=== Was passiert, wenn nur einer – oder keiner – Anspruch hat?

#table(
  columns: (1fr, 1fr, 1fr),
  inset: 6pt,
  align: left + top,
  stroke: 0.5pt + luma(210),
  fill: (col, row) => if row == 0 { luma(238) },
  table.header(
    [*Beide haben Anspruch*],
    [*Nur einer hat Anspruch*],
    [*Keiner hat Anspruch*],
  ),
  [
    Super, beide können eaKBG-Förderung für ihre Karenzmonate beantragen und
    beziehen.

    #text(size: 9pt)[Die Höhe richtet sich nach dem Einkommen (~80 % des
    Einkommens), die maximale Höhe ist begrenzt. Der Tages-Höchstsatz lag 2025 bei
    80,12 €, das sind rund 2.400 € monatlich maximal. Siehe
    #link("https://www.gesundheitskasse.at/cdscontent/?contentid=10007.880037")[gesundheitskasse.at].]
  ],
  [
    Der anspruchsberechtigte Elternteil erhält das eaKBG für seine Karenzmonate.
    Der andere Elternteil bekommt für seine Karenzmonate
    *Sonderleistung I* ausgezahlt – ein fixer Tagessatz, unabhängig vom Einkommen. 2025 lag dieser
    bei 41,14 €/Tag, was rund 1.200 € pro Monat bedeutet.
  ],
  [
    Ein Bezug des eaKBG ist *nicht möglich*. In diesem Fall kann man aber das
    #link("https://www.arbeiterkammer.at/kbg#heading_Kinderbetreuungsgeldkonto")[KBG-Konto (pauschales Kinderbetreuungsgeld)]
    als Fördermodell nutzen.
  ],
)

=== Fristen für den Antrag im Blick haben

Das Kinderbetreuungsgeld muss beantragt werden – es kommt nicht automatisch auf
euer Konto. Registriert euch am besten beim
#link("https://elternkalender.arbeiterkammer.at/")[interaktiven Elternkalender der Arbeiterkammer],
mit dem ihr alle kommenden Fristen im Blick habt.

=== Nächster Schritt: Karenz-Aufteilung planen

Jetzt geht es ans Eingemachte. Plant die ersten Jahre mit eurem Baby, falls ihr
Anspruch auf einkommensabhängiges Kinderbetreuungsgeld (eaKBG) habt. Wenn keiner
von euch Anspruch hat, ist das pauschale KBG-Konto eure Alternative.

#qrbox("https://karenz-wizard.at/eakbg-anspruch/")[
  eaKBG-Anspruch & Stichtag berechnen
]

#quellen[
  - #link("https://www.oesterreich.gv.at/de/themen/familie_und_partnerschaft/finanzielle_unterstuetzungen/3/2/1/Seite.080614")[Allgemeine Anspruchsvoraussetzungen – oesterreich.gv.at]
  - #link("https://www.bundeskanzleramt.gv.at/agenda/familie/kinderbetreuungsgeld/basisinformationen-kinderbetreuungsgeld/einkommensabhaengiges-kinderbetreuungsgeld.html")[Einkommensabhängiges Kinderbetreuungsgeld – bundeskanzleramt.gv.at]
  - #link("https://www.arbeiterkammer.at/kbg#heading_Einkommensabhaengiges_Kinderbetreuungsgeld")[Einkommensabhängiges Kinderbetreuungsgeld – arbeiterkammer.at]
  - #link("https://www.youtube.com/watch?v=JdoIhtTYxh8")[Video: Kinderbetreuungsgeld in Österreich | Zwei Modelle erklärt (AK)]
]


// ============================================================
//  SCHRITT 5
// ============================================================

= Schritt 5: Wie wollt ihr die Karenzmonate aufteilen? Könnt ihr mehr als zwei Monate Väterkarenz ermöglichen?
<step-5>

#lead[
  Falls mindestens einer von euch eaKBG-Anspruch hat: Starte hier mit den
  minimalen zwei Monaten Väterkarenz beim einkommensabhängigen
  Kinderbetreuungsgeld im interaktiven Planer. Schau dir Möglichkeiten für eine
  längere Väterkarenz an:
]

Entweder indem die Mutter weniger Monate nimmt im ersten Teil – oder indem du als
Vater noch in unbezahlte Karenz (5.1) gehst nach den maximalen 14 Monaten
eaKBG-Förderung. Ein gesetzliches Recht auf (unbezahlte) Karenz-Freistellung hast
du nämlich bis zum 2. Lebensjahr. Eine Eltern-Teilzeit (5.2) im Anschluss könnte
ebenso eine Option sein, um gleichberechtigt Verantwortung zu übernehmen – falls
du gesetzlichen Anspruch bei deinem Arbeitgeber hast, sogar mit
Kündigungsschutz. Tipp: Beim eaKBG ist ein gemeinsamer Monat möglich, siehe
Checkbox im Planer.

=== Karenz interaktiv aufteilen

Auf #link("https://karenz-wizard.at/eakbg-planer/")[karenz-wizard.at/eakbg-planer/]
kannst du die Aufteilung durchspielen: Karenz-Teil 1 (Mutter), Karenz-Teil 2
(Vater) und ein optionaler weiterer Teil lassen sich kombinieren; der Zeitstrahl
zeigt bezahlte eaKBG-Monate, unbezahlte Karenz und die Zeit danach. Als
Beispiele sind unter anderem 12+2, 10+4, 8+6, 7+7 und 12+12 (Halbe-Halbe mit
unbezahlter Karenz) hinterlegt.

#qrbox("https://karenz-wizard.at/eakbg-planer/")[
  eaKBG-Planer: eure Karenz-Aufteilung interaktiv ausprobieren
]

Die optionalen Sub-Schritte 5.1 bis 5.4 findest du in den folgenden Kapiteln
dieses Ratgebers.

#quellen[
  - #link("https://www.youtube.com/watch?v=_68qceI3lLU")[Video: Teilung Karenz und Kinderbetreuungsgeld in Österreich (AK)]
  - #link("https://www.arbeiterkammer.at/beratung/berufundfamilie/Karenz/Teilung_der_Karenz.html")[Teilung der Karenz – Arbeiterkammer]
]


== 5.1 Unbezahlte Karenz: Länger in Karenz sein als Vater
<step-5-1>

#lead[
  Das Dranhängen von unbezahlten Karenz-Monaten ist ebenso möglich, um die Karenz
  als Vater über die 14 Monate eaKBG hinaus zu verlängern. Bis zum 2. Lebensjahr
  des Kindes hast du ja rechtlichen Anspruch auf Karenz, d. h. das Recht auf
  (unbezahlte) Freistellung beim Arbeitgeber. Den Lebensunterhalt müsst ihr in
  diesen unbezahlten Karenz-Monaten aus Ersparnissen und/oder über das Einkommen
  des anderen Elternteils finanzieren.
]

Krankenversichern könnt ihr euch über die ÖGK-Mitversicherung bei eurer
Partnerin in dieser Zeit. Da du dich der Kindererziehung widmest, fallen hierfür
in der Regel auch keinerlei Beitragskosten für dich an. Dies aber bitte vorher
unbedingt bei der ÖGK abklären – die Regelungen sind unterschiedlich bei
verheirateten sowie unverheirateten Paaren.

=== Was ist eine „unbezahlte Karenz“?

*Unbezahlte Karenz* meint eine Karenz-Zeit, in der du kein Kinderbetreuungsgeld
vom Staat mehr bekommst – das Recht auf Freistellung vom Arbeitgeber läuft aber
bis zum 2. Lebensjahr des Kindes. Typisch wird sie genutzt, um an die 14 Monate
einkommensabhängiges KBG eine längere Phase mit Baby anzuhängen, wenn beide
Elternteile weiter Karenzmonate miteinander teilen möchten oder der Wiedereinstieg
in die Kinderbetreuung (Kindergarten, Tagesmutter, Großeltern) erst später
ansteht.

Finanziell muss man sie aus Ersparnissen oder über das Einkommen des/der
Partner/in tragen – und die Krankenversicherung sollte vorab geklärt werden
(Mitversicherung bei Partner/in, Schutzfrist der ÖGK oder freiwillige
Selbstversicherung).

#warnboxgelb("Erfahrungshinweis: Vorher beraten lassen")[
  Ich selbst habe bisher keine unbezahlte Karenz in Anspruch genommen. Alle
  Angaben ohne Gewähr – bitte bei der Arbeiterkammer und/oder ÖGK vorher beraten
  lassen! Sollte die Mitversicherung abgelehnt werden, können schlimmstenfalls
  bis zu 526,79 € / Monat für die
  #link("https://www.gesundheitskasse.at/cdscontent/?contentid=10007.867315&portal=oegkportal")[freiwillige Selbstversicherung]
  nötig sein – falls die Herabsetzung am Ende auch nicht gewährt wird von der
  ÖGK.
]

=== Die Krankenversicherung in der unbezahlten Karenz

Bei einer unbezahlten Karenz stellt sich primär die Frage: Wie bin ich
krankenversichert?

*In der Regel beitragsfrei mitversichert:* Wann muss kein Beitrag gezahlt werden?
Die mitversicherte Person erzieht aktuell ein Kind oder mehrere Kinder im
gemeinsamen Haushalt.
#link("https://www.oegk.at/cdscontent/?contentid=10007.870665&portal=oegkportal")[Quelle: oegk.at]

*Verheiratete Paare:* Hier reicht es laut ÖGK anscheinend, die normalen
Anforderungen zu erfüllen. Ein Nachweis der Haushaltsführung ist nicht nötig.

*Unverheiratete Paare – Prüfformular Haushaltsführung:* Die aktuelle Lage ist
leider unübersichtlich für unverheiratete Paare. Diese müssen bei der ÖGK
inzwischen eine „unbezahlte Haushaltsführung seit mindestens 10 Monaten“
nachweisen, wenn ein Partner/eine Partnerin während der unbezahlten Karenz
mitversichert werden soll. Dieser Nachweis kann wohl ggf. ein Fallstrick in der
Praxis sein – zumindest laut kurzer Info der AK-Beratung.

Bei unverheirateten Paaren ist eine Mitversicherung beim Lebensgefährten/der
Lebensgefährtin nur möglich, wenn man seit mindestens 10 Monaten zusammenwohnt.
Es darf außerdem kein Ehegatte oder eingetragener Partner im Haushalt leben.
*Und: Der/die Partner:in, die mitversichert werden will, muss seit mindestens 10
Monaten unbezahlt den Haushalt führen.*

Falls eine Mitversicherung nicht möglich sein sollte, kann man sich selbst bei
der ÖGK die freiwillige Selbstversicherung (laut ÖGK-Angabe 526,79 €/Monat) nehmen
und direkt die Herabsetzung der Beiträge beantragen:
#link("https://www.gesundheitskasse.at/cdscontent/?contentid=10007.867315&portal=oegkportal")[Selbstversicherung in der Krankenversicherung – Herabsetzung des Beitrages beantragen].

#quellen[
  - #link("https://www.gesundheitskasse.at/cdscontent/?contentid=10007.870665&portal=oegkportal")[ÖGK: Mitversicherung Partner:in – Voraussetzungen]
  - #link("https://www.gesundheitskasse.at/cdscontent/?contentid=10007.867315&portal=oegkportal")[ÖGK: Selbstversicherung – Herabsetzung des Beitrages]
  - #link("https://www.reddit.com/r/Austria/comments/1mqnclb/%C3%B6gk_mitversicherung_partnerin_unverheiratet_was/")[Reddit-Diskussion: ÖGK Mitversicherung Partner:in (unverheiratet)]
  - #link("https://www.reddit.com/r/FinanzenAT/comments/1mkydzk/ea_kinderbetreuungsgeld_und_danach_unbezahlte/")[Reddit-Diskussion: eaKBG und danach unbezahlte Karenz – Kranken- & Pensionsversicherung]
]


== 5.2 Das 20h/20h-Modell: Gemeinsam anpacken mit Eltern-Teilzeit!
<step-5-2>

#lead[
  Gleichberechtigte Partnerschaft und Equal Care kann man auch so gestalten,
  dass beide Elternteile nach den 14 Monaten eaKBG wieder in den Job einsteigen –
  aber einer oder beide mit reduzierter Stundenanzahl. Im 20h/20h-Modell wechselt
  ihr euch beispielsweise so ab: Die Mutter arbeitet von 8 bis 12 Uhr, der Vater
  von 13 bis 17 Uhr. Mit Anspruch auf Eltern-Teilzeit hast du sogar mehrere Jahre
  Kündigungsschutz!
]

Prüfe deine Voraussetzungen: Betriebsgröße, Dauer deines Dienstverhältnisses.
Falls du keinen gesetzlichen Anspruch hast, kannst du natürlich auch eine
freiwillige Teilzeit mit deinem Arbeitgeber versuchen zu vereinbaren – dann
allerdings ohne Kündigungsschutz.

Die Eltern-Teilzeit im 20h/20h-Modell kann eine super Option sein, um das Kind
bis zum Kindergarten-Einstieg ab dem 2. Lebensjahr noch gemeinsam zu betreuen und
alle Entwicklungsschritte gemeinsam mitzuerleben. Diese Option setzt natürlich
voraus, dass die beiden Teilzeit-Gehälter oder Ersparnisse die Fixkosten der
Familie decken können.

=== 20h/20h-Aufteilung – so lange bis das Kind fremdbetreut wird

Nach Ablauf der 14 Monate einkommensabhängigem Kinderbetreuungsgeld stellt sich
oft die Frage, wie es weitergehen soll. Eine Möglichkeit: beide Elternteile
reduzieren ihre Arbeitszeit auf ca. 20 Stunden pro Woche und teilen sich die
Betreuung, etwa vormittags vs. nachmittags. Somit muss das Kind noch nicht
fremdbetreut werden.

=== Eltern-Teilzeit kann auch „Lage der Arbeitszeit“ ändern bedeuten

Good to know: Eltern-Teilzeit kann auch „Lage der Arbeitszeiten“ ändern heißen,
nicht zwangsläufig Reduzieren der Arbeitsstunden um mindestens 20 %. Beides geht
auch.

=== Alternative zur unbezahlten Karenzverlängerung

Dieses Modell vermeidet eine unbezahlte Karenz und bleibt
krankenversicherungsrechtlich unproblematisch. Finanziell lohnt es sich je nach
Einkommensverteilung unterschiedlich. Insbesondere der Kündigungsschutz ist
natürlich ein großer Vorteil für die sowieso schon ggf. aufregende Rückkehr in
die Arbeitswelt.

=== Erst nutzbar, wenn beide Elternteile nicht mehr in Karenz sind

Wichtig für die Planung: Das Recht auf Eltern-Teilzeit kann erst genutzt werden,
wenn das andere Elternteil nicht mehr in Karenz ist bei seinem Arbeitgeber.
(Das Beziehen von Sonderleistung 1 zählt allerdings nicht als „echte“ Karenz und
ist hiervon – soweit bekannt – ausgenommen.)

=== Auch ohne Anspruch Teilzeit beim Arbeitgeber anfragen

Hinweis: Auch ohne Recht auf Eltern-Teilzeit könnt ihr mit eurem Arbeitgeber
natürlich Teilzeit versuchen zu vereinbaren. Ein Kündigungsschutz wie der
„echten“ Eltern-Teilzeit habt ihr dann nicht.

#quellen[
  - #link("https://arbeiterkammer.at/elternteilzeit")[Elternteilzeit – Arbeiterkammer]
  - #link("https://www.youtube.com/watch?v=sepdrZagF98")[Video: Elternteilzeit in Österreich (AK)]
]


== 5.3 Väterkarenz durch Urlaub verlängern
<step-5-3>

#lead[
  Eine weitere Möglichkeit, um die Väterkarenz zu verlängern: Du sammelst
  vorher Urlaubstage und verbrauchst diese dann, um bspw. nach den 14 Monaten
  eaKBG noch länger daheim zu bleiben. Der Vorteil: Du erhältst 100 % Gehalt
  statt einer Förderung. Der Nachteil: Dein Urlaubsanspruch ist begrenzt und der
  Zeitpunkt muss mit dem Arbeitgeber natürlich vereinbart werden, es gibt keinen
  Rechtsanspruch hierfür.
]

Ebenso gibt es die Option, die Karenz durch unbezahlten Urlaub über die 2 Jahre
Recht auf Karenz hinaus zu verlängern – falls der Arbeitgeber dies erlaubt.

#quellen[
  - #link("https://www.arbeiterkammer.at/beratung/berufundfamilie/Karenz/Karenz-Regelung.html#heading_Wird_durch_Karenz_Ihr_Urlaub_verkuerzt_")[Wird durch Karenz Ihr Urlaub verkürzt? – Arbeiterkammer]
  - #link("https://finanzundrecht.at/familie/karenzverlaengerung-durch-unbezahlten-urlaub/")[Karenzverlängerung durch unbezahlten Urlaub – finanzundrecht.at]
]


== 5.4 Arbeitssuchend & „Karenz“?
<step-5-4>

#lead[
  Du oder deine Partnerin ist gerade arbeitssuchend/arbeitslos? Die Job-Suche
  kann mühsam bzw. belastend sein, aber zumindest kannst du alle
  Entwicklungsschritte deines Kindes mitverfolgen und gleichberechtigt
  Verantwortung im Haushalt übernehmen. Des Weiteren kannst du trotzdem in eine
  Art Karenz gehen mit Sonderleistung 1, falls das andere Elternteil
  eaKBG-Anspruch hat. Beim Arbeitslosengeld gibt es zudem einen Familienzuschlag
  und du musst auch nur für mindestens 20h/Woche einen Job suchen. Eine
  „AMS-Karenz“ kann somit also ebenfalls eine Option sein, Verantwortung zu
  übernehmen.
]

=== Ohne Job – trotzdem Anspruch auf Sonderleistung 1

Falls dein/e Partner/in Anspruch auf einkommensabhängiges Kinderbetreuungsgeld
hat, dann kannst du den Basissatz *Sonderleistung 1* beziehen. Damit bekommt man
zumindest ca. 1.200 € / Monat und ist krankenversichert.

Während du Sonderleistung 1 bekommst, musst du dich vom AMS Arbeitslosengeld für
diese Zeit abmelden. Ein gleichzeitiger Bezug ist nicht möglich. Weitere Infos
zum einkommensabhängigen Kinderbetreuungsgeld findest du bei der
#link("https://www.arbeiterkammer.at/kbg")[Arbeiterkammer].

=== Familienzuschlag beim Arbeitslosengeld

Siehe #link("https://www.arbeiterkammer.at/beratung/arbeitundrecht/Arbeitslosigkeit/Arbeitslosengeld.html#heading_Familienzuschlag")[Familienzuschlag beim Arbeitslosengeld] (arbeiterkammer.at).

=== Reisen ins Ausland – abmelden

Obacht bei Familien-Urlauben/Ausflügen ins Ausland: Hier muss man sich für diese
Zeit vom Arbeitslosengeld abmelden. Siehe
#link("https://www.arbeiterkammer.at/beratung/arbeitundrecht/Arbeitslosigkeit/Arbeitslos_und_Urlaub.html")[Arbeitslos & Urlaub]
auf arbeiterkammer.at.

Alles Gute für die Jobsuche!


// ============================================================
//  SCHRITT 6
// ============================================================

= Schritt 6: Ab wann soll euer Kind in Fremdbetreuung / Kindergarten gehen?
<step-6>

#lead[
  Sprich mit deiner Partnerin in Ruhe darüber, ab wann euer Kind in den
  Kindergarten oder bei einer Tagesmutter/einem Tagesvater betreut werden soll –
  davon hängt eure ganze Planung ab. Also auch, ab wann ihr wieder wie viel
  arbeiten wollt, wie Wiedereinstieg in Beruf und Eingewöhnung in den
  Kindergarten ablaufen sollen, ob (Eltern-)Teilzeit eine Rolle spielt etc. pp.
]

Die Regeln für den Kindergarten sind in jedem Bundesland anders: Aufnahmealter,
Anmeldefristen und Saisonstart variieren. In Wien beginnt das Kindergartenjahr
z. B. regulär im Herbst.

Die Frage der Fremdbetreuung kann auch durchaus sehr emotional sein – nehmt euch
hierfür also am besten genügend Zeit, auch um andere Eltern nach ihren
Erfahrungen zu fragen, Artikel zu lesen etc. Ich habe ein paar Links gesammelt;
die Entscheidung trefft ihr jedoch ganz allein – und jedes Kind ist anders und
entwickelt sich individuell.


=== Warum die Frage so wichtig ist

Das Thema „Ab wann Kleinkinder in die Fremdbetreuung eingewöhnen“ ist – so
scheint es zumindest nach kurzer Recherche – höchst umstritten. Es hilft hier,
als Paar frühzeitig darüber zu sprechen, weil es auch für die Karenzplanung eine
zentrale Frage ist.

Warum ist diese Frage so wichtig für die Karenzplanung? Da das
einkommensabhängige Kinderbetreuungsgeld 14 Monate nach Geburt endet, stellt sich
die Frage, wie das Kind im Alter von 1 Jahr und 2 Monaten betreut wird, wenn
beide Eltern wieder arbeiten gehen möchten – beziehungsweise aus finanziellen
Gründen wieder arbeiten gehen müssen.

Die Alternativen zur Fremdbetreuung in der Kindergartengruppe sind die
Eltern-Teilzeit von Mutter und Vater im 20h/20h-Modell, die unbezahlte Karenz,
Großeltern, die Betreuung mit einer Tagesmutter/einem Tagesvater in kleineren
Gruppen o. Ä.

=== Eine emotionale Debatte – was die Forschung sagt

Wie emotional aufgeladen die Debatte ist, zeigt ein prominentes Beispiel aus den
Medien, das bei vielen Eltern direkt Schuldgefühle auslösen kann. Die Psychologin
Stefanie Stahl äußerte sich recht drastisch:

#quote(block: true)[
  Für die Gehirnentwicklung eines Kindes ist es nicht gut, wenn es mit unter zwei
  Jahren in die Kita gegeben wird.
]

Solche Pauschalaussagen wiegen schwer – doch sie bilden nur einen Teil der
wissenschaftlichen Diskussion ab. Ein Faktencheck des *Stern* rückt die
Perspektive wieder gerade und befragt dazu verschiedene Entwicklungspsycholog:innen:

#quote(block: true)[
  Die richtige Entscheidung – da sind sich die Kleinkindpädagogin Susanne Mierau,
  der Kinderarzt Herbert Renz-Polster sowie die Entwicklungspsychologen Moritz
  Daum und Stephanie Wermelinger einig – gibt es nicht. Eines ist jedoch klar:
  Pauschal zu sagen, es würde Kindern schaden, in den ersten beiden Lebensjahren
  eine Kita zu besuchen, ist falsch.
  — #link("https://www.stern.de/gesellschaft/kita-eingewoehnung-unter-zwei-jahren--schaedlich-fuer-das-kind--34225320.html")[Stern-Faktencheck]; PDF auf der Website der Universität Zürich
]

Wichtiger als das bloße Alter ist laut Medienberichten oft die Qualität der
Betreuung. Ein guter Betreuungsschlüssel, eine sensible Eingewöhnung und eine
stabile Bindung zu Hause können Stressfaktoren massiv abfedern:

#quote(block: true)[
  Eingewöhnung bedeutet für die Kinder Stress … „In den ersten Wochen der
  Eingewöhnung erhöht sich das Stresshormon Cortisol“ … Mit welchem Alter Kinder
  am besten eingewöhnt werden sollten? Dazu kann weder die Pädagogin noch die
  Entwicklungspsychologin eine Empfehlung abgeben … Mehr Personal ist wichtig.
  — #link("https://www.derstandard.at/story/2000144233864/mama-geht-arbeiten-aber-was-macht-es-mit-den-kleinen")[derStandard]
]

Es finden sich allerdings auch Stimmen, die Vorteile einer Fremdbetreuung
unterstreichen – wenn die Rahmenbedingungen stimmen
(#link("https://www.derstandard.at/story/2000145323610/geht-es-fremdbetreuten-kindern-wirklich-schlechter")[derStandard]).

=== Bundesland-Beispiele: Niederösterreich und Wien

Im Bundesland Niederösterreich ist es beispielsweise erst möglich, das Kind ab
dem 2. Lebensjahr in den Kindergarten zu schicken:

#quote(block: true)[
  Frühestens ab dem vollendeten 2,5. Lebensjahr. Ab September 2024 ist eine
  Aufnahme von Kindern ab Vollendung des 2. Lebensjahres möglich.
  — #link("https://www.noe.gv.at/noe/Kindergaerten-Schulen/Elternfragen_zum_Thema_Kindergarten.html")[noe.gv.at]
]

Die Stadt Wien hat so eine minimale Alters-Grenze nicht:

#quote(block: true)[
  Laut Statistik Austria befindet sich jedes dritte Kind (29,1 Prozent) zwischen
  null und zwei Jahren in Fremdbetreuung, der Großteil davon in Wien (44,3
  Prozent) …
  — #link("https://www.derstandard.at/story/2000144233864/mama-geht-arbeiten-aber-was-macht-es-mit-den-kleinen")[derStandard]
]

=== Kein universelles „Richtig“

Hier liegt eine weitere Krux: Diese Entscheidung (und aufwändige Recherche) ist
keine leichte für Neu-Eltern, wenn sie eigentlich „nur mal schnell“ ihre
Karenzzeit planen wollen.

Letztlich gibt es jedoch kein universelles „Richtig“. Die beste Lösung ist die,
die für euer individuelles Familiensystem, die Entwicklung eures Kindes, eure
Werte – und eure finanzielle Realität – am besten funktioniert.

#quellen[
  - #link("https://www.stern.de/gesellschaft/kita-eingewoehnung-unter-zwei-jahren--schaedlich-fuer-das-kind--34225320.html")[Stern: Kita-Eingewöhnung unter zwei Jahren – schädlich für das Kind?]
  - #link("https://www.psychologie.uzh.ch/dam/jcr:6b8c6370-f44c-4655-9a3e-b3e06f45ddf7/231124_Stefanie%20Stahls%20Aussagen%20im%20Faktencheck_%20Schadet%20die%20Kita%20einem%20Kind_%20_%20STERN.de.pdf")[Faktencheck als PDF – Universität Zürich]
  - #link("https://www.derstandard.at/story/2000144233864/mama-geht-arbeiten-aber-was-macht-es-mit-den-kleinen")[derStandard: Mama geht arbeiten – aber was macht es mit den Kleinen?]
  - #link("https://www.derstandard.at/story/2000145323610/geht-es-fremdbetreuten-kindern-wirklich-schlechter")[derStandard: Geht es fremdbetreuten Kindern wirklich schlechter?]
  - #link("https://www.noe.gv.at/noe/Kindergaerten-Schulen/Elternfragen_zum_Thema_Kindergarten.html")[Niederösterreich: Elternfragen zum Thema Kindergarten]
]


// ============================================================
//  SCHRITT 7
// ============================================================

= Schritt 7: Eure Planung überprüfen lassen und den Kinderbetreuungsgeld-Antrag stellen
<step-7>

#lead[
  Ihr habt einen Plan für euch? Super! Damit euch aber kein Geld/Förderung
  verloren geht, lasst ihr euch am besten vor der Antragstellung bei der
  Arbeiterkammer oder ÖGK individuell beraten. Bei den vielen Regeln übersieht
  man schnell etwas, jede Familiensituation ist individuell. Die gute Nachricht:
  Der Antrag hat in Österreich nur vier Seiten und ist schnell erledigt. Schau
  ihn dir am besten als PDF an; Unklarheiten beim Ausfüllen kannst du dann in der
  Beratung direkt klären.
]

=== Beratungsstellen im Überblick

- #link("https://www.arbeiterkammer.at/")[Arbeiterkammer] – Beratung und Info-Veranstaltungen
- #link("https://www.gesundheitskasse.at/")[ÖGK] – Beratung
- Weitere Beratungsstellen und Initiativen (z. B. Papainfo)
- Feministische Beratung: zusätzliche Angebote in deinem Umfeld erfragen

=== Den Kinderbetreuungsgeld-Antrag stellen – wie läuft das ab?

Die gute Nachricht zuerst: Der Antrag auf Kinderbetreuungsgeld hat nur vier
Seiten. Du kannst den Antrag komfortabel digital ausfüllen. Den Antrag findest
du auch als PDF-Version:
#link("https://www.oegk.at/cdscontent/?contentid=10007.879630&portal=oegkportal")[Anspruch und Antrag – oegk.at].

Tipp: Schau dir den Antrag einmal als PDF an; Unklarheiten kannst du dann in der
Beratung erfragen.

=== Jedes Elternteil reicht einen Antrag ein – für seinen Karenzteil

Wenn du dir das einkommensabhängige Kinderbetreuungsgeld mit deiner
Partnerin/deinem Partner aufteilst, dann reicht ihr zwei Anträge ein: Zuerst das
Elternteil, das die erste Karenz nimmt – später reicht das zweite Elternteil den
zweiten Antrag ein.

=== Systemwahl – der erste Antrag legt es fest

Das Elternteil, das zuerst seinen Karenzteil beantragt, legt das Fördermodell
für das Paar fest. Die Systemwahl ist Teil des Antrags (Version „KBGG1 – Jänner
2025“). Der Antrag als PDF sowie das Informationsblatt KBGG2 können auf
#link("https://www.oegk.at/cdscontent/?contentid=10007.879630&portal=oegkportal")[oegk.at]
heruntergeladen werden.

#quellen[
  - #link("https://www.oegk.at/cdscontent/?contentid=10007.879630&portal=oegkportal")[Anspruch und Antrag auf Kinderbetreuungsgeld – ÖGK]
]


// ============================================================
//  SCHRITT 8
// ============================================================

= Schritt 8: Anspruch auf Partnerschaftsbonus
<step-8>

#lead[
  „Haben die Eltern das Kinderbetreuungsgeld zu annähernd gleichen Teilen
  (50:50 bis 60:40) und mindestens im Ausmaß von je 124 Tagen rechtmäßig und
  tatsächlich bezogen, so gebührt jedem Elternteil auf Antrag nach Ablauf der
  höchstmöglichen Gesamtanspruchsdauer ein Partnerschaftsbonus.“
  (Quelle: ÖGK, April 2026)
]

Aktuell beträgt der Bonus 500 € pro Person (einmalige Auszahlung).

=== Kritischer Kommentar

Der Bonus ist sicherlich ein gutgemeinter Anreiz, bezieht sich meines Wissens
aber nur auf das Kinderbetreuungsgeld. Somit fallen unbezahlte Karenzmonate,
Betreuung während Arbeitslosigkeit o. Ä. aus der Rechnung heraus. Beim
einkommensabhängigen Modell mit nur 14 Monaten Maximalzeit ist es zudem gerade
für Neu-Eltern schwierig, sich direkt ohne Erfahrung für eine
7/7-Monate-Aufteilung zu entscheiden. Bei dieser würde die Neu-Mutter nach 7
Monaten in den Beruf zurückkehren müssen – die Statistik zeigt, dass viele Eltern
sich für 12/2 entscheiden.

#quellen[
  - #link("https://www.oegk.at/cdscontent/?contentid=10007.879642&portal=oegkportal")[Partnerschaftsbonus – Infos und Antrag (ÖGK)]
  - #link("https://www.oesterreich.gv.at/de/themen/familie_und_partnerschaft/finanzielle_unterstuetzungen/3/2/Seite.080631")[Partnerschaftsbonus – oesterreich.gv.at]
]


// ============================================================
//  SCHRITT 9
// ============================================================

#block(breakable: false)[
  = Schritt 9: Pensionssplitting
  <step-9>

  #lead[
    Sprich mit deiner Partnerin über die freiwillige Option des Pensionssplittings.
  ]

  Weiterführende Informationen der Arbeiterkammer:

  #quellen[
    - #link("https://www.arbeiterkammer.at/beratung/arbeitundrecht/pension/pensionshoehe/Kindererziehungszeiten.html#heading_Was_ist_Pensionssplitting_")[Was ist Pensionssplitting? (Kindererziehungszeiten) – Arbeiterkammer]
    - #link("https://stmk.arbeiterkammer.at/beratung/arbeitundrecht/pension/Pensionssplitting.html")[Pensionssplitting – Arbeiterkammer Steiermark]
  ]
]


// ============================================================
//  ABSCHLUSS
// ============================================================

#block(breakable: false)[
  = Archivhinweis & interaktive Werkzeuge

  Dieser Ratgeber ist die Archivfassung der Schritt-für-Schritt-Inhalte von
  karenz-wizard.at. Die nicht-interaktiven Webseiten-Inhalte werden nicht mehr
  online vorgehalten. Die interaktiven Werkzeuge – insbesondere der eaKBG-Planer –
  bleiben auf karenz-wizard.at verfügbar. Alle Angaben ohne Gewähr; Stand:
  Dezember 2026.

  #qrbox("https://karenz-wizard.at/eakbg-planer/")[
    eaKBG-Planer – Karenz interaktiv aufteilen
  ]

  #v(6pt)

  #qrbox("https://karenz-wizard.at/pdf-ratgeber/")[
    Weiterer Ratgeber: Wie man als Vater mehr als zwei Monate Karenz nimmt
  ]

  #v(8pt)

  #hinweisbox("Feedback & Fehler gefunden?")[
    Der Karenz Wizard ist ein privates Hobbyprojekt für mehr Väterbeteiligung und
    Gleichberechtigung. Hinweise auf Fehler im Ratgeber sind sehr willkommen:
    #link("https://github.com/mandrasch/karenz-wizard")[GitHub]
  ]
]
