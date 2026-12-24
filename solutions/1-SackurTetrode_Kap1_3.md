---
kapitel: 1
topic: Herleitung der Sackur-Tetrode-Formel aus dem Phasenraumvolumen
quelle: Grimus, Kap. 1.3 Seiten 14-16, Herleitung zu Sackur-Tetrode
status: Referenz
bearbeitet: 2026-12-24
tools: [Stift, Papier]
---

# Herleitung der Sackur-Tetrode-Formel

Entropie und Phasenraumvolumen bzw. mikrokanonische Gesamtheit für nicht-wechselwirkende Teilchen in einem Kasten ohne innere Freiheitsgrade. Grundlage für die Aufgaben 1-06 bis 1-08.

## Notation

- $L_x, L_y, L_z$ — Kantenlängen des Kastens, $V = L_xL_yL_z$.
- $m$ — Masse eines Teilchens, $N$ — Teilchenzahl, $U$ — Gesamtenergie, $\Delta U$ — kleine Energiedifferenz, $\Delta U \ll U$.
- $\hat\Omega$ — Zahl der Mikrozustände **ohne** den Faktor $1/N!$ (ununterscheidbare Teilchen noch nicht berücksichtigt), $\Omega = \hat\Omega/N!$ — mit Berücksichtigung.
- $K$ — Vektor der Quantenzahlen des $N$-Teilchen-Systems, $K^2 = \sum_{i,a}(n_{i,a}/L_a)^2$.
- $\lambda = \sqrt{2\pi\hbar^2/(mk_\mathrm{B}T)}$ — thermische de-Broglie-Wellenlänge.
- $\hbar$, $k_\mathrm{B}$ — Planck-Konstante und Boltzmann-Konstante (Zahlenwerte nur auf Zuruf).
- Alle Zustände sind stationär, die Teilchen wechselwirken nicht und haben keine inneren Freiheitsgrade; es gibt nur Translation.

## 1. Ziel

Gesucht ist die Zahl der Mikrozustände $\hat\Omega$ für ein einatomiges ideales Gas in einem Kasten mit dem Volumen $V$ bei der Gesamtenergie $U$ und der Breite $\Delta U$. Aus $\hat\Omega$ folgt die Entropie über $S = k_\mathrm{B}\ln\Omega$.

## 2. Einteilchen-Wellenfunktionen

Zuerst die Wellenfunktionen für ein Teilchen, die wir durch Lösen der Schrödingergleichung für den Hamiltonoperator ohne Potenzial bekommen:

$$
-\frac{\hbar^2}{2m}\nabla^2\varphi = E\varphi
$$

Mit dem Volumen $V$ und der Randbedingung $\varphi = 0$ am Rand bekommen wir

$$
\varphi_n(\vec x) = \sqrt{\frac{8}{V}}\prod_{i \in \{x,y,z\}}\sin\!\Big(\frac{\pi n_i x_i}{L_i}\Big)
$$

mit den Quantenzahlen $n_x, n_y, n_z \ge 1$ und der Energie

$$
E_n = E_{(n_x,n_y,n_z)} = \frac{\pi^2\hbar^2}{2m}\Big[\Big(\frac{n_x}{L_x}\Big)^2 + \Big(\frac{n_y}{L_y}\Big)^2 + \Big(\frac{n_z}{L_z}\Big)^2\Big].
$$

Der Faktor $8/V$ ist die Normierung: $\prod_i (2/L_i) = 8/V$.

## 3. Der $N$-Teilchen-Zustand

Entsprechend haben $N$ Teilchen einen $K$-Vektor mit

$$
K = (\vec k_1, \vec k_2, \ldots, \vec k_N), \qquad \vec k_i = \Big(\frac{n_{i,x}}{L_x}, \frac{n_{i,y}}{L_y}, \frac{n_{i,z}}{L_z}\Big),
$$

und es gilt $E_n = \frac{\pi^2\hbar^2}{2m}K^2$.

## 4. Zustandszählung als Kugelschale

