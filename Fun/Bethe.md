# Bethe-Ansatz — Gesprächsnotizen

Thema: Bethe-Ansatz — Anwendungsfelder, Einordnung gegenüber numerischen Verfahren, Einarbeitungsliteratur
Datum: 2026-12-04

---

## Frage 1

Ich möchte das alles nochmal durchspielen für den Bethe-Ansatz. Fangen wir erstmal mit der Übersicht und Einordnung an:
Jetzt wollte ich über den BETHE-Ansatz (BA) sprechen. In welchen Feldern der Physik wird BA verwendet oder kann Anwendung finden? Und wie ordnet man das zu andere Verfahren ein wie QMC, Störungsrechnungen, Renormierung, exakter Diagonalisierung und weiteren Verfahren. Wird dieser Ansatz noch viel benutzt und werden Veröffentlichungen dazu veröffentlicht oder ist das sehr Nische bzw. überholt?

## Antwort 1

Gute Wahl, und ein scharfer Kontrast zu QMC — weil der Bethe-Ansatz kategorial anders funktioniert. Wichtig vorweg: "Bethe-Ansatz" ist kein Näherungsverfahren, sondern eine **exakte Lösungsmethode** für eine sehr spezielle Modellklasse. Das bestimmt die gesamte Einordnung.

Kleine Begriffsabgrenzung: Gemeint ist Hans Bethes Arbeit von 1931 zur linearen Heisenberg-Kette (Z. Phys. 71, 205), nicht die Bethe-Weizsäcker-Massenformel.

### Was der Ansatz ist

Der BA konstruiert Eigenzustände als Überlagerung ebener Wellen mit Zwei-Teilchen-Streuphasen und löst so die Vielteilchen-Schrödingergleichung exakt. Er funktioniert nur, wenn die Streuung **faktorisiert** — wenn also Mehrteilchenstreuung sich in Produkte von Zweiteilchenstreuungen zerlegen lässt. Das ist die Yang-Baxter-Gleichung, und sie ist äquivalent zur Existenz unendlich vieler kommutierender Erhaltungsgrößen.

Die Familie umfasst:

- **Koordinaten-BA** (Originalform) und **algebraischer BA** bzw. Quanten-Inverse-Streuung (Faddeev, Sklyanin, Takhtajan) — algebraische Fassung über Yang-Baxter und Bethe-Vektoren
- **Thermodynamischer BA (TBA)** (Yang-Yang 1969) — exakte Freie Energie bei endlicher Temperatur
- **Genesteter BA** für höhere Symmetrien (SU(N), Hubbard, Kondo)
- **Rand-BA** über Reflexionsgleichungen
- **Off-diagonaler BA** für AdS/CFT-Spektralprobleme
- **Richardson-Gaudin** als SU(2)-Paarungsvariante

Gelöste Modelle: Heisenberg-XXX/XXZ/XYZ, Lieb-Liniger-Bosegas, Gaudin-Yang-Fermigas, 1D-Hubbard (Lieb-Wu), Kondo- und Anderson-Störstelle, Sine-Gordon, Toda, Gaudin-Magnete, sechs- und Achteck-Vertexmodelle, RSOS, Richardson-Paarung.

### Felder

Die Reichweite ist real, aber strukturell eng: **1D-Quantensysteme und 2D-klassische Statistik**, plus einige spezielle Höhersymmetrie- und Spektralprobleme.

