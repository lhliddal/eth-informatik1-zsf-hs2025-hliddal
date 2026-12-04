#import "@local/zsf:0.1.0": *

= ALGORITHMS & PATTERNS <ch:patterns>

== Rekursions-Blueprint
#idx("Rekursion")

+ Base Case: Abbruchbedingung (meist leer/0/1).
+ Recursive Step: Problemgrösse reduzieren.
+ Combine: Resultate zusammenfügen (falls nötig).

Hinweis: Stack-Tiefe ∼ Space. \#Aufrufe ∼ Time.

== Binary Search Logik
#idx("Binäre Suche")

Overflow vermeiden: `mid = l + (r - l) / 2`
- `while (l <= r)`: nutze `r = mid - 1 / l = mid + 1`
- `while (l < r)`: nutze `r = mid / l = mid + 1`

== Tree Traversal (Visuell)

- Pre-Order (W-L-R): Node wird vor den Kindern besucht.
- In-Order (L-W-R): Node wird zwischen linkem und rechtem Teilbaum besucht.
- Post-Order (L-R-W): Node wird nach den Kindern besucht.

== Standard Patterns (Code)

Ziffern extrahieren (von rechts):

#code[
```cpp
while (n > 0) {
  int digit = n % 10; // Letzte Ziffer
  n /= 10; // Letzte Ziffer entfernen
}
```
]

Ziffer aus Char (von links): #raw("int d = s[i] - '0';")

== Häufige Fehler (Gotchas) <sec:gotchas>

- *Vector:* `push_back` invalidiert alle Iteratoren!
- #danger[`size_t`: Unsigned!] `for(size_t i=v.size()-1; i>=0; --i)` ist Infinite Loop wenn leer.
- % Modulo: Funktioniert nur mit ints.
- Short-circuit: A || B: B wird nicht geprüft wenn A true ist.