Damit nun zur Zahl der Mikrozustände. Für diesen Fall entspricht das der Zahl von Zuständen in einer $n$-dimensionalen Kugelschale, also grob $\text{Kugelvolumen}(r) - \text{Kugelvolumen}(r-\delta)$.

Das $n$-dimensionale Kugelvolumen ist

$$
V^{(n)}_\text{Kugel} = \frac{R^n\pi^{n/2}}{\Gamma(n/2+1)}.
$$

> **Anmerkung (Gamma-Funktion).** Geschrieben wird häufig $R^n\pi^{n/2}/(n/2)!$. Für $n = 3N$ mit ungeradem $N$ ist $3N/2$ aber keine ganze Zahl, streng gilt also $\Gamma(n/2+1)$. Für große $N$ ist der Unterschied über die Stirling-Formel vernachlässigbar, weil $\Gamma(x+1) = x!$ an der Stelle $x = 3N/2$ asymptotisch dieselbe Darstellung liefert. Im Folgenden wird durchgehend $\Gamma(3N/2+1) = (3N/2)!$ geschrieben.

Nun ist jedes mögliche $K$ ein möglicher $N$-Teilchen-Zustand im $3N$-dimensionalen Raum. Man kann das auch so sehen, dass ein $K$ eine Zelle mit dem Volumen $1/V^N$ im $3N$-dimensionalen Raum einnimmt: pro Teilchen und Raumrichtung ist der Zellabstand in $K$ gerade $1/L_i$, das Zellvolumen also $\prod_i 1/L_i = 1/V$, für $N$ Teilchen $(1/V)^N$. Die Zelle liegt auf der Kugelschale zwischen $K_A^2 \le K^2 < K_B^2$.

> **Anmerkung (Zählung).** Dass jedes $K$ einzeln gezählt wird, gilt für unterscheidbare Teilchen: vertauschte $\vec k_i$ ergeben verschiedene $K$. Genau das ist der Punkt, den der Faktor $1/N!$ in Schritt 7 korrigiert — und den Aufgabe 1-08 wieder entfernt.

## 5. Schalengrenzen

Führen wir die Gesamtenergie $U$ und eine kleine Energiedifferenz $\Delta U$ ein, so bekommen wir für $K_A$ und $K_B$ die Grenzen

$$
U - \Delta U \le E_n \le U \;\Leftrightarrow\; U - \Delta U \le \frac{\hbar^2\pi^2}{2m}K^2 \le U
$$

$$
\Rightarrow\quad K_A = \sqrt{\frac{2m(U-\Delta U)}{\hbar^2\pi^2}} < K < \sqrt{\frac{2mU}{\hbar^2\pi^2}} = K_B .
$$

## 6. $\hat\Omega$ aufstellen und auswerten

Damit können wir nun zu $\hat\Omega$ gehen — mit Dach, weil noch das $1/N!$ für die Ununterscheidbarkeit fehlt; gebraucht wird es erst in Aufgabe 1-08. Wir teilen das Raumvolumen der Schale durch das Zellvolumen, also multiplizieren mit $V^N$:

$$
\hat\Omega = \frac{1}{2^{3N}}V^N\Big(V^{(3N)}_\text{Kugel}(K_B) - V^{(3N)}_\text{Kugel}(K_A)\Big)
$$

Der Faktor $2^{-3N}$ kommt daher, dass jedes $n_{i,a}$ positiv sein muss, man also eigentlich nur einen Oktanten der $3N$-Kugel betrachtet.

Einsetzen gibt

$$
\hat\Omega = \frac{V^N}{2^{3N}}\Big[\Big(\frac{2mU}{\hbar^2\pi^2}\Big)^{3N/2} - \Big(\frac{2m(U-\Delta U)}{\hbar^2\pi^2}\Big)^{3N/2}\Big]\frac{\pi^{3N/2}}{(3N/2)!}
$$

$$
\hat\Omega = \frac{V^N}{2^{3N}}\Big(\frac{2mU}{\hbar^2\pi^2}\Big)^{3N/2}\Big[1 - \Big(1 - \frac{\Delta U}{U}\Big)^{3N/2}\Big]\frac{\pi^{3N/2}}{(3N/2)!}
$$

