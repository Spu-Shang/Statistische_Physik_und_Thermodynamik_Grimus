---
id: 1-formelsammlung
kapitel: 1
topic: Formelsammlung — Spin-1/2, Pauli-Algebra, Dichtematrix, relative Phase, Transversalebene
quelle: Grimus, Kap. 1.7; Extrakt aus 1-1, 1-2, 1-3
level: graduate
status: gelöst
bearbeitet: 2026-11-24
tools: []
verifiziert: ja
---

# Formelsammlung Kapitel 1 — Spin-1/2, Pauli-Matrizen, Phase und Transversalebene

Referenzblatt zu den Lösungen 1-1, 1-2 und 1-3. Kein Ersatz für die
Lösungswege, sondern das nachschlagbare Gerüst: Definitionen, Algebra,
Rechenregeln, Grenzfälle.

## Konventionen

- Basis $\{|\uparrow\rangle, |\downarrow\rangle\}$ in $\mathbb{C}^2$, orthonormal,
  $|\uparrow\rangle = (1,0)^{\mathsf{T}}$, $|\downarrow\rangle = (0,1)^{\mathsf{T}}$.
- $\sigma_k$ hermitesch, $\sigma_k^2 = \mathbb{1}$; $\sigma_3$ diagonal in dieser Basis.
- Vorzeichen von $\sigma_2 = \begin{pmatrix}0&-i\\ i&0\end{pmatrix}$ festgelegt;
  alle $\sigma_2$-Terme (und damit jeder $\sin$-Term in 1-3) hängen an dieser Wahl.
  Mit $\sigma_2 \to -\sigma_2$ wechseln $\varepsilon_{ijk}$, Kommutatoren und der
  $\sin$-Term das Vorzeichen.
- $S_k := \frac{\hbar}{2}\sigma_k$; $[\hbar] = \mathrm{J\,s}$.
- Zweispin-Basis in 1-3: $(|\uparrow\downarrow\rangle, |\downarrow\uparrow\rangle)$.
- $\alpha \in [0,2\pi)$ reine relative Phase.
- $\vec{a}_\perp = (a_x, a_y, 0)$, $\vec{b}_\perp = (b_x, b_y, 0)$, Polarwinkel
  $\varphi_a, \varphi_b$; $\vec{a}, \vec{b}$ reell.
- $\varepsilon_{ijk}$ total antisymmetrisch, $\varepsilon_{123} = +1$.

## 1 Pauli-Matrizen: Definition

$$
\sigma_1 = \sigma_x = \begin{pmatrix}0&1\\1&0\end{pmatrix}, \qquad
\sigma_2 = \sigma_y = \begin{pmatrix}0&-i\\ i&0\end{pmatrix}, \qquad
\sigma_3 = \sigma_z = \begin{pmatrix}1&0\\0&-1\end{pmatrix}
$$

$$
\sigma_k^\dagger = \sigma_k, \qquad \operatorname{tr}\sigma_k = 0, \qquad \det\sigma_k = -1
$$

## 2 Pauli-Algebra

Quadrate:

$$
\sigma_1^2 = \sigma_2^2 = \sigma_3^2 = \mathbb{1}
$$

Produktregel (Grundlage aller Vereinfachungen):

$$
\sigma_i\sigma_j = \delta_{ij}\mathbb{1} + i\varepsilon_{ijk}\sigma_k
$$

Kommutator und Antikommutator:

$$
[\sigma_i,\sigma_j] = 2i\varepsilon_{ijk}\sigma_k, \qquad
\{\sigma_i,\sigma_j\} = 2\delta_{ij}\mathbb{1}
$$

Explizit:

$$
\sigma_x\sigma_y = i\sigma_z, \quad \sigma_y\sigma_x = -i\sigma_z, \quad
\sigma_y\sigma_z = i\sigma_x, \quad \sigma_z\sigma_y = -i\sigma_x, \quad
\sigma_z\sigma_x = i\sigma_y, \quad \sigma_x\sigma_z = -i\sigma_y
$$

Pauli-Identität für beliebige Vektoren:

$$
(\vec{a}\cdot\vec{\sigma})(\vec{b}\cdot\vec{\sigma})
= (\vec{a}\cdot\vec{b})\,\mathbb{1} + i(\vec{a}\times\vec{b})\cdot\vec{\sigma}
$$

Normiert:

