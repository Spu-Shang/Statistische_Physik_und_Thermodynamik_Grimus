# QMC-Gesprächsnotizen

Thema: Quanten-Monte-Carlo — Anwendungsfelder, Einordnung, Einarbeitungsliteratur
Datum: 2026-12-04

---

## Frage 1

Ich wollte mich ein wenig über Physik unterhalten. Insbesondere wollte ich heute über die Quantum Monte Carlo Methode (QMC) sprechen. In welchen Feldern wird QMC verwendet? Wie verhält es sich mit dem Einsatz in der korrelierten Festkörperphysik zur Grundzustandsberechnung? Und wie ordnet man das in verwandte Verfahren ein? Das ist ein komplementäres Verfahren zu Störungsrechnungen, Renormierung, exakter Diagonalisierung und weiteren Verfahren, nicht? Ich denke mal, die Methode wird noch benutzt und es werden Veröffentlichungen dazu veröffentlicht?

## Antwort 1

Gute Wahl des Themas — und ja, die Methode ist alles andere als ein historisches Relikt. Aber bevor wir einsteigen, lohnt sich eine Begriffsklärung, weil "QMC" keine einzelne Methode ist, sondern eine ganze Familie stochastischer Projektions- und Samplingverfahren mit sehr unterschiedlichen Eigenschaften.

### Was unter QMC firmiert

Die Bezeichnung umfasst unter anderem:

- **Variations-Monte-Carlo (VMC)** und **Diffusions-Monte-Carlo (DMC)** bzw. **Green's-function MC (GFMC)** — Projektion in imaginäre Zeit auf einen Grundzustand, mit Fixknoten-Näherung bei Fermionen
- **Auxiliary-field QMC (AFQMC)** — Hubbard-Stratonovich-Zerlegung des Wechselwirkungsterms, Slater-Determinanten als Walkern, constrained-path bzw. phaseless approximation
- **Determinanten-QMC (DQMC)** und **Stochastic Series Expansion (SSE)** — endliche Temperaturen, Weltlinien-/Konfigurationssampling
- **Pfadintegral-MC (PIMC)**, inklusive Ring-Polymer-Methoden für Kernquanteneffekte
- **Continuous-time QMC (CT-HYB, CT-AUX)** — Weltlinien-Diagramme, heute der Standard-Impurity-Solver in der DMFT
- **Full-CI-QMC (FCIQMC)** und **Coupled-Cluster-MC (CCMC)** — Besetzungszahlraum, Quantum-Chemistry- und Kernstruktur-Kontext
- **Diagrammatisches MC** — Resummation von Diagrammreihen mit stochastischer Abschätzung

Dazu kommt **Hybrid-MC in der Gittereichtheorie**, also faktisch Lattice-QCD — gemessen an Rechenstunden der mit Abstand größte QMC-Einsatz weltweit.

### Felder

Die realen Anwendungsfelder sind entsprechend breit und gehen weit über Festkörperphysik hinaus: Quantenchemie (Elektronenstruktur kleiner Moleküle, Reaktionsbarrieren, Nichtgleichgewicht), Kernphysik (leichte Kerne mit realistischen Wechselwirkungen, Neutronenmaterie und Zustandsgleichung für Neutronensterne), Kernstruktur neuerdings auch mit FCIQMC, Materie unter Extrembedingungen (Hochdruckwasserstoff, Wasserstoffsulfid, Warm Dense Matter), ultrakalte Gase und optische Gitter, Quantenfluide (Helium-4, Cluster, Quantenpunktkontakte), Exzitonen, Polaronen, Defekt- und Oberflächenenergetik, Spinflüssigkeiten und frustrierte Magnete, Elektronengas und Wigner-Kristallisation. In der Festkörperphysik dient QMC außerdem systematisch als Benchmark für DFT+U, GW, RPA und DMFT.

### Korrelierte Festkörperphysik und Grundzustand

