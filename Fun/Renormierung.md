# Renormierung: Domänen, Verfahren, Einstiegsliteratur

*Gesprächsmitschrift, 03.12.2026*

## 1. Ausgangsfrage

In welchen Feldern wird Renormierung (RG) verwendet? Wie verhält es sich mit
dem Einsatz in der korrelierten Festkörperphysik zur Grundzustandsberechnung?
Und wie ordnet man das in verwandte Verfahren ein?

## 2. Kurzantwort: Was RG ist

RG ist kein einheitliches Rechenrezept, sondern ein Denkrahmen: kurzwellige
Freiheitsgrade werden ausintegriert, Längen und Energien umskaliert, und man
verfolgt, wie die Kopplungen dabei fließen. Die Physik steckt in Fixpunkten
und in der Unterscheidung relevanter, marginaler und irrelevanter Operatoren.

Zwei Traditionen sind zu unterscheiden:

- **Kontinuierliche UV-Renormierung** (QFT): Divergenzen, laufende Kopplungen,
  effektive Feldtheorien, Operatorproduktentwicklung.
- **Wilson'sche Renormierung**: Koarse-Graining, Block-Spins, Fixpunktanalyse,
  Universalitätsklassen.

## 3. Domänen

- **QFT / Teilchenphysik**: asymptotische Freiheit, effektive Feldtheorien,
  Wilson-Koeffizienten.
- **Statistische Physik**: kritische Phänomene, Skaleninvarianz,
  Universalitätsklassen, Perkolation, Polymere.
- **Kondensierte Materie / Quantenvielteilchen**: Kondo-Problem,
  Luttinger-Flüssigkeiten, Quantenphasenübergänge, Anderson-Lokalisierung,
  Quanten-Hall-Übergänge, topologische Übergänge.
- **Außerhalb der Physik**: Turbulenz, dynamische Systeme (Feigenbaum),
  numerische Coarse-Graining-Verfahren.

## 4. RG-Verfahren in korrelierten Systemen

Wichtige Einschränkung: RG ist **kein universeller Grundzustandslöser**. Die
Verfahren nutzen aus, dass die Niedrigenergiephysik von wenigen relevanten
Freiheitsgraden getragen wird. Wo kein kleiner Parameter und keine
Skalenhierarchie existiert, verlieren sie an Boden.

- **NRG** (Wilson 1975): logarithmische Diskretisierung des Bades, iteratives
  Tridiagonalisieren, Mitführen der niedrigsten Zustände. Löst das
  Kondo-Problem, liefert Impurity-Spektren und Thermodynamik. Grenze: im
  Wesentlichen auf Störstellenmodelle beschränkt.
- **fRG**: Kopplungsflüsse in Diagrammtrunkierungen, auch für Gitterfermionen
  und Nichtgleichgewicht. Approximativ, systematisch verbesserbar.
- **DMRG** (White 1992): Nachfolger von NRG, heute als variationsoptimierte MPS
  formuliert. Exzellent in 1D und Streifen (Flächengesetz), teuer in 2D.
- **Tensor-RG** (TRG/HOTRG/MERA): Koarse-Graining von Zustandssummen bzw.
  hierarchische Ansatzgitter.

## 5. Einordnung in Nachbarverfahren

| Kategorie | Beispiele | Zugang | Typische Grenze |
|---|---|---|---|
| Variationsverfahren | DMRG/MPS, VMC, Coupled Cluster, neuronale Quantenzustände | Energie von oben minimieren | Ansatz-Bias, 2D-Skalierung |
| Stochastisch | QMC, Pfadintegral | exakt bis auf Statistik | Vorzeichenproblem |
| Selbstkonsistent / Mittelwert | Hartree-Fock, DMFT, Slave-Boson | effektives Einteilchenbild | nichtlokale Korrelationen |
| Exakt, klein | ED, Lanczos | volle Diagonalisierung | exponentielle Wand |
| RG-artig | NRG, fRG, Tensor-RG | Skalen separieren | Trunkierung, Modellklasse |
| Tensor-Netzwerke | MPS, PEPS, MERA | Verschränkungsstruktur | Bond-Dimension, 2D-Kosten |

