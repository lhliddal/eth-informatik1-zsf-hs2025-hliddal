#import "@local/zsf:0.1.0": *

= CUSTOM DATATYPES <ch:custom-types>

== Member-Zugriff

- obj.m: Objekt-/Referenz-Zugriff.
- ptr-\>m: Pointer-Zugriff (Äquiv: (\*ptr).m).

== Struct

Ein Struct wird mit dem Keyword struct definiert.

#code[
```cpp
struct Point {
  int x; // X-Koordinate
  int y; // Y-Koordinate
};
```
]

== Class

Eine Class wird mit dem Keyword class definiert.

#code[
```cpp
class Point {
private:
  int x; // X-Koordinate
  int y; // Y-Koordinate
public:

  // Konstruktor
  Point(int x_val, int y_val) {
    x = x_val;
    y = y_val;
  }
  void display() {
    std::cout << x << ", " << y << std::endl;
  }
};
```
]

== Constructor <sec:constructor>
#idx("Konstruktor")

#code[
```cpp
// kurz
Point::Point(int x_val, int y_val) : x(x_val), y(y_val) {}

// lang
Point::Point(int x_val, int y_val) {
  x = x_val; // Werte im Konstruktor-Body zuweisen
  y = y_val;
}

// WICHTIG: Niemals tun. "Shadows" (verdeckt) das
// eigentliche x.
Point::Point(int x, int y) {
  x = x;
  y = y;
}
```
]

Explizite this-Verwendung:

#code[
```cpp
Point::Point(int x, int y) {
  this->x = x;
  this->y = y;
}

// 1. Default Constructor
Example() : value(0) {
  std::cout << "Default Constructor\n";
}

// 2. Parameterized Constructor
Example(int v) : value(v) {
  std::cout << "Parameterized\n";
}

// 3. Copy Constructor
Example(const Example &obj) : value(obj.value) { ... }

// 4. Delegating Constructor
Example(bool flag) : Example(flag ? 42 : 0) { ... }
```
]

== CC & AA / Rule of Three <sec:rule-of-three>
#idx("Rule of Three")

Linked-List-Implementierung deckt Rule of Three, Iterators und
Memory Management ab.

#code(weight: "caption")[Linked List mit Kopie, Zuweisung und Iterator][
```cpp
class our_list {
  struct lnode {
    int value; lnode* next;
    lnode(int v) : value(v), next(nullptr) {}
    lnode(int v, lnode* n) : value(v), next(n) {}
  };
  lnode* head; // Zeiger auf das erste Element
public:

  // 1. Konstruktoren
  our_list() : head(nullptr) {}
```
]

#code[
```cpp
  // 2. Destruktor (Teil der Rule-of-Three)
  ~our_list() {
    lnode* current = head;
    while (current != nullptr) {
       lnode* next = current->next;
       delete current;
       current = next;
    }
    head = nullptr;
  }
```
]

#code[
```cpp
  // 3. Copy Constructor (Tiefe Kopie)
  our_list(const our_list& other) {
    if (other.head == nullptr) {
       this->head = nullptr; return;
    }
    this->head = new lnode(other.head->value);
    lnode* node = this->head;
    lnode* copy = other.head->next;
    while (copy != nullptr) {
       node->next = new lnode(copy->value);
       node = node->next; copy = copy->next;
    }
  }
```
]

#code[
```cpp
  // 4. Assignment Operator (Copy-and-Swap Idiom)
  our_list& operator=(const our_list& other) {
    if (this != &other) {
       our_list copy = other;
       std::swap(this->head, copy.head);
    }
    return *this;
  }
```
]

#code[
```cpp
  // 5. Funktionalitäten: push_back
  void push_back(int v) {
    if (this->head == nullptr) {
       this->head = new lnode(v);
    } else {
       lnode* node = this->head;
       while (node->next != nullptr) {
         node = node->next;
       }
       node->next = new lnode(v);
    }
  }
```
]

#code[
```cpp
  // 6. Funktionalitäten: pop_back
  void pop_back() {
    assert(this->head != nullptr);
    if (this->head->next == nullptr) {
       delete this->head; this->head = nullptr;
    } else {
       lnode* node = this->head;
       while (node->next->next != nullptr) {
         node = node->next;
       }
       delete node->next; node->next = nullptr;
    }
  }
```
]

#code[
```cpp
  // 7. Iterator-Subklasse
  class iterator {
    lnode* node;
  public:
    iterator(lnode* n) : node(n) {}
    iterator& operator++() {
       if (this->node != nullptr) this->node = this->node->next;
       return *this;
    }
    int& operator*() { return this->node->value; }
    bool operator!=(const iterator& other) const {
       return this->node != other.node;
    }
  };
```
]

#code[
```cpp
  // 8. Iterator-Methoden
  iterator begin() { return iterator(this->head); }
  iterator end() { return iterator(nullptr); }
};
```
]

== Operator Overloading

#code[
```cpp
struct A {
  int x;

  // Compound Assignment (Member)
  A& operator+=(int y) {
    x += y; return *this;
  }
};
// Prefix (++a): gibt Ref zurueck
A& operator++();
// Postfix (a++): gibt Copy zurueck, Dummy Int
A operator++(int);

// Stream Operator (Global)
std::ostream& operator <<(std::ostream& os, const A& a) {
  return os << a.x;
}
```
]
