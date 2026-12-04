# Informatik I · HS 2025

Typst-Neusatz der Zusammenfassung von Loris Hliddal für das erste MAVT-Semester an der ETH Zürich.

## Build

Mit Typst 0.15.1 und Make entsteht `info1_hs2025_hliddal.pdf`.
Für die PDF-Prüfung mit `make check` wird zusätzlich `pdfinfo` aus Poppler
benötigt. Das Hliddal Typst-Template und die Schriften liegen unter
`vendor/`. Die Prüfsummen stehen in `.github/zsf-build.json`.

```sh
make build
make check
```

## Lizenz

Der Lizenzstand der Fachinhalte und die separaten Lizenzen der enthaltenen
Abhängigkeiten sind in [LICENSE](LICENSE) beschrieben.
