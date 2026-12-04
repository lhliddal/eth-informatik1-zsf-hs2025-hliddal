#import "@local/zsf:0.1.0": *

= ITERATION PATTERNS <ch:iteration>

== Index (Vector, Array, String) <sec:index-iteration>
#idx("Index-Iteration")


#code(weight: "caption")[Vorwärts][
```cpp
auto n = std::size(c);
for (std::size_t i = 0; i < n; ++i) { /* c[i] */ }
```
]


#code(weight: "caption")[Rückwärts (Nur Signed!):][
```cpp
for (int i = n - 1; i >= 0; --i) { ... }
```
]

#danger[Warnung:] `size_t` (unsigned) verursacht hier Infinite Loop! #xref(<sec:gotchas>)

== Iterator (STL Containers) <sec:iterator>
#idx("Iterator")

Für list, set, map, vector.
- begin(): Erstes Element.
- end(): Past-the-end (nach dem Ende).
- \*it: Zugriff auf Wert.
- ++it: Nächstes Element.

#code[
```cpp
for (auto it = c.begin(); it != c.end(); ++it) {
    /* use *it */
}
```
]

== Pointer (Arrays / Raw Memory)

Pointer-Arithmetik #xref(<sec:pointer-arithmetic>).

#code[
```cpp
p = array;
while (p != array + n) { *p; ++p; }
```
]

== Linked List (Benutzerdefiniert)

Klasse zur Liste #xref(<sec:rule-of-three>).

#code[
```cpp
p = head;
while (p != nullptr) {
    /* use p->value */
    p = p->next;
}
```
]