- **Kondensierte Materie:** 1D-Quantenmagnete, Spinflüssigkeiten, Luttinger-Flüssigkeiten, Hubbard-Ketten, Quantenstörstellen. Der BA für das Kondo-Modell (Andrei, Wiegmann 1980) war der Beweis, dass die Methode echte, offene Probleme löst — hier die exakte Thermodynamik des Kondo-Problems.
- **Ultrakalte Gase:** 1D-Bosegase (Lieb-Liniger ist mit Cs-Atomen realisiert), Tonks-Girardeau-Gas, Gaudin-Yang-Fermigase, Yang-Yang-Thermodynamik, „quantum Newton's cradle". Aktuell: Anyonisierung von Bosonen in einem spinbehafteten Lieb-Liniger-Gas (Nature, 2025) und der Nachweis von Bethe-Strings (Nat. Commun., 2026).
- **Statistische Physik exakt lösbarer Modelle:** Vertexmodelle, Eis, RSOS, Potts, chirales Potts, Transfermatrix, Ecken-Transfermatrix.
- **Kernphysik und Mesoskopie:** Richardson-Gaudin-Paarung, Senioritätsmodelle, Quantenpunkte und mesoskopische Supraleitung (Reviews: Dukelsky et al., arXiv:1204.2950 und nucl-th/0405011).
- **Mathematische Physik:** Yang-Baxter-Gleichung, Quantengruppen, quantenaffine Algebren, Kristallbasen, Separations-variablen-Methode, Bethe-Algebren.
- **Stringtheorie und Eichtheorie:** Der Dilatationsoperator von planarer $$\mathcal{N}=4$$ SYM ist eine integrable Spin-Kette (BMN), heute behandelt über die Quantum Spectral Curve (Review: arXiv:1911.13065), Hexagon-Approach, Fishnet-Theorien, $$T\bar T$$-Deformationen.
- **Quanteninformation und Nichtgleichgewicht:** Verschränkung in integrablen Modellen, Benchmarking von Quantensimulatoren, Quenches, **generalisierte Hydrodynamik (GHD)**.
- **Metrologie und Quantenthermodynamik:** 1D-Bosegas als Arbeitsmedium in Otto-Zyklen (arXiv:2308.05266).

### Einordnung

Hier liegt der eigentliche Punkt, und er ist unbequem für eine simple Komplementär-Formel: Der BA gehört in eine **andere Kategorie** als QMC, ED und DMRG. Die drei sind numerische Approximationen, die auf beliebige Modelle anwendbar sind. Der BA ist exakt, aber nur auf eine Menge vom Maß null im Modellraum. Er ist also nicht „komplementär" im Sinne eines gleichrangigen Werkzeugs, sondern **Ankerpunkt**: Er liefert die einzigen nichtperturbativen exakten Ergebnisse im thermodynamischen Limes, die es überhaupt gibt.

| Verfahren | Typ | Reichweite | Fehler | Verhältnis zum BA |
|---|---|---|---|---|
| Bethe-Ansatz | exakt, analytisch | nur integrable Modelle, 1D/2D-klassisch | keiner (im Modell) | Referenz, Ausgangspunkt |
| ED / Lanczos | exakt, numerisch | beliebige Modelle, $$N\sim 20\text{–}40$$ | Rand-/Endlichkeit | Fallback bei Nichtintegrabilität |
| QMC | stochastisch | beliebig, alle Dimensionen | statistisch + Fixknoten/Sign | konkurriert in 1D, verliert dort |
| DMRG / MPS | variational | 1D–2D, beliebige Modelle | Trunkierung | konkurriert, liefert aber Observablen |
| Bosonisierung / Luttinger | effektiv | universell, niedrige Energie | Effektivtheorie | baut auf BA-Resultaten auf |
| Störungstheorie | perturbativ | schwache Kopplung | Reihenkonvergenz | BA prüft und ergänzt sie |
| RG / fRG | perturbativ, funktional | beliebig | Trunkierung | integrable Modelle als Fixpunkte |
| TBA / GHD | exakt bzw. hydrodynamisch | integrable Modelle | Euler-Skala, Diffusionskorrekturen | direkte Konsequenz des BA |

Der physikalisch wichtigste Punkt ist die dritte Spalte von unten: Integrable Modelle sind nicht nur Kuriositäten, sondern die **mikroskopische Grundlage der Luttinger-Flüssigkeits-Theorie**. Lieb-Liniger und Heisenberg sind die exakt gelösten Systeme, um die herum bosonisiert wird; jede reale, nichtintegrable Störung (Dimerisierung, Reichweiten, Unordnung, endliche Krümmung des Bandes) wird als perturbative oder RG-Abweichung von einem BA-lösbaren Punkt behandelt. Ähnlich bei GHD: Die TBA liefert die Zustandsdichte, auf der die hydrodynamischen Gleichungen stehen.

Und der zweite Punkt: BA-Resultate sind der **Prüfstein für Numerik**. Wenn ein DMRG-, QMC- oder NQS-Lauf an einem integrablen Punkt nicht das exakte Ergebnis reproduziert, ist die Methode kaputt. Das ist ein echter, harter Nutzen — genau die Rolle, die Sie in der QMC-Diskussion dem Benchmark zugeschrieben haben, nur in der Gegenrichtung.

