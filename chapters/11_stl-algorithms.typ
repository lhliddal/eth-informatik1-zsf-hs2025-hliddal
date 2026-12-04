#import "@local/zsf:0.1.0": *

#newcol()

= STL ALGORITHMS & TOOLS (PVK) <ch:stl-algorithms>
#idx("STL-Algorithmen")

#lbl[Einführung / Notation:]

#tabular(cols: (0.73, 2.1), colsep: "tight", rows: "tight",
  [Zeichen], [Rolle und Beispiel],
  [`c`], [Container (z.B. std::vector\<int\> c = {1,2,3,4})],
  [`begin, end`], [Iteratorbereich (z.B. c.begin(), c.end())],
  [`value`], [Wert (z.B. int value = 3)],
  [`pred(x)`], [Prädikat (z.B. x%2==0)],
  [`func(x)`], [Abbildung (z.B. x\*x)],
  [`op(a,b)`], [Aggregation (z.B. a+b)],
  [`out`], [Zieliterator (z.B. c.begin())],
  [`mid`], [Pivot-Iterator (z.B. begin + 2)],
  [`n`], [Index/Ordnung (z.B. size\_t n = 2)],
)

#note[Benötigte Includes: (alg)=\<algorithm\>, (num)=\<numeric\>]

#code(weight: "caption")[Suchen und zählen][
```cpp
// Sucht value in [begin,end); Ergebnis-Iterator: it==end
// => nicht gefunden (alg)
auto it = std::find(begin, end, value);
// Zählt, wie oft value in [begin,end) vorkommt (alg)
int cnt = std::count(begin, end, value);
// true, falls mindestens ein Element pred erfüllt (alg)
bool any = std::any_of(begin, end, pred);
// true, falls alle Elemente pred erfüllen (alg)
bool all = std::all_of(begin, end, pred);
```
]

#code(weight: "caption")[Minimum, Maximum und Sortierung][
```cpp
// Iterator auf kleinstes Element (Position bleibt
// erhalten) (alg)
auto min = std::min_element(begin, end);
// Iterator auf grösstes Element (alg)
auto max = std::max_element(begin, end);
// Sortiert [begin,end) aufsteigend (Voraussetzung für
// binary_search/bounds) (alg)
std::sort(begin, end);
```
]

#code(weight: "caption")[Binäre Suche und Positionsgrenzen][
```cpp
// Prüft Existenz von value (nur bei sortiertem Bereich
// korrekt) (alg)
bool found = std::binary_search(begin, end, value);
// Iterator auf erstes Element >= value (sortiert!) (alg)
auto lb = std::lower_bound(begin, end, value);
// Iterator auf erstes Element > value (sortiert!) (alg)
auto ub = std::upper_bound(begin, end, value);
```
]

#code(weight: "caption")[Umordnen und abbilden][
```cpp
// Dreht die Reihenfolge in [begin,end) um (alg)
std::reverse(begin, end);
// Rotiert: mid wird neues begin (Elemente davor wandern
// ans Ende) (alg)
std::rotate(begin, mid, end);
// Partitionsschritt: Element an Position n ist wie im
// sortierten Array; links <=, rechts >= (alg)
std::nth_element(begin, begin+n, end);
// Wendet func auf jedes Element an und schreibt
// Ergebnisse nach out (alg)
std::transform(begin, end, out, func);
```
]

#code(weight: "caption")[Falten und löschen][
```cpp
// Faltet [begin,end): init + a0 + a1 + ... (typisch:
// Summe) (num) !!!
auto sum = std::accumulate(begin, end, init);
// Faltet mit eigener Operation op(acc, x) (num) !!!
auto fold = std::accumulate(begin, end, init, op);
// "Remove": verschiebt alle != value nach vorne; liefert
// newEnd (nichts gelöscht!) (alg)
auto rem = std::remove(begin, end, value);
// "Erase": löscht den Rest [newEnd,end) aus dem Container
// wirklich
c.erase(rem, end);
```
]

#code(weight: "caption", breakable: true)[Container-spezifische Werkzeuge][
```cpp
// Zugriff mit Bounds-Check; wirft Exception bei
// ungültigem Index
auto x = vec.at(i);
// Zugriff ohne Check; out-of-bounds => Undefined Behavior
auto y = vec[i];
// Pointer auf zusammenhängenden Speicher (bei
// Reallocation danach ungültig)
auto p = vec.data();
// Reserviert Kapazität >= n (verhindert Reallocation bis
// capacity reicht)
vec.reserve(n);
// Sucht value im set; Iterator oder set.end() wenn nicht
// vorhanden (Membership)
auto sit = set.find(value);
// Iterator auf erstes Element >= value (set ist geordnet)
auto slb = set.lower_bound(value);
// Sucht Teilstring/Char; liefert Index oder
// std::string::npos (kein bool!)
auto pos = str.find(value);
// Korrekte "enthält?"-Abfrage für find-Ergebnis
bool has = (pos != std::string::npos);
// Teilstring ab i mit Länge len (len ist Länge, nicht
// Endindex)
auto sub = str.substr(i, len);
// Liest eine ganze Zeile (inkl. Leerzeichen) in str
std::getline(std::cin, str);
```
]

#code(weight: "caption")[Zeichen und Konvertierung][
```cpp
// Cast: verhindert UB bei negativem char (z. B. bei
// Umlauten/Extended ASCII)
std::isalpha((unsigned char)c);
// Ebenso: sicherer Cast vor tolower
c = std::tolower((unsigned char)c);
auto s = std::to_string(x); // Zahl -> string
// string -> int (wirft Exception bei Fehler/Out-of-range)
int iv = std::stoi(s);
// string -> double (wirft Exception bei Fehler/Out-of-
// range)
double dv = std::stod(s);
```
]

#lbl[Entscheidungsregel:]

#tabular(cols: (0.9, 1.75), colsep: "tight",
  [Gesucht], [Werkzeug],
  [Existenz], [find (alg) / binary\_search (alg, sortiert)],
  [Anzahl], [count (alg)],
  [Extremum], [min/max\_element (alg)],
  [Sortiert/Pos], [sort + lower/upper\_bound (alg)],
  [Umformen], [transform (alg)],
  [Aggregieren], [accumulate (num) !!!],
  [Löschen], [remove (alg) + erase],
)