$$
(\hat{n}\cdot\vec{\sigma})^2 = \mathbb{1} \qquad (|\hat{n}| = 1)
$$

## 3 Spuren

$$
\operatorname{tr}\sigma_i = 0, \qquad
\operatorname{tr}(\sigma_i\sigma_j) = 2\delta_{ij}, \qquad
\operatorname{tr}(\sigma_i\sigma_j\sigma_k) = 2i\varepsilon_{ijk}
$$

$$
\operatorname{tr}(\sigma_i\sigma_j\sigma_k\sigma_l)
= 2\big(\delta_{ij}\delta_{kl} - \delta_{ik}\delta_{jl} + \delta_{il}\delta_{jk}\big)
$$

Zerlegung einer beliebigen $2\times2$-Matrix:

$$
M = \tfrac12(\operatorname{tr}M)\,\mathbb{1} + \tfrac12\sum_{k=1}^{3}\operatorname{tr}(M\sigma_k)\,\sigma_k
$$

Vollständigkeit:

$$
\sum_{k=1}^{3}\sigma_k A \sigma_k = 2(\operatorname{tr}A)\,\mathbb{1} - A
$$

## 4 Wirkung auf die Basis

$$
\sigma_x|\uparrow\rangle = |\downarrow\rangle, \qquad
\sigma_x|\downarrow\rangle = |\uparrow\rangle
$$

$$
\sigma_y|\uparrow\rangle = i|\downarrow\rangle, \qquad
\sigma_y|\downarrow\rangle = -i|\uparrow\rangle
$$

$$
\sigma_z|\uparrow\rangle = |\uparrow\rangle, \qquad
\sigma_z|\downarrow\rangle = -|\downarrow\rangle
$$

Flipp-Matrixelemente (nur diese überleben in 1-3):

$$
\langle\uparrow|\sigma_x|\downarrow\rangle = 1, \quad
\langle\uparrow|\sigma_y|\downarrow\rangle = -i, \quad
\langle\downarrow|\sigma_x|\uparrow\rangle = 1, \quad
\langle\downarrow|\sigma_y|\uparrow\rangle = +i
$$

Diagonalmatrixelemente:

$$
\langle\uparrow|\sigma_z|\uparrow\rangle = 1, \qquad
\langle\downarrow|\sigma_z|\downarrow\rangle = -1
$$

Wirkung auf $\vec{a}_\perp\cdot\vec{\sigma}$:

$$
(\vec{a}_\perp\cdot\vec{\sigma})|\downarrow\rangle = (a_x - ia_y)|\uparrow\rangle, \qquad
(\vec{a}_\perp\cdot\vec{\sigma})|\uparrow\rangle = (a_x + ia_y)|\downarrow\rangle
$$

## 5 Eigenwerte, Eigenvektoren, Projektoren

$$
\sigma_k|\pm_k\rangle = \pm|\pm_k\rangle
$$

$$
|+_3\rangle = |\uparrow\rangle, \quad |-_3\rangle = |\downarrow\rangle, \qquad
|\pm_1\rangle = \tfrac{1}{\sqrt2}\big(|\uparrow\rangle \pm |\downarrow\rangle\big), \qquad
|\pm_2\rangle = \tfrac{1}{\sqrt2}\big(|\uparrow\rangle \pm i|\downarrow\rangle\big)
$$

$$
|\pm_n\rangle\langle\pm_n| = \tfrac12\big(\mathbb{1} \pm \hat{n}\cdot\vec{\sigma}\big), \qquad |\hat{n}| = 1
$$

Speziell:

$$
|\uparrow\rangle\langle\uparrow| = \tfrac12(\mathbb{1} + \sigma_z), \qquad
|\downarrow\rangle\langle\downarrow| = \tfrac12(\mathbb{1} - \sigma_z)
$$

## 6 Spinoperatoren

$$
S_k = \frac{\hbar}{2}\sigma_k, \qquad S_k^2 = \frac{\hbar^2}{4}\mathbb{1}
$$

$$
[S_i,S_j] = i\hbar\,\varepsilon_{ijk}S_k, \qquad
\{S_i,S_j\} = \frac{\hbar^2}{2}\delta_{ij}\mathbb{1}
$$

$$
S^2 = S_1^2 + S_2^2 + S_3^2 = \frac{3}{4}\hbar^2\,\mathbb{1}
\qquad\Longrightarrow\qquad
\langle S^2\rangle = \frac{3}{4}\hbar^2 \ \text{für jeden Zustand}
$$