Hier ist die Antwort differenziert. Für **Gitterfermionenmodelle** — Hubbard, t-J, Kondo-Gitter — ist AFQMC (Grundzustand, T=0) bzw. DQMC (endliche T) ein Standardwerkzeug, und zwar nicht als Randerscheinung: Es liefert Referenzdaten für Halbfüllung, Dotierung, Mott-Übergänge und Superfluidität, an denen sich DMFT, Tensornetzwerke und Cluster-Näherungen messen lassen müssen. Für **reale Materialien** läuft das über DMC oder AFQMC mit Pseudopotentialen, wo es dort, wo es funktioniert, die genauesten verfügbaren Grundzustandsenergien liefert.

Der Preis ist der **Vorzeichen- bzw. Phasenfehler**. Die constrained-path- und Fixknoten-Näherungen sind keine Kosmetik, sondern der eigentliche Knackpunkt: Sie erzeugen einen systematischen Bias, der sich nur durch aufwendige Release-node- oder Transient-Estimation-Extrapolationen kontrollieren lässt. DMC mit Fixknoten ist dabei immerhin variationell, also eine obere Schranke; constrained-path-AFQMC ist es nicht. Bei frustrierten Systemen, starker Dotierung, tiefen Temperaturen und schweren Fermionen wird das Sign-Problem schnell exponentiell, und Troyer und Wiese haben gezeigt, dass es im Allgemeinen NP-schwer ist (arXiv:cond-mat/0408370, PRL 94, 170201 (2005)) — es gibt keinen generischen Ausweg, nur basis- und modellabhängige Tricks. Dazu kommen technische Fallstricke: Nichtlokalität der Pseudopotentiale mit Lokalitätsnäherung, schlecht konditionierte Knoten bei Übergangsmetallen und f-Elektronen, unendliche Varianz bei Kräften.

### Einordnung

Ihre Einordnung als "komplementär" ist für Störungstheorie und Renormierung richtig — QMC ist nichtperturbativ und teilt mit fRG oder RPA nichts außer dem Zielobjekt. Gegenüber **exakter Diagonalisierung** ist es aber weniger komplementär als substitutiv: Beide sind nichtperturbative numerische Zugänge zur selben Größe, nur mit völlig verschiedenem Skalierungs- und Fehlerprofil. ED ist exakt, aber auf $$N \sim 20\text{–}40$$ Orbitale begrenzt; QMC kommt deutlich weiter, zahlt aber mit statistischem Rauschen ($$\propto 1/\sqrt{N_\text{samples}}$$) und systematischem Bias.

| Verfahren | Skalierung | Fehlerart | Rolle |
|---|---|---|---|
| QMC | polynomiell bis exponentiell (Sign-Problem) | statistisch + Fixknoten/constrained-path-Bias | Referenz für große Systeme, 2D/3D |
| ED / Lanczos | exponentiell im Hilbertraum | exakt (bis Entartung) | kleine Cluster, Spektren |
| DMRG / MPS | $$\mathcal{O}(D^3)$$, D nach Flächengesetz | Trunkierungsfehler | 1D/quasi-1D, sign-problemfrei |
| Störungstheorie | polynomiell | Reihenkonvergenz | schwache Kopplung, analytisch |
| RG / fRG | polynomiell | Trunkierung | Skalentrennung, Phasendiagramme |
| DMFT (+CT-QMC-Solver) | polynomiell | Hybridisierungsnäherung | lokale Korrelationen, Spektralfunktionen |
| Coupled Cluster | polynomiell | Cluster-Trunkierung | Moleküle, Nichtmetalle |
| Neural Quantum States | modellabhängig | Optimierungs-/Ausdrucksbias | variational, sign-problemfrei formulierbar |

Interessant ist, dass QMC nicht nur Konkurrent, sondern auch **Bauteil** anderer Methoden ist: CT-HYB/CT-AUX sind QMC-Varianten und stecken als Impurity-Solver mitten in DMFT und Cluster-DMFT. Die Grenze zwischen "komplementär" und "eingebettet" verläuft also quer zur Methodenklassifikation.

### Wird es noch benutzt?

