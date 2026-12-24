# Sticker de redactaR

Sticker hexagonal del paquete [redactaR](https://github.com/ganthonyr19/redactaR).

**Concepto:** la letra «ñ», cuya tilde es una curva de distribución normal:
español + estadística en un solo símbolo.

## Archivos

- `sticker.R`: script que genera el sticker. Cambia `paleta` a `"grafito"` o `"granate"`.
- `logo-grafito.png`: grafito y menta.
- `logo-granate.png`: granate y dorado.
- `fuentes/`: Playfair Display (licencia SIL Open Font License, en `fuentes/OFL-PlayfairDisplay.txt`).

## Cómo regenerarlo

Abre `hexsticker-redactar.Rproj` en RStudio y corre:

```r
install.packages(c("hexSticker", "showtext", "ggplot2"))
source("sticker.R")
```
