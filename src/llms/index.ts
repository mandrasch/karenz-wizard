// Builds `/llms.txt` at build time (see src/pages/llms.txt.ts).
//
// The Ratgeber summaries in this folder are a one-time, manually curated port
// from typst/ratgeber-karenzplanung.typ and typst/ratgeber-vaeterkarenz.typ.
// Typst's HTML export is still experimental, so we do not extract from it in
// the build step. If the Typst guides are edited later, update the matching
// Markdown file here as well (see README.md in this folder).
import karenzplanungContent from './ratgeber-karenzplanung.md?raw';
import vaeterkarenzContent from './ratgeber-vaeterkarenz.md?raw';

const SITE = 'https://karenz-wizard.at';

type LinkItem = {
  title: string;
  url: string;
  description: string;
};

type Guide = LinkItem & {
  content: string;
};

const guides: Guide[] = [
  {
    title: 'Gleichberechtigte Karenz-Planung: Schritt für Schritt',
    url: `${SITE}/pdf-ratgeber/ratgeber-karenzplanung.pdf`,
    description:
      'Archivfassung, Stand Dezember 2026. Begleitet werdende Eltern in acht Schritten durch die Karenzplanung in Österreich – von Fristen und Papamonat über eaKBG-Anspruch und Karenzaufteilung bis zu Fremdbetreuung, Antrag und Partnerschaftsbonus.',
    content: karenzplanungContent.trim(),
  },
  {
    title:
      'Wie man als Vater mehr als zwei Monate Karenz nimmt – oder anderweitig mehr Verantwortung übernimmt in den ersten Jahren mit Kind',
    url: `${SITE}/pdf-ratgeber/ratgeber-vaeterkarenz.pdf`,
    description:
      'Entwurf v0.1, Mai 2026. Zeigt Optionen für mehr Väterkarenz in Österreich und erläutert die beiden Modelle des Kinderbetreuungsgelds.',
    content: vaeterkarenzContent.trim(),
  },
];

const siteLinks: LinkItem[] = [
  {
    title: 'Ratgeber & PDF-Downloads',
    url: `${SITE}/pdf-ratgeber/`,
    description: 'Übersicht und Download der beiden PDF-Ratgeber.',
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
    'Der Karenz Wizard ist eine „Hilfe zur Selbsthilfe“ für werdende Väter und Eltern in Österreich, die mehr als die üblichen zwei Monate Karenz planen oder gleichberechtigt Verantwortung für ihr Kind übernehmen möchten. Die beiden PDF-Ratgeber bündeln die Inhalte dauerhaft; der interaktive eaKBG-Planer und die Anspruchsrechner bleiben online.',
    '',
    '## Ratgeber (PDF)',
    '',
    ...guides.map((guide) => `- [${guide.title}](${guide.url}): ${guide.description}`),
    '',
    ...guides.flatMap((guide) => [`### ${guide.title}`, '', guide.content, '']),
    '## Webseite',
    '',
    ...linkList(siteLinks),
    '',
    '## Offizielle Quellen',
    '',
    'Die Ratgeber verweisen auf diese und weitere Quellen. Maßgeblich sind die Angaben der zuständigen Stellen.',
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