Massiv. Allein 2025/2026 erschienen Arbeiten zu stochastisch implementierten korrelierten Trial-Wellenfunktionen in AFQMC (arXiv:2505.18519), zu ab-initio-AFQMC im thermodynamischen Limes für isolierende, metallische und stark korrelierte Festkörper (arXiv:2602.16679), zu AFQMC auf Quantenhardware via Unitary Dilation (arXiv:2603.11197) und zu FCIQMC in der Kernstruktur (arXiv:2606.22341, arXiv:2607.05525). Das Sign-Problem-Thema wurde 2024 in Nature 630, 59 verhandelt. Die DMC-Linie in der Hochdruckphysik läuft über Codebasen wie CASINO weiter (arXiv:2003.06506). Es gibt ganze Konsortien, die AFQMC als Benchmark-Infrastruktur betreiben.

Meine Einschätzung: QMC ist dort am stärksten, wo man große Systeme in 2D/3D braucht und bereit ist, den Bias zu kontrollieren — und dort am schwächsten, wo das Sign-Problem zuschlägt oder man exakte Spektren und Wellenfunktionen braucht. Die "komplementär"-Formel trägt gegenüber analytischen Näherungen, weniger gegenüber anderen Numerikern. Wenn Sie an einem konkreten Modell oder Material interessiert sind, kann man das deutlich schärfer diskutieren — inklusive der Frage, welcher Algorithmus dort überhaupt noch kontrollierbar ist.

---

## Frage 2

Danke. Schöne Zusammenfassung. Du hast auch zu Beginn gleich einen Blick auf die möglichen Domänen für die Anwendung von QMC geworfen und die Möglichkeiten sind breit. Ich wollte mich ein wenig in QMC einarbeiten und wollte dich nach Review- oder Buchempfehlungen fragen. Da war mir aber der Zoo an Verfahren noch nicht klar. Könntest du aber trotzdem versuchen einige Bücher und Review paper zu empfehlen, wenn man in die Methode einsteigen will? Es sollte ja einheitliche Prinzipien geben, die man vermitteln kann. Und dann weitere Bücher (und Reviews) empfehlen, wenn man dann an einer bestimmten Variante mehr intressiert ist? Wenn du Bücher empfiehlst, könntest du auch darauf eingehen, ob Übungsaufagen enthalten sind (Ich denke nämlich "Übung macht den Meister XD")? Ich hoffe, die Frage ist nicht zu komisch.

## Antwort 2

Übungen machen tatsächlich den Meister — bei QMC mehr als in fast jedem anderen Feld, weil die Fehler, die man macht, statistisch und systematisch sind und sich nur durch eigene Implementierung zeigen. Zur Frage nach einheitlichen Prinzipien: Ja, die gibt es, und sie sind sogar sehr klar umrissen — Markov-Ketten und detailliertes Gleichgewicht, Importance Sampling, Projektion in imaginäre Zeit als Potenzmethode auf $$e^{-\beta \hat H}$$, variationelle Schranken, Autokorrelations- und Fehleranalyse, und als Querschnittsproblem das Vorzeichenproblem. Genau deshalb ist ein allgemeiner Einstieg sinnvoll, bevor man sich in eine Variante verbeißt.

Eine Warnung vorweg: Es gibt kein Buch, das "QMC" als Ganzes gut und aktuell lehrt. Die Literatur ist in Quantenchemie, Kernphysik, Festkörperphysik und Gittereichtheorie getrennt und weitgehend inkompatibel in Notation und Konventionen. Die algorithmischen Teile von Reviews veralten schnell, die prinzipiellen Teile bleiben gültig. Planen Sie also zwei Schichten: Grundlagen solide, Variante gezielt.

### Schicht 1 — Monte Carlo und variationelle Prinzipien

Hier gibt es tatsächlich Lehrbücher mit Aufgaben, und zwar gute:

