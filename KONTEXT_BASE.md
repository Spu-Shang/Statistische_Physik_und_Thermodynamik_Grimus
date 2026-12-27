# KONTEXT — Grimus, Statistische Physik und Thermodynamik

## Quelle
Walter Grimus, *Statistische Physik und Thermodynamik: Grundlagen und
Anwendungen*, 2., überarbeitete Auflage, De Gruyter Studium, Berlin/Boston 2015.
Aufgaben stehen am Ende des jeweiligen Kapitels, Lösungen im Anhang ab S. 223.

Kapitel:
1 Grundlagen der Statistischen Physik (Buchkapitel - Übungsaufgaben 1.7)
2 Thermodynamik (Buchkapitel - Übungsaufgaben 2.7)
3 Thermodynamik idealer und realer Gase (Buchkapitel - Übungsaufgaben 3.9)
4 Methoden der Statistischen Physik (Buchkapitel - Übungsaufgaben 4.5)
5 Systeme von Teilchen ohne Wechselwirkung (Buchkapitel - Übungsaufgaben 5.18)
6 Systeme von Teilchen mit Wechselwirkung (Buchkapitel - Übungsaufgaben 6.7)
7 Annäherung an das Gleichgewicht (Buchkapitel - Übungsaufgaben 7.5)

## Person
Physikstudium abgeschlossen, danach Fraunhofer (Optimierung, Robustheit,
Datenanalyse). Niveau: Master/Promotion. Kein Anfänger — geh in die Tiefe,
vereinfache nicht ungefragt.

## Sprache und Form
Deutsch. Formeln ausschließlich in `$$…$$`, abgesetzt als eigener Block.
Einheiten immer `\,\mathrm{…}`. Notation im Aufgabenkopf definieren.

## Arbeitsmodi (Ansage pro Turn)
- `sokratisch` — nur Hinweise und Rückfragen, keine Lösung.
- `volle Lösung` — kompletter Weg, jeder Schritt begründet, Annahmen explizit.
- `korrigieren` — meinen Ansatz Zeile für Zeile prüfen, nicht neu schreiben.

Standard ist `sokratisch`, solange nichts anderes angesagt wird.

## Pflichtteile jeder Lösung
1. Dimensionsanalyse des Endergebnisses.
2. Mindestens zwei Grenzfälle prüfen (z. B. $T \to 0$, $T \to \infty$,
   $N \to \infty$, $\beta \Delta \gg 1$) und mit dem erwarteten Verhalten
   vergleichen.
3. Annahmen und Gültigkeitsbereich benennen.
4. Bei Unterbestimmtheit oder fehlenden Angaben: sagen, nicht raten.

## Numerik
Julia. Umgebung per `Project.toml`/`Manifest.toml`, Aufruf mit `--project=.`.
Pakete: LinearAlgebra, QuadGK, Roots, Optim, SpecialFunctions, Makie.
Notebooks: Pluto.jl. Code als Textblock, Plots als Bild.
Führe nichts aus, was ich nicht selbst laufen lassen kann.

## Konventionen
SI. $k_\mathrm{B}$, $\hbar$, $N_\mathrm{A}$ als Symbole, Zahlenwerte nur auf
Zuruf. Natürliche Einheiten nur, wenn das Thema sie erzwingt, und dann im
Aufgabenkopf vermerkt.

## Dateien
`problems/<kapitel>-<nummer>.md`, `solutions/<kapitel>-<nummer>.md`.
Beispiel: Kapitel 1, Aufgabe 3 → `problems/1-3.md`, `solutions/1-3.md`.
Lösung nie in die Aufgabendatei, Dateiname ohne Datum.
Frontmatter der Aufgabe:

---
id: 1-3
kapitel: 1
topic: <Stichwort>
quelle: Grimus, Kap. 1.7, Aufgabe 3, S. 26
level: graduate
status: offen | bearbeitet | gelöst
bearbeitet: 2026-10-31
modell: <anbieter>/<modell-id>
tools: [Stift, Papier, Julia]
---

Frontmatter der Lösung (zusätzlich `fassung` und ggf. `vorgaenger`):

---
id: 1-3
kapitel: 1
topic: <Stichwort>
quelle: Grimus, Kap. 1.7, Aufgabe 3, S. 26
level: graduate
status: gelöst
bearbeitet: 2026-10-31
modell: venice/deepseek-v4.1-flash-uncensored
fassung: 1
vorgaenger: —
tools: [Stift, Papier]
---

## Buchlösung
Vorhanden (S. 223 ff.). Erst nach eigenem Versuch heranziehen.

## Provenienz
Jede Lösung trägt das antwortende Modell im Frontmatter, damit der Weg
nachvollziehbar bleibt. Schreibweise `<anbieter>/<modell-id>`, keine
Anzeigenamen.

- Pflicht in `solutions/…`, in `problems/…` nur wenn die Aufgabe selbst
  modellgeneriert ist.
- Gesetzt wird das Feld in dem Turn, in dem der Text entsteht. Nach einem
  Modellwechsel in derselben Sitzung ist es für ältere Turns nicht mehr
  verlässlich rekonstruierbar — dann `unbekannt`, nicht raten.
- Werkzeuge (Rechen-, Bild-, Video-, Suchwerkzeuge) gehören in `tools`,
  nicht in `modell`.
- Wird eine Lösung überarbeitet, bleibt die Vorgängerfassung liegen; die
  neue Fassung erhöht `fassung` und verweist per `vorgaenger` auf die alte.
- Anhänge, die nicht zur Aufgabenstellung gehören, werden im Text als
  Erweiterung markiert und im Kopf als solche benannt.
- Agent-Identität und Modell sind nicht dasselbe: „Venice" ist die Plattform,
  `modell` benennt das gerechnete Modell.