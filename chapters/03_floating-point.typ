#import "@local/zsf:0.1.0": *

= FLOATING POINT BERECHNUNGEN <ch:floating-point>

== Grundlagen
#idx("Gleitkommazahlen")

Floating-Point-Zahlen repräsentieren reelle Zahlen:
- Sign Bit (1 Bit): Bestimmt das Vorzeichen.
- Exponent (8/11 Bits): Kodiert die Grössenordnung (biased).
- Mantisse (23/52 Bits): Kodiert signifikante Stellen (normalisiert).

Gängige Typen:
- float: 32-Bit, 7 Dezimalstellen Präzision.
- double: 64-Bit, 15 Dezimalstellen Präzision.

IEEE Standard 754
Format: Exp\[Bits\] Mantisse\[Bits\]
- *Float:* $F^*(2, 24, -126, 127)$ (32 Bits)
  - ± [1 Bit] Exp[8 Bits] Mantisse[23 Bits]
- *Double:* $F^*(2, 53, -1022, 1023)$ (64 Bits)

== Arithmetik und Präzision

- Operationen (+, -, \*, /) unterliegen Rundungsfehlern.
- Direkten Vergleich vermeiden. Toleranz nutzen:

#code[
```cpp
if (fabs(a-b)< tolerance) { ... }
```
]

== Berechnung des Wertebereichs

System: $F(beta, rho, e_min, e_max)$
- Grösste/neg. Zahl: $plus.minus beta^(e_max+1) (1-beta^(-rho))$
- Kleinste positive Zahl: $beta^(e_min)$
- Gesamtzahl Werte: $2 (beta-1) beta^(rho-1) (e_max-e_min+1)$
- Anzahl positiver Werte: $(beta-1) beta^(rho-1) (e_max-e_min+1)$

Hinweis: Sign Bit separat gespeichert, beeinflusst Normalisierungsregeln nicht.
#tabular(cols: (1, 1, 1, 0.78, 0.67, 0.55, 0.55, 0.54), rows: "tight", colsep: "tight", align: center,
  [$d_1 … d_r d_delta$], [$e=-3$], [$-2$], [$-1$], [$0$], [$1$], [$2$], [$3$],
  [1.00], [0.125], [0.25], [0.5], [1], [2], [4], [8],
  [1.01], [0.15625], [0.3125], [0.625], [1.25], [2.5], [5], [10],
  [1.10], [0.1875], [0.375], [0.75], [1.5], [3], [6], [12],
  [1.11], [0.21875], [0.4375], [0.875], [1.75], [3.5], [7], [14],
)