Das $\pi^{3N/2}$ hinten kürzt sich gegen das quadrierte $\pi$ vorne teilweise weg: $\pi^{3N/2}/\pi^{3N} = \pi^{-3N/2}$, es bleibt also

$$
\hat\Omega = \frac{V^N}{2^{3N}}\Big(\frac{2mU}{\hbar^2\pi}\Big)^{3N/2}\frac{1}{(3N/2)!}\Big[1 - \Big(1 - \frac{\Delta U}{U}\Big)^{3N/2}\Big].
$$

> **Anmerkung (Bedingung an $\Delta U$).** Dass die Klammer gegen eins geht, ist nicht allein eine Folge von „großes $N$". Es ist
> $$\Big(1 - \frac{\Delta U}{U}\Big)^{3N/2} = e^{\frac{3N}{2}\ln(1-\Delta U/U)} \approx e^{-\frac{3N}{2}\frac{\Delta U}{U}},$$
> und das verschwindet genau dann, wenn $\frac{3N}{2}\frac{\Delta U}{U} \gg 1$, also
> $$\boxed{\Delta U \gg \frac{U}{N}} .$$
> Wird $\Delta U$ feiner gewählt, etwa $\Delta U \sim U/N$, bleibt $e^{-3/2}$ stehen und die Klammer geht gegen $1 - e^{-3/2}$ statt gegen eins. Physikalisch ist die Bedingung erfüllt, weil $\Delta U$ makroskopisch und $U/N$ von der Ordnung der mittleren thermischen Energie ist. Sie gehört aber als Voraussetzung genannt.

Damit hat man

$$
\hat\Omega = \frac{V^N}{2^{3N}}\Big(\frac{2mU}{\hbar^2\pi}\Big)^{3N/2}\frac{1}{(3N/2)!}.
$$

## 7. Ununterscheidbarkeit

Mit $1/N!$ wird daraus

$$
\Omega = \frac{\hat\Omega}{N!} = \frac{V^N}{2^{3N}}\Big(\frac{2mU}{\hbar^2\pi}\Big)^{3N/2}\frac{1}{(3N/2)!}\frac{1}{N!}.
$$

## 8. Stirling-Formel

$$
n! \approx \sqrt{2\pi n}\,\Big(\frac{n}{e}\Big)^{n}
$$

Damit wird, mit $n = 3N/2$ bzw. $n = N$,

$$
\frac{1}{(3N/2)!} \approx \Big(\frac{2e}{3N}\Big)^{3N/2}\frac{1}{\sqrt{3\pi N}},
\qquad
\frac{1}{N!} \approx \Big(\frac{e}{N}\Big)^{N}\frac{1}{\sqrt{2\pi N}},
$$

und eingesetzt

$$
\Omega = \frac{V^N}{2^{3N}}\Big(\frac{2mU}{\hbar^2\pi}\Big)^{3N/2}\Big(\frac{2e}{3N}\Big)^{3N/2}\frac{1}{\sqrt{3\pi N}}\Big(\frac{e}{N}\Big)^{N}\frac{1}{\sqrt{2\pi N}} .
$$

Die $2$-Faktoren heben sich weg: $2^{-3N}\cdot 2^{3N/2}\cdot 2^{3N/2} = 1$. Ebenso wird $V^N/N^N = (V/N)^N$ und $U^{3N/2}/N^{3N/2} = (U/N)^{3N/2}$, und die Exponentialfaktoren fassen sich zu $e^{3N/2}\cdot e^{N} = e^{5N/2}$ zusammen. Damit

$$
\Omega = \Big(\frac{V}{N}\Big)^{N}\Big(\frac{U}{N}\Big)^{3N/2}\Big(\frac{me^{5/3}}{3\pi\hbar^2}\Big)^{3N/2}\frac{1}{\sqrt{3N\pi}}\frac{1}{\sqrt{2N\pi}}
$$

und ohne $1/N!$ entsprechend

