#import "@local/zsf:0.1.0": *

= BASE CONVERSION <ch:bases>

Conversiontabelle auf dem Extrablatt. #xref(<ch:ascii>).

== Powers & Multiples

#tabular(cols: (1, 1, 1, 1, 1), rows: "tight", colsep: "tight", align: center,
  [$h_n$], [$2^(h_n)$], [$h_n dot 16^1$], [$h_n dot 16^2$], [$h_n dot 16^3$],
  [1], [2], [16], [256], [4096],
  [2], [4], [32], [512], [8192],
  [3], [8], [48], [768], [12288],
  [4], [16], [64], [1024], [16384],
  [5], [32], [80], [1280], [20480],
  [6], [64], [96], [1536], [24576],
  [7], [128], [112], [1792], [28672],
  [8], [256], [128], [2048], [32768],
  [9], [512], [144], [2304], [36864],
  [A], [1024], [160], [2560], [40960],
  [B], [2048], [176], [2816], [45056],
  [C], [4096], [192], [3072], [49152],
  [D], [8192], [208], [3328], [53248],
  [E], [16384], [224], [3584], [57344],
  [F], [32768], [240], [3840], [61440],
)


== Negativ Binär zu Dezimal <sec:twos-complement>
#idx("Zweierkomplement")

#facts[Beispiel: Konvertiere 11111011 (8-Bit Binär) zu Dezimal][
+ Schritt 1: 8 Bits bestätigen → 11111011
+ Schritt 2: Vorzeichen prüfen (MSB = 1, also negativ)
+ Schritt 3: Zweierkomplement nehmen → 11111010, flippen und + 1 → 00000101
+ Schritt 4: In Dezimal umwandeln → 00000101 = 5
+ Schritt 5: Negatives Vorzeichen anwenden → #hl[-5]
]