Eigenwerte von $\hat{n}\cdot\vec{S}$: $\pm\hbar/2$.

## 7 Komplexe Exponentialfunktion und trigonometrische Funktionen

Euler:

$$
e^{i\varphi} = \cos\varphi + i\sin\varphi, \qquad e^{-i\varphi} = \cos\varphi - i\sin\varphi
$$

Auflösung nach Real- und Imaginärteil:

$$
\cos\varphi = \operatorname{Re}e^{i\varphi} = \tfrac12\big(e^{i\varphi} + e^{-i\varphi}\big)
$$

$$
\sin\varphi = \operatorname{Im}e^{i\varphi} = \tfrac{1}{2i}\big(e^{i\varphi} - e^{-i\varphi}\big)
$$

Modul und Kehrwert:

$$
\big|e^{i\varphi}\big| = 1, \qquad e^{i\varphi}e^{-i\varphi} = 1, \qquad \overline{e^{i\varphi}} = e^{-i\varphi}
$$

$$
\big(e^{i\varphi}\big)^n = e^{in\varphi} \quad (\text{de Moivre})
$$

Pythagoras und Winkelverdopplung:

$$
\cos^2\varphi + \sin^2\varphi = 1, \qquad
\cos 2\varphi = \cos^2\varphi - \sin^2\varphi, \qquad
\sin 2\varphi = 2\sin\varphi\cos\varphi
$$

Additionstheoreme:

$$
\cos(\alpha - \beta) = \cos\alpha\cos\beta + \sin\alpha\sin\beta
$$

$$
\sin(\alpha - \beta) = \sin\alpha\cos\beta - \cos\alpha\sin\beta
$$

$$
\cos(\alpha + \beta) = \cos\alpha\cos\beta - \sin\alpha\sin\beta
$$

$$
\sin(\alpha + \beta) = \sin\alpha\cos\beta + \cos\alpha\sin\beta
$$

Produkt-zu-Summe:

$$
\cos\alpha\cos\beta = \tfrac12\big[\cos(\alpha-\beta) + \cos(\alpha+\beta)\big]
$$

$$
\sin\alpha\sin\beta = \tfrac12\big[\cos(\alpha-\beta) - \cos(\alpha+\beta)\big]
$$

$$
\sin\alpha\cos\beta = \tfrac12\big[\sin(\alpha+\beta) + \sin(\alpha-\beta)\big]
$$

Linearkombination mit Phasenverschiebung:

$$
A\cos\alpha + B\sin\alpha = \sqrt{A^2 + B^2}\,\cos(\alpha - \delta), \qquad
\delta = \operatorname{atan2}(B, A)
$$

Realteil eines Produkts (Schlüsselidentität aus 1-3):

$$
\operatorname{Re}\big(e^{-i\alpha}z\big)
= \operatorname{Re}(z)\cos\alpha + \operatorname{Im}(z)\sin\alpha, \qquad z \in \mathbb{C}
$$

Mit $z = S + iD$, $S, D \in \mathbb{R}$, also

$$
\operatorname{Re}\big(e^{-i\alpha}(S + iD)\big) = S\cos\alpha + D\sin\alpha
$$

## 8 Polarkoordinaten in der Transversalebene

Definition:

$$
\vec{a}_\perp = |\vec{a}_\perp|\big(\cos\varphi_a\,\hat{e}_x + \sin\varphi_a\,\hat{e}_y\big), \qquad
|\vec{a}_\perp| = \sqrt{a_x^2 + a_y^2}
$$

$$
\varphi_a = \operatorname{atan2}(a_y, a_x) \in (-\pi, \pi], \qquad
\tan\varphi_a = \frac{a_y}{a_x} \ (a_x \neq 0)
$$

$\varphi_a$ ist der Azimutwinkel in der $xy$-Ebene, gemessen von $+\hat{e}_x$ in
Richtung $+\hat{e}_y$, also mathematisch positiv um $+\hat{e}_z$. Der
Quadrant wird ausschließlich über $\operatorname{atan2}$ und nicht über
$\arctan(a_y/a_x)$ festgelegt.

Explizite Komponenten:

$$
a_x = |\vec{a}_\perp|\cos\varphi_a, \qquad a_y = |\vec{a}_\perp|\sin\varphi_a
$$

