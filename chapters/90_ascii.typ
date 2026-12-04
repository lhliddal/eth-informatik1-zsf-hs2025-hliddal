#import "@local/zsf:0.1.0": *

#front("Binary/Decimal/Hexadecimal/ASCII Character Conversion Chart", short: "ASCII", anchor: <ch:ascii>)

#idx("ASCII")
#let control = (
  "NUL", "STX", "SOT", "ETX", "EOT", "ENQ", "ACK", "BEL",
  "BS", "HT", "LF", "VT", "FF", "CR", "SO", "SI",
  "DLE", "DC1", "DC2", "DC3", "DC4", "NAK", "SYN", "ETB",
  "CAN", "EM", "SUB", "ESC", "FS", "GS", "RS", "US",
)
#let ascii-label(n) = if n < 32 {
  control.at(n)
} else if n == 32 {
  "SP"
} else if n == 127 {
  "DEL"
} else {
  str.from-unicode(n)
}
#let row(n) = (raw(str(n, base: 2)), str(n), raw(upper(str(n, base: 16))), raw(ascii-label(n)))
#tabular(
  cols: (2, 1, 1, 1),
  colsep: "tight",
  align: center,
  [bin], [dec], [hex], [char],
  ..range(128).map(row).flatten()
)