### Grenzen

Ehrlich benannt:

- **Integrabilität ist fragil.** Jede generische Störung zerstört sie. Der BA löst keine Materialien, sondern Modelle; der Rest ist Projektion und Störungsrechnung.
- **Korrelationsfunktionen sind hart.** Der BA liefert das Spektrum. Für Dynamik und Korrelatoren braucht man Formfaktoren, qKZ-Gleichungen, Leclair-Mussardo-Reihen oder GHD — ein eigener Forschungszweig, nicht ein Nebenprodukt.
- **Keine 2D/3D-Quantenphysik.** Ausnahmen existieren, aber die Regel ist 1D.
- **Numerik steckt drin.** Die Bethe-Gleichungen großer Systeme werden selbst numerisch per Wurzelfindung gelöst, mit eigenen Konditionierungsproblemen. „Exakt" heißt nicht „geschlossen".

### Wird es benutzt?

Ja, und das ist kein Restposten. Belege aus den letzten 24 Monaten: GHD-Perspektivartikel in Phys. Rev. X 15, 010501 (2025); Lieb-Liniger-Übersicht in J. Phys. A (2025, doi 10.1088/1751-8121/ae6428); Anyonisierung von Bosonen mit exakter BA in Nature (2025); Bethe-Strings in Nat. Commun. (2026); Reviews zu dual-unitären Schaltkreisen als exakt lösbarer, nichtintegraber Dynamik (arXiv:2505.11489); Quantum-Spectral-Curve-Arbeiten zu AdS$$_3$$/CFT$$_2$$; dazu die laufende Richardson-Gaudin-Linie in Kernphysik und Mesoskopie.

Aber die ehrliche Antwort auf Ihre Frage: **Es ist eine Nische — eine große, gesunde, spezialisierte, aber eben eine Nische.** Die Community ist klein, die Konferenzen sind eigene, und der BA taucht in der allgemeinen Festkörperliteratur selten als Werkzeug auf, weil die meisten realen Systeme nicht integrabel sind. Ein Teil der AdS/CFT-Integrabilitätsbegeisterung der 2000er ist abgekühlt, nachdem das Spektralproblem prinzipiell gelöst war. „Überholt" ist er trotzdem nicht, und zwar aus einem strukturellen Grund: Solange es keine allgemeine nichtperturbative Methode gibt, bleiben exakt lösbare Modelle die einzige Quelle verlässlicher Wahrheit im thermodynamischen Limes — und damit unersetzlich für die Kalibrierung von Effektivtheorien, Numerik und Quantensimulatoren.

Meine Einschätzung: Der BA ist dort am wertvollsten, wo man ihn nicht als „Methode für alles" missversteht, sondern als Präzisionsinstrument für den Modellbau und als Kontrollinstanz. Wer ihn lernt, lernt außerdem sehr viel über Quantenmaterie im Allgemeinen — Yang-Baxter, Faktorisierung, TBA sind Denkwerkzeuge, die auch außerhalb der Integrabilität tragen. Wenn Sie als Nächstes an Literatur interessiert sind: Es gibt gute, frei zugängliche Vorlesungsskripte, und die sind didaktisch deutlich besser als die meiste QMC-Literatur.

---

## Frage 2

Danke für die Einordnung. Du hast es schon kommen sehen XD:
Kannst du mir Literatur oder Bücher zu dem BETHE-Ansatz nennen, damit man in das Thema reinkommt?Füg in die Aufzählung gerne nochmal die bereits erwähnten Arbeiten ein, wenn die Arbeiten sich für einen Einstieg anbieten? Wenn du Bücher oder Literatur benennst, geh gerne darauf ein, ob Übungsaufgaben enthalten sind.

## Antwort 2

Hier ist die Liste — und die Lage ist bei BA-Literatur deutlich besser als bei QMC, weil die beste Einstiegsliteratur frei zugänglich, didaktisch durchdacht und teils mit echten Aufgabensätzen versehen ist.

