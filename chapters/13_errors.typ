#import "@local/zsf:0.1.0": *

= PROGRAM ERRORS <ch:errors>

== Syntaktisch vs Semantisch

- Syntaktisch: Verletzung von Syntaxregeln (z.B. fehlendes Semikolon). Vom Compiler erkannt.
- Semantisch: Fehler in der Logik. Zur Runtime erkannt.

== Compiler Errors

- Syntax Errors: Fehlendes Semikolon etc.
- Type Errors: Inkompatible Typen.
- Undeclared Identifiers: Variablen nicht deklariert.
- Linker Errors: Fehlende Funktionsdefinitionen.

== Runtime Errors

- Ungültiger Speicherzugriff (Out of bounds)
- Division durch Null
- Null Pointer Dereference

== Undefined Behaviour

- Dereferenzierung von Null/Dangling Pointern
- Zugriff auf Array out of bounds
- Signed Integer Overflow
- Verwendung uninitialisierter Variablen
- Mehrfache Modifikation einer Variable im gleichen Ausdruck
- Data Races
- Rückgabe einer Referenz auf lokale Variable
- Fehlendes Return-Statement