$$
a_x^2 + a_y^2 = |\vec{a}_\perp|^2, \qquad a_x^2 - a_y^2 = |\vec{a}_\perp|^2\cos 2\varphi_a, \qquad
2a_xa_y = |\vec{a}_\perp|^2\sin 2\varphi_a
$$

Skalarprodukt und Kreuzprodukt in Polarform:

$$
\vec{a}_\perp\cdot\vec{b}_\perp = |\vec{a}_\perp|\,|\vec{b}_\perp|\cos(\varphi_b - \varphi_a)
$$

$$
(\vec{a}_\perp\times\vec{b}_\perp)_z = a_xb_y - a_yb_x = |\vec{a}_\perp|\,|\vec{b}_\perp|\sin(\varphi_b - \varphi_a)
$$

$$
\big|\vec{a}_\perp\times\vec{b}_\perp\big| = |\vec{a}_\perp|\,|\vec{b}_\perp|\,\big|\sin(\varphi_b - \varphi_a)\big|
$$

Damit ist $\varphi_b - \varphi_a$ der vorzeichenbehaftete Winkel von
$\vec{a}_\perp$ nach $\vec{b}_\perp$.

Sonderwinkel:

| $\varphi$ | $\cos\varphi$ | $\sin\varphi$ | Richtung |
|---|---|---|---|
| $0$ | $1$ | $0$ | $+\hat{e}_x$ |
| $\pi/2$ | $0$ | $1$ | $+\hat{e}_y$ |
| $\pi$ | $-1$ | $0$ | $-\hat{e}_x$ |
| $3\pi/2$ | $0$ | $-1$ | $-\hat{e}_y$ |

Geometrische Zuordnung:

$$
\varphi_b - \varphi_a = 0 \iff \vec{b}_\perp \parallel \vec{a}_\perp
$$

$$
\varphi_b - \varphi_a = \pm\tfrac{\pi}{2} \iff \vec{a}_\perp\cdot\vec{b}_\perp = 0
$$

$$
\varphi_b - \varphi_a = \pi \iff \vec{b}_\perp \uparrow\downarrow \vec{a}_\perp
$$

Die Phase $\alpha$ wirkt als Rotation des Bezugs: das Maximum in 1-3 liegt
bei $\varphi_b = \varphi_a + \alpha$, d. h. $\vec{b}_\perp$ ist gegenüber
$\vec{a}_\perp$ um $\alpha$ gedreht.

## 9 Dichtematrix, Bloch-Vektor, Polarisation

Zulässigkeit:

$$
\rho^\dagger = \rho, \qquad \operatorname{tr}\rho = 1, \qquad \rho \ge 0
$$

Bloch-Zerlegung:

$$
\rho = \tfrac12\big(\mathbb{1} + \vec{P}\cdot\vec{\sigma}\big), \qquad
P_k = \langle\sigma_k\rangle = \operatorname{tr}(\rho\sigma_k)
$$

$$
|\vec{P}| \le 1, \qquad |\vec{P}| = 1 \iff \rho \text{ rein}
$$

Reiner Zustand in Kugelkoordinaten:

$$
|\psi\rangle = \cos\tfrac{\theta}{2}|\uparrow\rangle + e^{i\varphi}\sin\tfrac{\theta}{2}|\downarrow\rangle, \qquad
\vec{P} = (\sin\theta\cos\varphi,\ \sin\theta\sin\varphi,\ \cos\theta)
$$

Eigenwerte von $\rho$:

$$
\lambda_\pm = \tfrac12\big(1 \pm |\vec{P}|\big)
$$

Reinheit und von-Neumann-Entropie:

$$
\operatorname{tr}\rho^2 = \tfrac12\big(1 + |\vec{P}|^2\big) \in \big[\tfrac12, 1\big]
$$

$$
S = -\operatorname{tr}(\rho\ln\rho) = -\lambda_+\ln\lambda_+ - \lambda_-\ln\lambda_-, \qquad S_{\max} = \ln 2
$$

Messwahrscheinlichkeiten für $\hat{n}\cdot\vec{S}$:

$$
p_\pm = \tfrac12\big(1 \pm \vec{P}\cdot\hat{n}\big)
$$

## 10 Erwartungswerte und Schwankungen

$$
\langle S_k\rangle = \operatorname{tr}(\rho S_k) = \frac{\hbar}{2}P_k
$$

