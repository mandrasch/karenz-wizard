// Builds `/llms.txt` and `/llms-full.txt` at build time
// (see src/pages/llms.txt.ts and src/pages/llms-full.txt.ts).
//
// The Ratgeber files in this folder are a one-time, manual port from
// typst/ratgeber-vaeterkarenz.typ. Typst's HTML export is still experimental
// (and drops grid content such as QR boxes), so we do not extract from it in
// the build step. If the Typst guide is edited later, update the matching
// Markdown files here as well (see README.md in this folder).
import vaeterkarenzContent from './ratgeber-vaeterkarenz.md?raw';
import vaeterkarenzFullContent from './ratgeber-vaeterkarenz-full.md?raw';

const SITE = 'https://karenz-wizard.at';
const RATGEBER_PDF_URL = `${SITE}/pdf-ratgeber/ratgeber-vaeterkarenz.pdf`;
const RATGEBER_TITLE =
  'Wie man als Vater mehr als zwei Monate Karenz nimmt – oder anderweitig mehr Verantwortung übernimmt in den ersten Jahren mit Kind';

type LinkItem = {
  title: string;
  url: string;
  description: string;
};

const siteLinks: LinkItem[] = [
  {
    title: 'Ratgeber & PDF-Download',
    url: `${SITE}/pdf-ratgeber/`,
    description: 'Übersicht und Download des PDF-Ratgebers.',
  },
  {
    title: 'Die Schritte im Überblick',
    url: `${SITE}/schritte-im-ueberblick/`,
    description:
      'Schritt-für-Schritt-Übersicht zu Karenz, Kinderbetreuungsgeld und Väterbeteiligung.',
  },
  {
    title: 'eaKBG-Planer',
    url: `${SITE}/eakbg-planer/`,
    description:
      'Interaktiver Prototyp zur Aufteilung der Karenzmonate beim einkommensabhängigen Kinderbetreuungsgeld.',
  },
  {
    title: 'eaKBG-Anspruch & Stichtag',
    url: `${SITE}/eakbg-anspruch/`,
    description:
      'Interaktiver Rechner zur 182-Tage-Regel für das einkommensabhängige Kinderbetreuungsgeld.',
  },
  {
    title: 'Familienzeitbonus-Anspruch',
    url: `${SITE}/fzb-anspruch/`,
    description: 'Interaktiver Rechner zu Anspruch und Stichtag für den Papamonat.',
  },
  {
    title: 'Bye Bye, Karenz Wizard!',
    url: `${SITE}/blog/bye-bye-karenz-wizard/`,
    description:
      'Abschiedsbeitrag: Warum das Projekt eingestellt wurde und was als Archiv verfügbar bleibt.',
  },
  {
    title: 'Über das Projekt',
    url: `${SITE}/ueber/`,
    description: 'Hintergrund, Ziele und Entstehungsgeschichte des Karenz Wizards.',
  },
  {
    title: 'Impressum & Datenschutz',
    url: `${SITE}/impressum-datenschutz/`,
    description: 'Rechtliche Angaben und Datenschutzhinweise.',
  },
];

const officialSources: LinkItem[] = [
  {
    title: 'AK Elternkalender',
    url: 'https://elternkalender.arbeiterkammer.at/',
    description: 'Interaktiver Fristenkalender der Arbeiterkammer.',
  },
  {
    title: 'Arbeiterkammer: Kinderbetreuungsgeld',
    url: 'https://www.arbeiterkammer.at/kbg',
    description: 'Überblick zu einkommensabhängigem und pauschalem Kinderbetreuungsgeld.',
  },
  {
    title: 'Arbeiterkammer: Papamonat und Familienzeitbonus',
    url: 'https://www.arbeiterkammer.at/papamonat',
    description: 'Informationen zu Freistellung, Förderung und Vorankündigung.',
  },
  {
    title: 'Arbeiterkammer: Elternteilzeit',
    url: 'https://arbeiterkammer.at/elternteilzeit',
    description: 'Voraussetzungen, Arbeitszeitmodelle und Kündigungsschutz.',
  },
  {
    title: 'ÖGK: Anspruch und Antrag auf Kinderbetreuungsgeld',
    url: 'https://www.oegk.at/cdscontent/?contentid=10007.879630&portal=oegkportal',
    description: 'Antragsformulare und Informationen der Österreichischen Gesundheitskasse.',
  },
  {
    title: 'oesterreich.gv.at: Anspruchsvoraussetzungen Kinderbetreuungsgeld',
    url: 'https://www.oesterreich.gv.at/de/themen/familie_und_partnerschaft/finanzielle_unterstuetzungen/3/2/1/Seite.080614',
    description: 'Allgemeine Voraussetzungen für das einkommensabhängige Kinderbetreuungsgeld.',
  },
  {
    title: 'Bundeskanzleramt: Einkommensabhängiges Kinderbetreuungsgeld',
    url: 'https://www.bundeskanzleramt.gv.at/agenda/familie/kinderbetreuungsgeld/basisinformationen-kinderbetreuungsgeld/einkommensabhaengiges-kinderbetreuungsgeld.html',
    description: 'Details zur 182-Tage-Regel und zur Sonderleistung 1.',
  },
];

