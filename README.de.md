# Antigravity von den Grundlagen bis zur Projektpraxis – Codelistings

[English](README.md) | [日本語](README.ja.md) | [简体中文](README.zh-CN.md) | [繁體中文](README.zh-TW.md) | Deutsch | [Español](README.es.md)

## Über dieses Buch

Autovervollständigung hilft Ihnen beim Schreiben von Code; eine Agent-Plattform erledigt die Arbeit für Sie: Sie nimmt eine vollständige Aufgabe entgegen, zerlegt sie selbst, führt sie selbst aus, prüft sie selbst und übergibt Ihnen am Ende ein abnahmefähiges Ergebnis. Dieses Buch entwickelt diesen Agent-Arbeitsweg von Google Antigravity: Vier Bände mit 20 Kapiteln machen Plattformverständnis, Ausführungsmodell, Engineering-Einstiegspunkte und Projektpraxis abschnittsweise zu reproduzierbarem, abnahmefähigem Engineering – jedes Kapitel hat mindestens ein reproduzierbares Deliverable (Vergleichstabelle, Entscheidungskarte, Checkliste, SOP, Skript), und Band 4 geht mit einem echten Next.js-Projekt – dem vertikalen Modul „mandantenweite Rechteprüfung + Compliance-Berichte“ der Identitätsplattform – die gesamte Kette über beide Einstiegspunkte CLI und IDE-Erweiterung jeweils einmal durch.

Dieses Buch richtet sich an Ingenieure und unabhängige Entwickler, die von „dialogbasierter Autovervollständigung“ auf „echte Projekte mit einer Agent-Plattform ausliefern“ aufsteigen wollen, sowie an Einsteiger bis Fortgeschrittene, die von kostenlosen Tutorials angelockt, aber an englischer Dokumentation und Netzwerkzugriffsreibung hängen geblieben sind. Das Buch setzt grundlegende Entwicklungserfahrung voraus (Kommandozeile bedienen, Git kennen) und mindestens eine praktische Erfahrung mit KI-Coding-Tools; Programmieren von Grund auf wird nicht gelehrt.

Nach der Lektüre nehmen Sie eine vollständige zweigleisige Arbeitskette mit: eine Umgebungsabnahme-Checkliste, eine Projektsicherheitsgrenzen-Checkliste, eine Befehlsrisiko-Klassifikationstabelle und eine persönliche Abnahme-SOP sowie das gesamte reproduzierbare Vorgehen des durchgehenden Projekts in Band 4 von der Auswahl über das Skelett, die Implementierung bis zur Regressionsabstimmung und der Retrospektive beider Oberflächen – jeder Schritt schließt mit einem Abnahmebeleg ab: Was gebaut ist, ist gebaut; was nicht, dafür gibt das Buch einen Fehlerbehebungspfad.

## Merkmale dieses Buchs

- Ein echtes durchgehendes Projekt durchdringt beide Einstiegspunkte: Der Projektträger ist ein real betriebenes SaaS-Produktfamilien-Repository (Next.js-Form), auf eingefrorene Versionen verwiesen; jedes Kapitel hat ein abnahmefähiges Deliverable – diese Tiefe können kostenlose Tutorials nicht bieten.
- Jedes Kapitel nennt gemessene Version und Datum: Die Plattform hatte in 13 Monaten zwei Hauptversionen, jeder UI-Schritt hat eine Halbwertszeit; das Verhalten im Text richtet sich nach der offiziellen Dokumentation als letzter Quelle – Bücher altern, Methoden nicht.
- Jedes Kapitel hat klare Deliverables: Vergleichstabellen, Entscheidungskarten, Checklisten, SOPs, Skripte. Am Ende jedes Kapitels haben Sie ein weiteres Stück, das Sie in Ihrer eigenen Umgebung reproduzieren können; kritische Umgebungsschritte wurden vor dem Schreiben gemessen, nicht gemessene Stellen ehrlich gekennzeichnet.
- Echte Daten sprechen: Alle Kosten- und Kontingentzahlen im Buch stammen aus echten Verbrauchsaufzeichnungen (keine Schätzungen), nicht gemessene Grenzen werden als gekennzeichnete offene Punkte ehrlich verbucht – keine Auffüllung mit Skript-Ebene-Schlussfolgerungen.
- Leser benachbarter Werkzeuge steigen nahtlos ein: Wer Claude Code oder Cursor nutzt, kann die zweigleisige Arbeitsweise und die Abnahme-SOP des Buchs direkt auf die eigene Toolchain übertragen.

## Fall-Repositories

- saas-identity-platform-nextjs (durchgehendes Projektträger-Repository in Band 4): https://github.com/zcqiand/saas-identity-platform-nextjs
- lab-management-system-nextjs (Träger der kapitelweisen Verifikationsprojekte): https://github.com/zcqiand/lab-management-system-nextjs
- Begleitendes Lieferpaket dieses Buchs: Die lauffähigen Deliverables und Dokumente des durchgehenden Projekts erscheinen mit dem Buch; wie Sie sie erhalten, steht in Kapitel 20 von Band 4.

## Zu den Codelistings

Alle Codelistings dieses Buchs sind in diesem Verzeichnis gesammelt und entsprechen den (Listing N-M)-Überschriftenblöcken im Manuskript.

### Laufzeitumgebung

```bash
- Betriebssystem: Windows 11 (Messumgebung Windows 11 24H2); gemessene Versionen und Daten der beiden Einstiegspunkte CLI und IDE-Erweiterung richten sich nach den in Kapitel 2 im Installationsprotokoll gekennzeichneten Zeitpunkten.
- Technologie-Stack der Fall-Repositories: Next.js 15, React 19, Datenschicht PostgreSQL (über Drizzle ORM); wie die Fall-Repositories gestartet werden, steht in der README des jeweiligen Repositories.
- Offline-Grenze: Die vorausgehenden Messwerte des Buchs stammen aus echten Verbrauchsaufzeichnungen des Autors; die Fall-Repositories werden lokal ausgecheckt und dann gemäß README gestartet; nicht gemessene Stellen werden im Text durch Kennzeichnung ehrlich dargelegt.
```

### Verzeichnisstruktur

```
src/
├── 代码清单2-* … 代码清单19-*   # Kapitel 2–19, insgesamt 10 Listing-Dateien (Namensschema „代码清单N-M_ 描述.扩展名“)
└── extracted_code_manifest.json   # Index aller Listings (title/lang/chapter_file/line/extracted_file/source)
```