RG sitzt nicht als Konkurrent zu QMC oder DMRG in dieser Landschaft, sondern
als eigene Achse: Sie liefert effektive Theorien, Skalenverhalten und
Fixpunktstruktur — und die Sprache, in der begründet wird, warum ein Modell
überhaupt auf wenige Parameter reduzierbar ist.

## 6. Literaturempfehlung: Domänen, mit Aufgaben

| Werk | Charakter | Aufgaben |
|---|---|---|
| Sethna, *Statistical Mechanics*, Kap. 12 | kostenloser Entwurf, RG an Ising/Perkolation | ja, inkl. Computerübungen |
| Cardy, *Scaling and Renormalization in Statistical Physics* | didaktisch bestes Buch, real-space RG | ja |
| Goldenfeld, *Lectures on Phase Transitions and the RG* | breit, historisch | ja |
| Nishimori & Ortiz, *Elements of Phase Transitions and Critical Phenomena* | strenger, modern | ja |
| Altland & Simons, *Condensed Matter Field Theory* | Feldtheorie in der CM, hart | ja |
| Sachdev, *Quantum Phase Transitions* | RG an Quantenphasenübergängen | teils |
| Peskin & Schroeder / Schwartz, *QFT* | QFT-Route | ja (Schwartz besser) |

Kurz und explizit zum Einstieg in die Idee: Delamotte, „A hint of
renormalization", Am. J. Phys. 72, 170 (2004).
Historisch: Wilson & Kogut, Phys. Rep. 12, 75 (1974).

Links:
- Sethna, Übungen: https://sethna.lassp.cornell.edu/StatMech/NewStatMechExercises.pdf
- Sethna, Computer Exercises: http://pages.physics.cornell.edu/~sethna/StatMech/ComputerExercises.html

## 7. Literaturempfehlung: Verfahren

- **NRG:** Bulla, Costi, Pruschke, Rev. Mod. Phys. 80, 395 (2008),
  https://arxiv.org/abs/cond-mat/0701105 — Einstieg; Code: NRG Ljubljana,
  https://nrgljubljana.ijs.si/NRG/ ; Hintergrund: Hewson, *The Kondo Problem
  to Heavy Fermions*.
- **fRG:** Metzner, Salmhofer, Honerkamp, Meden, Schönhammer,
  Rev. Mod. Phys. 84, 299 (2012), https://arxiv.org/abs/1105.5289 ;
  Lehrbuch mit Aufgaben: Kopietz, Bartosch, Schütz, *Introduction to the
  Functional Renormalization Group*.
- **DMRG/MPS:** Schollwöck, Ann. Phys. 326, 96 (2011),
  https://arxiv.org/abs/1008.3477 ; praktisch: TeNPy (https://tenpy.readthedocs.io),
  ITensor, https://tensornetwork.org ; Lehrbuch: Xiang, *Density Matrix and
  Tensor Network Renormalization*.
- **Tensor-RG:** Levin & Nave, PRL 99, 120601 (2007),
  https://arxiv.org/abs/cond-mat/0611687 , https://tensornetwork.org/trg/ ;
  Überbau: Silvi et al., *The Tensor Networks Anthology*,
  https://arxiv.org/abs/1710.03733 .

## 8. Fahrplan

1. **Grundlagen, zwei Wochen:** Sethna Kap. 12 (vorhanden) bzw. Cardy Kap. 1–3.
   Ziel: Fixpunkte, relevante/irrelevante Operatoren, warum Skaleninvarianz
   Exponenten festlegt.
2. **Kontinuierliche Variante:** Delamotte, dann ein RG-Kapitel bei
   Altland-Simons. Momentum-Shell statt Block-Spin, gleiche Struktur.
3. **Ein Verfahren, ein Modell:** NRG am Einzelimpuls-Anderson-Modell mit dem
   Ljubljana-Code. Kürzester Weg zu einem interpretierbaren Ergebnis.
4. **Erst danach** die Reviews; DMRG erst mit einem 1D-System, an dem die
   Bond-Dimension klein bleibt.

## 9. Warnungen

- fRG und Tensor-RG sind die beiden Verfahren, bei denen Selbststudium am
  häufigsten in stille Fehler läuft: dort in die Trunkierung bzw. die
  Bond-Dimension. Referenzwerte und Gegenlesen einplanen.
- Deutschsprachiges didaktisches Material ist dünn; die Anwendungsliteratur
  ist praktisch komplett englisch.