$$
(\Delta S_k)^2 = \langle S_k^2\rangle - \langle S_k\rangle^2
= \frac{\hbar^2}{4}\big(1 - P_k^2\big)
$$

$$
\Delta S_k = \frac{\hbar}{2}\sqrt{1 - P_k^2}
$$

Summenregel:

$$
(\Delta S_1)^2 + (\Delta S_2)^2 + (\Delta S_3)^2 = \frac{\hbar^2}{4}\big(3 - |\vec{P}|^2\big)
$$

Maximalgemisch:

$$
\vec{P} = \vec{0}, \qquad \rho = \tfrac12\mathbb{1}, \qquad
\langle S_k\rangle = 0, \qquad \Delta S_k = \frac{\hbar}{2}, \qquad S = \ln 2
$$

Reiner Eigenzustand von $S_3$:

$$
\vec{P} = (0,0,\pm 1), \qquad \Delta S_3 = 0, \qquad \Delta S_1 = \Delta S_2 = \frac{\hbar}{2}
$$

## 11 Unschärfe- und Korrelationsschranken

Robertson:

$$
\Delta A\,\Delta B \ge \tfrac12\big|\langle[A,B]\rangle\big|
$$

Pauli-Schranke (zyklisch):

$$
\Delta S_1\,\Delta S_2 \ge \frac{\hbar}{2}\big|\langle S_3\rangle\big|
$$

$$
\Delta S_2\,\Delta S_3 \ge \frac{\hbar}{2}\big|\langle S_1\rangle\big|, \qquad
\Delta S_3\,\Delta S_1 \ge \frac{\hbar}{2}\big|\langle S_2\rangle\big|
$$

In Bloch-Form:

$$
\sqrt{1-P_1^2}\,\sqrt{1-P_2^2} \ge |P_3|
$$

Gleichheit genau für reine Zustände in der $12$-Ebene ($P_3 = 0$, $|\vec{P}|=1$).

Bell-Schranke (CHSH, $\pm1$-Observable):

$$
\big|\langle A_1B_1\rangle + \langle A_1B_2\rangle + \langle A_2B_1\rangle - \langle A_2B_2\rangle\big| \le 2\sqrt2
$$

Klassische Schranke $2$; $2\sqrt2$ (Tsirelson) wird vom Singulett saturiert.

## 12 Zweispin-Systeme

Produktoperatoren:

$$
S_z := \frac{\hbar}{2}\sigma_z\otimes\sigma_z, \qquad
S_x := \frac{\hbar}{2}\sigma_x\otimes\sigma_x
$$

Lokale Operatoren:

$$
S_z^L = \frac{\hbar}{2}\sigma_z\otimes\mathbb{1}, \qquad
S_x^L = \frac{\hbar}{2}\sigma_x\otimes\mathbb{1}
$$

Partielle Spur:

$$
\rho_L = \operatorname{Tr}_R|\phi\rangle\langle\phi|
= \sum_{r\in\{\uparrow,\downarrow\}}\langle r|_R\,\rho\,|r\rangle_R
$$

$$
\langle\phi|A\otimes\mathbb{1}|\phi\rangle = \operatorname{tr}(\rho_L A)
$$

Bell-Zustände:

$$
|\Phi^\pm\rangle = \tfrac{1}{\sqrt2}\big(|\uparrow\uparrow\rangle \pm |\downarrow\downarrow\rangle\big), \qquad
|\Psi^\pm\rangle = \tfrac{1}{\sqrt2}\big(|\uparrow\downarrow\rangle \pm |\downarrow\uparrow\rangle\big)
$$

Für alle vier:

$$
\rho_L = \tfrac12\mathbb{1}, \qquad \operatorname{tr}\rho_L^2 = \tfrac12, \qquad S = \ln 2, \qquad C = 1
$$

Concurrence reiner Zustände:

$$
C = \big|\langle\phi|\sigma_y\otimes\sigma_y|\phi^*\rangle\big| \in [0,1]
$$

## 13 Erwartungswert von $A\otimes B$ im verschränkten Zustand

Für $|\phi_\alpha\rangle = \frac{1}{\sqrt2}\big(|\uparrow\downarrow\rangle + e^{i\alpha}|\downarrow\uparrow\rangle\big)$,
$A = \vec{a}\cdot\vec{\sigma}$, $B = \vec{b}\cdot\vec{\sigma}$:

