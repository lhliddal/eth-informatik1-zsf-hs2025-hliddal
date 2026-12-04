#import "@local/zsf:0.1.0": *

#newcol()

= COMPLEX DATATYPES <ch:containers>

== Vectors <sec:vector>
#idx("Vector")

#code(weight: "caption")[Initialisierung][
```cpp
std::vector<int> v1; // Leerer Vektor
std::vector<int> v2(5, 10); // 5 Elemente mit Wert 10
std::vector<int> v3 = {1,2,3}; // Initialisierungsliste
```
]

#code(weight: "caption")[Zugriff][
```cpp
v3.at(1); // Index 1 (mit Range-Check -> Exception)
v3[1]; // Index 1 (ohne Check -> UB bei Fehler)
v3.front(); // Referenz auf erstes Element
v3.back(); // Referenz auf letztes Element
v3.data(); // Pointer auf das interne Array
```
]

#code(weight: "caption")[Kapazität][
```cpp
v3.empty(); // true wenn leer
v3.size(); // Anzahl Elemente
// Speicher reservieren (verhindert Realloc)
v3.reserve(100);
v3.capacity(); // Aktuelle Speicherkapazität
v3.shrink_to_fit(); // Reduziert Capacity auf Size
```
]

#code(weight: "quiet")[Modifikation][
```cpp
v3.clear(); // Alle Elemente entfernen
v3.push_back(42); // Am Ende anfügen (ggf. Realloc)
v3.pop_back(); // Letztes Element entfernen
// Grösse ändern (neue Elem. default-init)
v3.resize(5);
v3.insert(v3.begin(), 9); // Einfügen vor Iterator
v3.erase(v3.begin()); // Element bei Iterator löschen
```
]

#code(weight: "quiet")[Vergleich][
```cpp
v1 == v2; // Elementweiser Vergleich (Grösse & Inhalt)
v1 < v2; // Lexikographischer Vergleich
```
]

== Set <sec:set>
#idx("Set")

#code(weight: "caption")[Initialisierung][
```cpp
std::set<int> s1; // Leeres Set (sortiert, unique)
// Init-Liste (wird sortiert: 1,3,4)
std::set<int> s2 = {3,1,4};
```
]

#code(weight: "caption")[Modifikation][
```cpp
s1.insert(5); // Einfügen (kein Effekt wenn vorhanden)
s1.erase(5); // Entfernt Element mit Wert 5
s1.clear(); // Entfernt alle Elemente
s1.swap(s2); // Tauscht Inhalt mit s2 (O(1))
```
]

#code(weight: "caption")[Kapazität][
```cpp
s1.empty(); // true wenn leer
s1.size(); // Anzahl Elemente
```
]

#code(weight: "caption")[Suche (Logarithmisch O(log n))][
```cpp
auto it = s1.find(3); // Iterator auf 3 oder s1.end()
s1.count(3); // 1 wenn vorhanden, 0 sonst
s1.lower_bound(3); // Iterator auf erstes Elem >= 3
s1.upper_bound(3); // Iterator auf erstes Elem > 3
// Pair: {lower_bound, upper_bound}
auto p = s1.equal_range(3);
```
]

== String <sec:string>
#idx("String")

#code(weight: "caption")[Initialisierung][
```cpp
std::string s1; // Leer
std::string s2 = "Hallo"; // Aus C-String Literal
std::string s3(5, 'a'); // "aaaaa" (5 mal char)
```
]

#code(weight: "caption")[Zugriff][
```cpp
s2.at(1); // Char bei Index 1 (mit Check)
s2[1]; // Char bei Index 1 (ohne Check)
s2.front(); // Erstes Zeichen
s2.back(); // Letztes Zeichen
s2.c_str(); // Gibt const char* zurück (für C-APIs)
```
]

#code(weight: "caption")[Modifikation][
```cpp
s1 += " Welt"; // Anhängen
s1.append("!"); // Anhängen
s1.insert(0, "X"); // Einfügen an Pos 0
s1.erase(3, 2); // 2 Zeichen ab Index 3 löschen
s1.replace(0, 2, "Hi"); // Ersetzt 2 Zeichen ab Pos 0
s1.resize(10, 'x'); // Grösse ändern, auffüllen mit 'x'
```
]

#code(weight: "caption")[Suche & Substrings][
```cpp
s2.find("ll"); // Index des ersten "ll" oder npos
s2.rfind("l"); // Index des letzten "l"
// Erstes Vorkommen eines Vokals
s2.find_first_of("aeiou");
s2.substr(1, 3); // Teilstring ab Index 1, Länge 3
if (s2.find("x") != std::string::npos) { /* gefunden */ }
```
]

#code(weight: "caption")[Vergleich][
```cpp
s1 == "Hallo"; // Lexikographischer Vergleich
// <0 wenn s1<s2, 0 wenn gleich, >0 wenn s1>s2
s1.compare(s2);
```
]