Zwei Dinge zur Transparenz: Was ich verifiziert habe, steht dabei; bei Baxter konnte ich die Aufgabensätze nicht mehr prüfen (PDF-Timeout), das habe ich markiert statt zu raten. Und wie bei QMC gilt: Die algorithmischen Teile veralten, die strukturellen nicht.

### Schicht 1 — Einstieg mit Aufgaben, freier Zugang

- **Michael Karbach & Gerhard Müller, "Introduction to the Bethe ansatz I", Computers in Physics 11, 36 (1997), arXiv:cond-mat/9809162** — der beste Einstieg, den es gibt. Elementar, folgt Bethes Originalarbeit, vollständige Klassifikation aller Zwei-Magnon-Zustände für endliche und unendliche Ketten. **Enthält 10 Probleme.** Die Reihe ist als Tutorium für Doktoranden angelegt und umfasst Teil II (arXiv:cond-mat/9809163, Grundzustand, Magnetisierung, Spinonen, numerische Lösung der Bethe-Gleichungen) und Teil III (arXiv:cond-mat/0008018, Matrixelemente, Neutronenstreuung) — **jeder Teil mit eigenen Aufgaben**. Übersichtsseite: https://phys.uri.edu/gerhard/introbethe.html. Beginnen Sie hier, mit Teil I.
- **Fedor Levkovich-Maslyuk, "Lectures on the Bethe Ansatz", J. Phys. A 49, 323004 (2016), arXiv:1606.02950** — 34 Seiten, aus einer YRIS-Sommerschule. Koordinaten- und algebraischer BA am XXX-Modell, genesteter BA für SU(3), dazu der klassische Limes. Ausdrücklich gilt: "Some exercises for the interested reader are also included throughout the text." Kompakt, präzise, gut.
- **Fabio Franchini, "An Introduction to Integrable Techniques for One-Dimensional Quantum Systems", Springer LNP 940 (2017), arXiv:1609.02100** — 137 Seiten, frei als Preprint. XY-Kette, Lieb-Liniger, XXZ koordinaten- und algebraisch, Sechs-Vertex-Modell, TBA, CFT-Abbildung. Sehr didaktisch, **aber keine ausgewiesenen Aufgabensätze** — die Durchrechnung der Modelle ist der Übungsersatz. Nach Karbach/Müller der richtige zweite Schritt, weil er die algebraische Fassung ernst nimmt.

### Schicht 2 — algebraische Vertiefung

- **Nikita Slavnov, "Algebraic Bethe ansatz", arXiv:1804.07350** — 221 Seiten Vorlesungsskript, Steklov-Institut. RTT-Algebra, Bethe-Vektoren, Skalarprodukte, Formfaktoren, Korrelatoren. **Keine Aufgabensätze**, aber durchgängig hergeleitet. Erst nach Franchini sinnvoll.
- **Ludwig Faddeev, "Algebraic Aspects of Bethe-Ansatz", arXiv:hep-th/9404013** — die konzeptionelle Quelle. Kurz, dicht, historisch wichtig.

### Schicht 3 — Bücher

- **Rodney Baxter, *Exactly Solved Models in Statistical Mechanics* (Academic Press, 1982)** — der Klassiker für die klassisch-statistische Seite: Sechs- und Achteck-Vertex, Eis, RSOS, Transfermatrix, Yang-Baxter. Vergriffen, aber vom Autor und Verlag freigegeben und kostenlos: https://physics.anu.edu.au/research/ftp/_files/Exactly.pdf. **Aufgabensätze habe ich nicht verifiziert** — prüfen Sie das Inhaltsverzeichnis; bei Baxters Stil sind Übungen am Kapitelende üblich, aber verlassen Sie sich nicht darauf.
- **Minoru Takahashi, *Thermodynamics of One-Dimensional Solvable Models* (Cambridge, 1999)** — TBA, Yang-Yang, Lieb-Liniger, Hubbard, Kondo. Das Standardwerk für endliche Temperaturen.
- **Vladimir Korepin, Nikolai Bogoliubov, Anatoli Izergin, *Quantum Inverse Scattering Method and Correlation Functions* (Cambridge, 1993)** — die mathematisch anspruchsvollste Monographie. Formfaktoren, qKZ, Korrelatoren. Kein Lehrbuch für Einsteiger, keine Aufgaben.
- **Michel Gaudin, *La fonction d'onde de Bethe* (Masson, 1983)** — französisch, eigenwillig, aber konzeptionell reich; Quelle der Gaudin-Magnete.
- **Bill Sutherland, *Beautiful Models* (World Scientific, 2004)** — breit und physikalisch, gut für den Überblick über lösbare Modelle.
- **Daniel Mattis, *The Many-Body Problem* (World Scientific, 1993)** — enthält einen Nachdruck von Bethes Arbeit von 1931. Nützlich, um das Original mit Kommentar zu lesen.
- **Hans Bethe, "Zur Theorie der Metalle I", Z. Phys. 71, 205 (1931)** — das Original. Nach Karbach/Müller gut lesbar, weil die Notation dort erklärt wird.