$$
\hat\Omega = V^{N}\Big(\frac{U}{N}\Big)^{3N/2}\Big(\frac{me^{5/3}}{3\pi\hbar^2}\Big)^{3N/2}\frac{1}{\sqrt{3N\pi}} .
$$

## 9. Entropie

Für die Entropie nutzt man $S = k_\mathrm{B}\ln\Omega$. Im Logarithmus vernachlässigen wir den Wurzelterm: er trägt nur $\mathcal{O}(\ln N)$ bei, ist also gegen die extensiven Terme der Ordnung $\mathcal{O}(N)$ um einen Faktor $\ln N/N$ unterdrückt. Ebenso ist der konstante Faktor $\sqrt{2}$ im Wurzelterm unerheblich.

$$
\frac{S}{k_\mathrm{B}} = N\ln\!\Big(\frac{V}{N}\Big) + \frac{3N}{2}\ln\!\Big(\frac{U}{N}\Big) + \frac{3N}{2}\ln\!\Big(\frac{m}{3\pi\hbar^2}\Big) + N\frac{5}{2}
$$

Das lässt sich im Logarithmus zusammenziehen:

$$
\frac{S}{k_\mathrm{B}} = N\ln\!\Big[\frac{V}{N}\Big(\frac{U}{N}\frac{m}{3\pi\hbar^2}\Big)^{3/2}\Big] + N\frac{5}{2}
$$

Mit $U = \frac{3}{2}Nk_\mathrm{B}T$, also $\frac{U}{N}\frac{m}{3\pi\hbar^2} = \frac{k_\mathrm{B}Tm}{2\pi\hbar^2} = \frac{1}{\lambda^2}$, und der thermischen de-Broglie-Wellenlänge $\lambda$ wird daraus

$$
\boxed{\frac{S}{k_\mathrm{B}} = N\ln\!\Big(\frac{V}{N}\frac{1}{\lambda^3}\Big) + N\frac{5}{2}}
$$

Nutzt man $\hat\Omega$ statt $\Omega$, sieht der Ausdruck beim Logarithmieren fast gleich aus, aber $V/N$ wird zu $V$:

$$
\frac{\hat S}{k_\mathrm{B}} = \ln\hat\Omega = N\ln(V) + \frac{3N}{2}\ln\!\Big(\frac{U}{N}\Big) + \frac{3N}{2}\ln\!\Big(\frac{m}{3\pi\hbar^2}\Big) + N\frac{5}{2}
$$

Die Ergebnisse für $S$ sind die Sackur-Tetrode-Formel. In der Schreibweise mit $\lambda$ und $T$:

$$
S(T,V,N) = Nk_\mathrm{B}\Big[\ln\!\Big(\frac{V}{N\lambda^3}\Big) + \frac{5}{2}\Big],
\qquad
\hat S(T,V,N) = Nk_\mathrm{B}\Big[\ln\!\Big(\frac{V}{\lambda^3}\Big) + \frac{5}{2}\Big].
$$

## 10. Anschluss

Die Form ist $S(U,V,N)$ bereits bis auf die explizite Abhängigkeit von $U$: mit $\lambda \propto U^{-1/2}$ steckt $U$ im Logarithmus. Auflösen nach $U$ liefert die kalorische Zustandsgleichung in der Entropiedarstellung,

$$
U(S,V,N) = \frac{3\pi\hbar^2 N}{m}\Big(\frac{N}{V}\Big)^{2/3}\exp\!\Big(\frac{2S}{3Nk_\mathrm{B}} - \frac{5}{3}\Big),
$$

und daraus $p = -(\partial U/\partial V)_{S,N} = \frac{2}{3}\frac{U}{V}$, was mit $U = \frac{3}{2}Nk_\mathrm{B}T$ auf $pV = Nk_\mathrm{B}T$ führt. Die Inversion ist der erste Teil von Aufgabe 1-06.

$\hat S$ unterscheidet sich von $S$ genau um $Nk_\mathrm{B}\ln N$: die fehlende Ununterscheidbarkeit ist der Ausgangspunkt von Aufgabe 1-08 (Gibbs'sches Paradoxon).