- **Werner Krauth, *Statistical Mechanics: Algorithms and Computations* (Oxford, 2006)** — das beste Buch für Ihren Zweck. Markov-Ketten, detailliertes Gleichgewicht, Pfadintegrale, PIMC, alles mit Aufgaben und Code. Sehr direkt, sehr lehrreich, gelegentlich eigenwillig.
- **Kurt Binder & Dieter Heermann, *Monte Carlo Simulation in Statistical Physics* (Springer)** — klassisch, enthält ein Kapitel zu Quanten-MC (Weltlinien), und die Aufgaben haben **Lösungen im Anhang**. Ideal zum Selbststudium, weil man sich kontrollieren kann.
- **David Landau & Kurt Binder, *A Guide to Monte Carlo Simulations in Statistical Physics* (Cambridge)** — breiter, ebenfalls mit Aufgaben, inklusive Quanten-Monte-Carlo-Kapiteln.
- **Malvin Kalos & Paula Whitlock, *Monte Carlo Methods, Vol. 1* (Wiley, 1986)** — älter, aber mit Aufgaben und der saubersten Einführung in Projektionsmethoden.

### Schicht 2 — QMC-spezifisch, allgemein

- **Brian Hammond, William Lester, Peter Reynolds, *Monte Carlo Methods in Ab Initio Quantum Chemistry* (World Scientific, 1994)** — für einen Einstieg genau richtig gebaut: explizite Algorithmen, Aufgaben, weiterführende Literatur und Referenzen **am Ende jedes Kapitels**, plus ein Beispiel-DMC-Programm im Anhang. Das ist das einzige QMC-Buch, das didaktisch konsequent als Kursbuch angelegt ist. Weltbild von 1994, aber die Grundlagen (Wichtungsfunktionen, VMC, Fermionenbehandlung) sind zeitlos.
- **Bill Foulkes, Lubos Mitas, Richard Needs, Guna Rajagopal, "Quantum Monte Carlo simulations of solids", Rev. Mod. Phys. 73, 33 (2001)** — der Standard-Einstieg für kontinuierliche QMC in Festkörpern. Alt, aber konzeptionell präzise; unbedingt zusammen mit dem aktuelleren CASINO-Artikel lesen: https://arxiv.org/abs/2003.06506
- **James Anderson, *Quantum Monte Carlo: Origins, Development, Applications* (Oxford, 2007)** — Reprint-Sammlung mit Kommentaren. Gut, um zu verstehen, warum bestimmte Konventionen so sind, wie sie sind.
- **Nightingale & Umrigar (Hrsg.), *Quantum Monte Carlo Methods in Physics and Chemistry* (Kluwer, 1999)** — NATO-ASI-Band, ungleichmäßig, aber mehrere Kapitel sind exzellent.

### Schicht 3 — variantenspezifisch

**Gitterfermionen und korrelierte Systeme (Ihr Ausgangsinteresse):**

- **Federico Becca & Sandro Sorella, *Quantum Monte Carlo Approaches for Correlated Systems* (Cambridge, 2017)** — das Referenzwerk. VMC, Langevin-Dynamik, Fixknoten, AFQMC, Reptation, alles dicht hergeleitet, mit Anhang zu Zufallszahlen. **Keine Aufgabensätze** — man muss die Ableitungen selbst nachrechnen, was hier ohnehin der einzige Weg ist: https://www.cambridge.org/core/books/quantum-monte-carlo-approaches-for-correlated-systems/EB88C86BD9553A0738BDAE400D0B2900
- **Anders Sandvik, "Computational Studies of Quantum Spin Systems", AIP Conf. Proc. 1297, 135 (2010)** — Vorlesungsnotizen zu SSE, sehr klar, mit konkreten Algorithmen. Als arXiv-Preprint frei verfügbar.
- **Shiwei Zhang, "Auxiliary-Field Quantum Monte Carlo for Correlated Electron Systems"** — Jülich-Vorlesungsskript, kostenlos: https://www.cond-mat.de/events/correl13/manuscripts/zhang.pdf. Dazu der Springer-Übersichtsartikel "Ab Initio Electronic Structure Calculations by Auxiliary-Field Quantum Monte Carlo".