### Schicht 4 — variantenspezifisch, teils schon erwähnt

**Nichtgleichgewicht und GHD:**

- **Doyon et al., "Generalized Hydrodynamics: A Perspective", Phys. Rev. X 15, 010501 (2025)** — der aktuelle Überblick, open access: https://doi.org/10.1103/PhysRevX.15.010501
- **Castro-Alvaredo, Bertini, Piroli et al.** — die GHD-Originalarbeiten von 2018/2019, sowie die TBA-Diffusionskorrekturen (arXiv:2410.23209).

**Ultrakalte Gase:**

- **"Cold atoms in low dimensions — a laboratory for quantum dynamics", arXiv:2202.11071** — Review mit Koordinaten-BA.
- **Lieb-Liniger-Übersicht, J. Phys. A (2025), doi 10.1088/1751-8121/ae6428.**
- **Anyonisierung von Bosonen, Nature (2025)**, https://www.nature.com/articles/s41586-025-09016-9, und **Bethe-Strings, Nat. Commun. (2026)**, https://www.nature.com/articles/s41467-026-76018-0 — die experimentelle Seite.

**Kernphysik und Mesoskopie (Richardson-Gaudin):**

- **Dukelsky, Pittel, Sierra, "Exactly solvable Richardson-Gaudin models", arXiv:nucl-th/0405011** und **"Exact solutions for pairing interactions", arXiv:1204.2950** — beide mit Anwendungsbezug und ausführlicher Referenzliste.

**Stringtheorie / AdS/CFT:**

- **Levkovich-Maslyuk, "A review of the AdS/CFT Quantum Spectral Curve", arXiv:1911.13065** — baut direkt auf den Vorlesungen oben auf.
- **Beisert et al., "Review of AdS/CFT Integrability"**, arXiv:1012.3982 — der große Sammelband, Kapitel einzeln lesbar.

**Quanteninformation / exakt lösbare Dynamik:**

- **"Exactly solvable many-body dynamics from space-time duality", arXiv:2505.11489** — Review zu dual-unitären Schaltkreisen; wichtig als Kontrast, weil dort exakte Lösbarkeit **ohne** Integrabilität auftritt.

### Praktischer Pfad

1. Karbach/Müller Teil I, alle 10 Probleme, von Hand. Zwei-Magnon-Sektor zuerst.
2. Levkovich-Maslyuk durcharbeiten, inklusive der eingestreuten Aufgaben; XXX-Kette vollständig lösen.
3. ED zum Vergleich selbst schreiben: 8–12 Spins, Sektor $$S^z=0$$, Energien gegen die Bethe-Werte prüfen. Das ist die beste Kontrolle, die Sie sich geben können, und es zeigt sofort, wo die Bethe-Gleichungen numerisch wehtun.
4. Franchini, dann erst Slavnov oder Korepin.

Zwei Dinge, die in der Literatur unterbelichtet sind und die Sie sich separat erarbeiten müssen: die **numerische Lösung der Bethe-Gleichungen** bei vielen Teilchen (Wurzelfindung mit komplexen Rapiditäten, Konditionierung, String-Hypothese) und die **Formfaktor-Maschinerie** für Korrelatoren. Beides ist der Punkt, an dem BA-Praxis tatsächlich stattfindet, und beides gibt es nur in Forschungsartikeln — dafür sind Karbach/Müller Teil II und III sowie Korepin der Einstieg.

Wenn Sie wollen, prüfe ich noch die Aufgabensätze in Baxter und ergänze, was sich in Takahashi und Sutherland findet.