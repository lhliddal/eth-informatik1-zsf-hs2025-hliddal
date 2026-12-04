#import "@local/zsf:0.1.0": *

= LISTS, VECTORS, ARRAYS <ch:collections>

== std::list <sec:collection-list>

#tabular(cols: (0.9, 1.75), colsep: "tight", rows: "tight",
  [Eigenschaft], [`std::list`],
  [Grösse], [Dynamisch],
  [Memory Layout], [Nicht zusammenhängend (Non-contiguous)],
  [Zugriff], [Langsam (sequenzielle Traversierung)],
  [Suche], [Langsam],
  [Einfügen], [Schnell an beliebigen Positionen],
  [Einfügen (Ende)], [Schnell],
  [Duplikate], [Erlaubt],
  [Use Case], [Häufiges Einfügen/Entfernen],
)

== std::set <sec:collection-set>

#tabular(cols: (0.9, 1.75), colsep: "tight", rows: "tight",
  [Eigenschaft], [`std::set`],
  [Grösse], [Dynamisch],
  [Memory Layout], [Nicht zusammenhängend],
  [Zugriff], [Nicht anwendbar (kein direkter Index)],
  [Suche], [Schnell (Balanced Trees)],
  [Einfügen], [Mittel],
  [Einfügen (Ende)], [Mittel (basierend auf Ordnung)],
  [Duplikate], [Nicht erlaubt],
  [Use Case], [Sortierte, eindeutige Elemente verwalten],
)

== std::vector <sec:collection-vector>

#tabular(cols: (0.9, 1.75), colsep: "tight", rows: "tight",
  [Eigenschaft], [`std::vector`],
  [Grösse], [Dynamisch],
  [Memory Layout], [Zusammenhängend (Contiguous)],
  [Zugriff], [Schnell (direkter Index)],
  [Suche], [Mittel],
  [Einfügen], [Langsam an beliebigen Positionen],
  [Einfügen (Ende)], [Schnell (amortisiert)],
  [Duplikate], [Erlaubt],
  [Use Case], [Resizable Collections mit schnellem Random Access],
)

== std::array <sec:collection-array>

#tabular(cols: (0.9, 1.75), colsep: "tight", rows: "tight",
  [Eigenschaft], [`std::array`],
  [Grösse], [Fix zur Compile Time],
  [Memory Layout], [Zusammenhängend (Contiguous)],
  [Zugriff], [Schnell (direkter Index)],
  [Suche], [Mittel],
  [Einfügen], [Nicht anwendbar (Grösse fix)],
  [Einfügen (Ende)], [Nicht anwendbar],
  [Duplikate], [Erlaubt],
  [Use Case], [Collections mit fester Grösse],
)