$$
\langle\phi_\alpha|A\otimes B|\phi_\alpha\rangle
= -a_zb_z + (a_xb_x + a_yb_y)\cos\alpha + (a_xb_y - a_yb_x)\sin\alpha
$$

$$
\langle\phi_\alpha|A\otimes B|\phi_\alpha\rangle
= -a_zb_z + |\vec{a}_\perp|\,|\vec{b}_\perp|\,\cos(\varphi_b - \varphi_a - \alpha)
$$

Mit $S_k = \frac{\hbar}{2}\sigma_k$ skaliert das um $\hbar^2/4$.

Für die andere Bell-Familie $|\Phi_\alpha\rangle = \frac{1}{\sqrt2}\big(|\uparrow\uparrow\rangle + e^{i\alpha}|\downarrow\downarrow\rangle\big)$:

$$
\langle\Phi_\alpha|A\otimes B|\Phi_\alpha\rangle
= a_zb_z + (a_xb_x - a_yb_y)\cos\alpha + (a_xb_y - a_yb_x)\sin\alpha
$$

Sichtbarkeit des $\alpha$-Terms:

$$
V = \frac{|\vec{a}_\perp|\,|\vec{b}_\perp|}{|a_zb_z| + |\vec{a}_\perp|\,|\vec{b}_\perp|} \le 1, \qquad
V = 1 \iff a_zb_z = 0
$$

Der $\alpha$-Term verschwindet für alle $\alpha$ genau dann, wenn

$$
|\vec{a}_\perp|\,|\vec{b}_\perp| = 0
\iff \vec{a}_\perp = \vec{0} \ \text{oder} \ \vec{b}_\perp = \vec{0}
$$

Extremstellen: Maximum bei $\alpha = \varphi_b - \varphi_a$, Minimum bei
$\alpha = \varphi_b - \varphi_a + \pi$.

## 14 Rotationen

$$
\exp\big(-i\tfrac{\theta}{2}\,\hat{n}\cdot\vec{\sigma}\big)
= \cos\tfrac{\theta}{2}\,\mathbb{1} - i\sin\tfrac{\theta}{2}\,\hat{n}\cdot\vec{\sigma}
$$

$$
\exp\big(-i\tfrac{\theta}{2}\,\hat{n}\cdot\vec{S}\big)
= \cos\tfrac{\theta}{2}\,\mathbb{1} - i\sin\tfrac{\theta}{2}\,\hat{n}\cdot\vec{S}
$$

## 15 Typische Fehler

- $\sigma_y$ reell ansetzen; dann kippen alle $\sin$-Terme und Kommutatoren.
- $\arctan(a_y/a_x)$ statt $\operatorname{atan2}(a_y, a_x)$; falscher Quadrant.
- $\sigma_i\sigma_j = i\varepsilon_{ijk}\sigma_k$ ohne $\delta_{ij}\mathbb{1}$-Term.
- $S_k$ statt $\sigma_k$ in spurlose Identitäten einsetzen, ohne $\hbar/2$-Faktor.
- $(\Delta S_k)^2 = \langle S_k^2\rangle$ setzen, ohne $\langle S_k\rangle^2$ abzuziehen.
- Bei $\langle\phi|A\otimes B|\phi\rangle$ lokale und Produktoperatoren verwechseln:
  $S_z^L$ hat $\langle S_z^L\rangle = 0$, $S_z\otimes S_z$ hat $\langle\cdot\rangle = -\hbar^2/4$.
- Die relative Phase $\alpha$ am Einzelspin suchen; sie ist dort unsichtbar.

## 16 Querverweise

- 1-1: Bloch-Zerlegung, $\Delta S_k = \frac{\hbar}{2}\sqrt{1-P_k^2}$, Pauli-Schranke, $S = \ln 2$ als Maximum.
- 1-2: partielle Spur, $\rho_L = \frac12\mathbb{1}$, $\alpha$-Unsichtbarkeit lokal, Korrelationen $\langle\sigma_x\otimes\sigma_x\rangle = \cos\alpha$, $\langle\sigma_y\otimes\sigma_y\rangle = \cos\alpha$.
- 1-3: Polarwinkel, $\vec{a}_\perp\cdot\vec{b}_\perp$ und $(\vec{a}_\perp\times\vec{b}_\perp)_z$ in Polarform, Phasenlage des Maximums, Sichtbarkeit $V$.