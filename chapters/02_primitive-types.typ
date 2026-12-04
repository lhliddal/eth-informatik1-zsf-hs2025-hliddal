#import "@local/zsf:0.1.0": *

= PRIMITIVE DATATYPES <ch:primitive-types>

== Literals

Suffixe definieren den Typ (wichtig für Overloads/Overflows).
- `5u` → `unsigned int`
- `5.6f` → `float`
- `5.6` → `double`
- `'c'` → char, `"text"`, `"t"` → string

== Bool

Bits: 1 | Wertebereich: true (1), false (0)
Beispiel: #raw("bool flag = true;")

== Char

Bits: 8
Wertebereich:
- Signed: $-2^7 = -128$ bis $2^7 - 1 = 127$
- Unsigned: 0 bis $2^8 - 1 = 255$

Beispiel: #raw("char c = 'A';")

== Integer

Bits: 32
Wertebereich:
- Min: $-2^31$ = −2’147’483’648
- Max: $2^31 - 1$ = 2’147’483’647

Beispiel: #raw("int num = 42;")

== Unsigned Integer

Bits: 32
Wertebereich:
- Min: 0
- Max: $2^32 - 1$ = 4’294’967’295 = `-1u`

Beispiel: #raw("unsigned int num = 42u;")

== Float

Bits: 32
Wertebereich:
- Min: $plus.minus 1.17549 times 10^(-38)$
- Max: $plus.minus 3.40282 times 10^38$

Beispiel: #raw("float num = 3.14f;")

== Double

Bits: 64
Wertebereich:
- Min: $plus.minus 2.22507 times 10^(-308)$
- Max: $plus.minus 1.79769 times 10^308$

Beispiel: #raw("double num = 3.14;")

== Konvertierung (Regeln)
#idx("Konvertierung")

Int & Char:
- bool → char: true → 1, false → 0
- char → int: ASCII-Wert des Char
- `int` → `unsigned`: Wrappt via Modulo $2^32$
- `unsigned` → `int`: \> `INT_MAX` → UB

Int ↔ Float:
- ulong → float: Präzisionsverlust möglich.
- float → double: Kein Informationsverlust.

Prüfungsregeln:
- Cast ändert den Typ, nicht die logische Bedeutung.
- Implizite Konvertierung geschieht vor der Operation.
- Reihenfolge ist wichtig: `(int)(a/b)` ≠ `(int)a / b`.
- `char` ist ein kleiner `int`. `bool`: 0 = false, ≠ 0 = true.
- Niemals Floating Points mit `==` vergleichen.

#newcol()

== ASCII / Char-Berechnungen

Ziffer ↔ Int:

#code[
```cpp
char c = '7'; int d = c - '0'; // d == 7
int x = 5; char e = '0' + x; // e == '5'
```
]

Gross-/Kleinschreibung normalisieren:

#code[
```cpp
char c = 'G';
char lower = c - 'A' + 'a'; // 'g'
```
]
