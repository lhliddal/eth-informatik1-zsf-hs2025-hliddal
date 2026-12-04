#import "@local/zsf:0.1.0": *

#let index-position = sys.inputs.at("index-position", default: "off")
#assert(index-position in ("front", "back", "off"), message: "index-position: front, back oder off wählen")

#show: zsf.with(
  title: "ZF – Inf 1 – MAVT, ETH Zürich 2026",
  author: "Loris Hliddal",
  subject: "Zusammenfassung",
  release: sys.inputs.at("release", default: "DEV"),
  build: sys.inputs.at("build", default: ""),
  columns: 3,
  size: 9.1pt,
  density-blocks: 0.88,
  check-overflow: true,
)

#set raw(theme: "styles/cpp.tmTheme")

#if index-position == "front" {
  front("Stichwortverzeichnis", short: "Reg")
  make-index()
}

#include "chapters/01_operators.typ"
#include "chapters/02_primitive-types.typ"
#include "chapters/03_floating-point.typ"
#include "chapters/04_precedence.typ"
#include "chapters/05_bases.typ"
#include "chapters/06_containers.typ"
#include "chapters/07_custom-types.typ"
#include "chapters/08_switch.typ"
#include "chapters/09_dynamic-data.typ"
#include "chapters/10_iteration.typ"
#include "chapters/11_stl-algorithms.typ"
#include "chapters/12_patterns.typ"
#include "chapters/13_errors.typ"
#include "chapters/14_collections.typ"

#include "chapters/99_closing.typ"

#pagebreak(weak: true)
#include "chapters/90_ascii.typ"

#if index-position == "back" {
  front("Stichwortverzeichnis", short: "Reg")
  make-index()
}
