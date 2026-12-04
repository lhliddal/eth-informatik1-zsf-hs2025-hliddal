#import "@local/zsf:0.1.0": *

#newcol()

= DYNAMIC DATA <ch:dynamic-data>

== Pointer-Arithmetik <sec:pointer-arithmetic>
#idx("Pointer-Arithmetik")

#code[
```cpp
int a[3] = {1, 2, 3};
int* p = a; // p zeigt auf a[0]
p++; // p zeigt jetzt auf a[1]
```
]

#code[
```cpp
int a[3] = {1, 2, 3};
int* p = a; // p zeigt auf a[0]
int* q = p + 2; // q zeigt auf a[2]
```
]

#code[
```cpp
int a[3] = {1, 2, 3};
int* p = &a[2]; // p zeigt auf a[2]
int* q = p - 1; // q zeigt auf a[1]
```
]

== Pointer-Präzedenz (Puzzle) <sec:pointer-precedence>
#idx("Pointer-Präzedenz")

#panel(weight: "quiet")[
  - `*p++`: Dereferenziert p, gibt Wert zurück, inkrementiert dann *Pointer*.
  - `(*p)++`: Dereferenziert p, gibt Wert zurück, inkrementiert dann *Wert*.
  - `++*p`: Inkrementiert *Wert* bei p, gibt ihn dann zurück.
]

== Dereferenzierung

#code[
```cpp
int a[5] = {10, 20, 30, 40, 50};
int* p = a; // p zeigt auf a[0]
std::cout << *(p + 2); // Gibt 30 aus (Wert bei a[2])
```
]

== Pointer und Refs - kurz

#code[
```cpp
int x = 10;
int* ptr = &x; // '&' holt Adresse, ptr ist Pointer auf x
*ptr = 20; // '*' dereferenziert ptr um x zu modifizieren
int& ref = x; // 'ref' ist eine Reference (Alias) für x
ref = 30; // Modifizieren von ref modifiziert x
int* p; // Zugriff auf p ist Undefined Behaviour
int* q = nullptr; // q zeigt explizit auf nichts (nowhere)
```
]

== Const Regeln (Von rechts nach links lesen) <sec:pointer-const>
#idx("const")

#code[
```cpp
const int* p; // Wert const, Pointer mutable
int* const q; // Pointer const, Wert mutable
const int* const r; // Beide const

// Methoden
// Methode kann Members nicht modifizieren
int getX() const;
```
]

== Memory Layout (Speicheraufbau)

- Stack: Lokale Variablen. Automatisch bereinigt.
- Heap: new/delete. Manuell.
- Global/Static: Feste Adresse. Lebt immer.
- Code: Instruktionen (read-only).

#newcol()

== Beziehung Arrays/Pointer

Array-Name agiert als Pointer auf das erste Element #xref(<sec:pointer-arithmetic>).
- a\[i\] ≡ \*(a + i) (Wert)
- &a\[i\] ≡ (a + i) (Adresse)

#code[
```cpp
int a[4] = {5, 10, 15, 20};
int* p = a; // p zeigt auf a[0]

// v[i] ist identisch zu *(v.data() + i)
std::cout << *(p + 2); // Gibt 15 aus (a[2])
```
]
