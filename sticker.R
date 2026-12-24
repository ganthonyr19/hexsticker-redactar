# STICKER HEXAGONAL DEL PACKAGE REDACTAR
# Concepto: la "ñ" cuya tilde es una curva de distribución (español + estadística)

# install.packages(c("hexSticker", "showtext"))
library(ggplot2)
library(hexSticker)
library(showtext)

font_add("Playfair", regular = "fuentes/PlayfairDisplay-Regular.ttf",
         bold = "fuentes/PlayfairDisplay-Bold.ttf")
showtext_auto()

# Paleta oficial: "granate" (granate y dorado). Alternativa: "grafito" (grafito y menta)
paleta <- "granate"

if (paleta == "grafito") {
  fondo  <- "#22262B"   
  acento <- "#7FD1AE"   
} else {
  fondo  <- "#5E1A2A"   
  acento <- "#E0B04A"   
}
texto  <- "#F4F1EA"   

# Tilde: curva normal con el área sombreada
x <- seq(-3, 3, length.out = 200)
curva <- data.frame(x = x, y = dnorm(x))
curva$x <- 0.5 + x * 0.09            # ancho de la tilde
curva$y <- 0.76 + curva$y * 0.42      # altura de la tilde

p <- ggplot() +
  geom_ribbon(data = curva, aes(x, ymin = 0.76, ymax = y), fill = acento,
              alpha = 0.25) +
  geom_line(data = curva, aes(x, y), colour = acento, linewidth = 1.1,
            lineend = "round") +
  annotate("text", x = 0.5, y = 0.48, label = "n", family = "Playfair",
           size = 84, colour = acento, lineheight = 0.8) +
  coord_cartesian(xlim = c(0, 1), ylim = c(0, 1), expand = FALSE) +
  theme_void() +
  theme(legend.position = "none")

s <- sticker(
  subplot = p, s_x = 1, s_y = 1.18, s_width = 1.1, s_height = 1.1,
  package = "redactaR", p_family = "Playfair", p_fontface = "plain",
  p_size = 19, p_color = texto, p_y = 0.56,
  h_fill = fondo, h_color = acento, h_size = 1.6,
  url = "ganthonyr19.github.io/redactaR", u_family = "sans",
  u_color = acento, u_size = 4.5, u_y = 0.08,
  filename = paste0("logo-", paleta, ".png"), dpi = 300
)
s