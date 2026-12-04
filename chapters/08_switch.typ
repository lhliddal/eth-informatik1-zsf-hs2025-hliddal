#import "@local/zsf:0.1.0": *

= FUNCTION STRUCTURE <ch:switch>

== Switch <sec:switch>
#idx("Switch")

#code[
```cpp
switch (option) {
case 1: cout << "Option 1\n";

  // Kein break; fährt fort und druckt auch "Option 2"
case 2: cout << "Option 2\n";
  break; // Stoppt nach diesem Case
case 3: cout << "Option 3\n";

  // Kein break; fällt durch zum Default Case
// Wird ausgeführt, wenn kein break
default: cout << "Default case\n";
}
```
]