const linkList = (items: LinkItem[]) =>
  items.map((item) => `- [${item.title}](${item.url}): ${item.description}`);

export function buildLlmsTxt(): string {
  const lines = [
    '# Karenz Wizard',
    '',
    '> Informationsangebot zur Karenzplanung und Väterkarenz in Österreich. Privates, nichtkommerzielles Projekt von Matthias Andrasch; eingestellt zum 31.12.2026 und als Archiv verfügbar. Keine Rechts-, Steuer- oder Sozialberatung; alle Angaben ohne Gewähr.',
    '',
    'Sprache: Deutsch (Österreich) · Stand: 31. Dezember 2026 · Inhalte unter CC0 / Public Domain',
    '',
    `Der Karenz Wizard ist eine „Hilfe zur Selbsthilfe“ für werdende Väter und Eltern in Österreich, die mehr als die üblichen zwei Monate Karenz planen oder gleichberechtigt Verantwortung für ihr Kind übernehmen möchten. Der PDF-Ratgeber bündelt die Inhalte dauerhaft; der vollständige Ratgebertext steht zusätzlich unter ${SITE}/llms-full.txt bereit. Der interaktive eaKBG-Planer und die Anspruchsrechner bleiben online.`,
    '',
    '## Ratgeber (PDF)',
    '',
    `- [${RATGEBER_TITLE}](${RATGEBER_PDF_URL}): Entwurf v0.1, Mai 2026. Zeigt Optionen für mehr Väterkarenz in Österreich und erläutert die beiden Modelle des Kinderbetreuungsgelds.`,
    '',
    `### ${RATGEBER_TITLE}`,
    '',
    vaeterkarenzContent.trim(),
    '',
    '## Webseite',
    '',
    ...linkList(siteLinks),
    '',
    '## Offizielle Quellen',
    '',
    'Der Ratgeber verweist auf diese und weitere Quellen. Maßgeblich sind die Angaben der zuständigen Stellen.',
    '',
    ...linkList(officialSources),
    '',
    '## Über das Projekt',
    '',
    '- **Name:** Karenz Wizard',
    '- **Website:** https://karenz-wizard.at',
    '- **Autor:** Matthias Andrasch; privates, nichtkommerzielles Hobbyprojekt',
    '- **Status:** Eingestellt zum 31.12.2026; die Inhalte bleiben als Archiv verfügbar',
    '- **Lizenz:** Inhalte unter CC0 / Public Domain (https://creativecommons.org/publicdomain/zero/1.0/); Quellcode unter MIT-Lizenz',
    '- **Quellcode:** https://github.com/mandrasch/karenz-wizard',
    '- **Kontakt:** matthias-andrasch-kontakt@mailbox.org',
    '- **Hinweis:** Keine Rechts-, Steuer- oder Sozialberatung. Alle Angaben ohne Gewähr; für verbindliche Auskünfte wende dich an Arbeiterkammer, ÖGK oder Gewerkschaft/Betriebsrat.',
    '',
  ];

  return lines.join('\n');
}

export function buildLlmsFullTxt(): string {
  const lines = [
    '# Karenz Wizard – Ratgeber-Volltext',
    '',
    `> Volltext des Ratgebers „${RATGEBER_TITLE}“ (Entwurf v0.1, Mai 2026). Privates, nichtkommerzielles Projekt von Matthias Andrasch; eingestellt zum 31.12.2026 und als Archiv verfügbar. Keine Rechts-, Steuer- oder Sozialberatung; alle Angaben ohne Gewähr.`,
    '',
    `Sprache: Deutsch (Österreich) · Stand: 31. Dezember 2026 · PDF: ${RATGEBER_PDF_URL}`,
    '',
    `- **PDF:** [Ratgeber herunterladen](${RATGEBER_PDF_URL})`,
    `- **Übersicht:** [llms.txt](${SITE}/llms.txt)`,
    '- **Autor:** Matthias Andrasch',
    '- **Lizenz:** Inhalte unter CC0 / Public Domain (https://creativecommons.org/publicdomain/zero/1.0/)',
    '- **Hinweis:** Volltext aus den Typst-Quellen des Ratgebers übernommen; Formatierung für Markdown vereinfacht, Links und Inhalte entsprechen dem Ratgeber.',
    '',
    '---',
    '',
    vaeterkarenzFullContent.trim(),
    '',
  ];

  return lines.join('\n');
}
