#import "@local/zsf:0.1.0": *

= OPERATORS <ch:operators>

== L-Values und R-Values
#idx("L-Value")
#idx("R-Value")

Ein L-value kann anstelle eines R-values verwendet werden (und
behält seine Eigenschaften), aber umgekehrt gilt dies nicht.
- *L-values (Adressierbar/Zuweisbar):*
  - `x`, `arr[i]`, `*p`, `obj.m`, `ptr->m`, `++x`, `--x`
  - Erscheinen auf der linken Seite der Zuweisung.
- *R-values (Temporär/Nur Wert):*
  - `5`, `3.14`, `'a'`, `x+y`, `x++`, `x--`, `a<b`, `a&&b`
  - Erscheinen auf der rechten Seite der Zuweisung.

== Increment/Decrement

Pre-Increment/Decrement (bevorzugt) (L-value):

#code[
```cpp
++expr // Erhöht um eins, gibt dann den Wert zurück
--expr // Verringert um eins, gibt dann den Wert zurück
```
]

Post-Increment/Decrement (R-value):

#code[
```cpp
expr++ // Gibt den Wert zurück, erhöht dann um eins
expr-- // Gibt den Wert zurück, verringert dann um eins
```
]

== Logische Operatoren

Logische Operatoren geben immer Boolean-Werte zurück.
- NOT: (`!`) negiert den logischen Ausdruck
- AND: (`&&`) gibt true zurück, wenn beide wahr sind
- OR: (`||`) gibt true zurück, wenn mindestens einer wahr ist
- XOR: (exklusives Oder): `(x || y)&& !(x && y)`
- NOR (weder x noch y): `!(x || y)`
- De Morgans Laws:

#code[
```cpp
!(a && b) == (!a || !b)
!(a || b) == (!a && !b)

if (false && true) {
  std::cout << "Wird nicht ausgefuehrt\n";
}
if (true || false) {
  std::cout << "Short-circuit OR\n";
}
if (false || true && false) {
  std::cout << "AND vor OR\n";
}
```
]