**Quantenchemie / FCIQMC:**

- **George Booth, Alex Thom, Ali Alavi, J. Chem. Phys. 131, 054106 (2009)** — die Originalarbeit; danach die Reviews von Alavi und Thom zur i-FCIQMC und Transkorrelation.
- **Austin, Zubarev, Lester, "Quantum Monte Carlo and related approaches", Chem. Rev. 112, 263 (2012)** — Überblick mit Anwendungsbezug.

**DMFT und Impurity-Solver:**

- **Emanuel Gull, Andrew Millis, Alexander Lichtenstein, Alexey Rubtsov, Matthias Troyer, Philipp Werner, "Continuous-time Monte Carlo methods for quantum impurity models", Rev. Mod. Phys. 83, 349 (2011)** — die Referenz zu CT-HYB und CT-AUX.
- **Georges, Kotliar, Krauth, Rozenberg, Rev. Mod. Phys. 68, 13 (1996)** — DMFT-Grundlagen, inklusive QMC-Solver.

**Pfadintegrale / bosonische Quantenfluide:**

- **David Ceperley, "Path integrals in the theory of condensed helium", Rev. Mod. Phys. 67, 279 (1995)** — Maßstab setzend, auch für die Permutations- und Knotenthematik.

**Kernphysik:**

- **Joe Carlson et al., "Quantum Monte Carlo methods for nuclear physics", Rev. Mod. Phys. 87, 1067 (2015)**.

**Gittereichtheorie / Lattice QCD:**

- **Christof Gattringer & Christian Lang, *Quantum Chromodynamics on the Lattice* (Springer LNP 788, 2010)** — sehr didaktisch, Schritt für Schritt, mit Metropolis, HMC und Pseudofermionen. Keine durchgängigen Aufgabensätze, aber ein Abschnitt mit numerischen Übungen im MC-Kapitel: https://link.springer.com/book/10.1007/978-3-642-01850-3

**Vorzeichenproblem (als Querschnittsthema):**

- **Matthias Troyer & Uwe-Jens Wiese, PRL 94, 170201 (2005)**, Preprint: https://arxiv.org/abs/cond-mat/0408370 — die NP-Schwere-Aussage. Danach die neueren Arbeiten zur basisabhängigen Vermeidbarkeit, u.a. Nature 630, 59 (2024).

**Maschinelles Lernen / Neural Quantum States:**

- **Giuseppe Carleo & Matthias Troyer, Science 355, 602 (2017)** — Startpunkt; danach die neueren Übersichten zu NQS, und das Becca-Sorella-Kapitel zu variationellen Ansätzen als Kontrast.

### Praktischer Pfad

Wenn Sie wirklich einsteigen wollen, würde ich nicht mit einem QMC-Buch beginnen, sondern mit vier Mini-Projekten, in dieser Reihenfolge:

1. Metropolis auf dem 2D-Ising-Modell, mit Binder-Kumulanten und sauberer Autokorrelationsanalyse
2. VMC für ein Zwei-Elektronen-System mit Jastrow-Faktor, inklusive Varianzminimierung
3. PIMC für einen anharmonischen Oszillator, inklusive Trotter-Skalierung
4. FCIQMC auf einem winzigen Hilbertraum, wo Sie gegen ED prüfen können

Erst danach lohnt die Spezialisierung, und dann gezielt über Becca/Sorella bzw. CASINO.

Zwei Dinge, die in der Buchliteratur durchweg unterbelichtet sind und die Sie sich separat erarbeiten müssen: die **systematische Fehlerkontrolle** bei Fixknoten- und constrained-path-Rechnungen (Knotenkonvergenz, Release-node, Trial-Wellenfunktions-Abhängigkeit) und die **Fehleranalyse korrelierter Daten** (Blocking, Jackknife, Bias bei nichtlinearen Schätzern). Das ist der Teil, an dem schlechte QMC-Praxis scheitert, und es gibt dafür kein gutes Lehrbuch — nur CASINO-Manual, Statistikliteratur und Übung.