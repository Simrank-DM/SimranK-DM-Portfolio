# Shared ggplot theme + palette for the portfolio (blush / lavender / powder / purple / berry)
suppressPackageStartupMessages({ library(tidyverse); library(scales) })
sim_pal <- c(purple = "#340963", berry = "#C52B83", lav = "#C8B6EA",
             blush = "#F6CDE5", powder = "#BDDDED", ink = "#292332", muted = "#5a5068")
theme_sim <- function(base = 13) {
  theme_minimal(base_size = base, base_family = "sans") +
    theme(plot.title = element_text(face = "bold", colour = sim_pal[["purple"]], size = rel(1.15)),
          plot.subtitle = element_text(colour = sim_pal[["muted"]], margin = margin(b = 10)),
          plot.caption = element_text(colour = sim_pal[["muted"]], size = rel(.75), hjust = 0),
          plot.title.position = "plot", plot.caption.position = "plot",
          axis.title = element_text(colour = sim_pal[["muted"]], size = rel(.85)),
          axis.text = element_text(colour = sim_pal[["ink"]]),
          panel.grid.minor = element_blank(),
          panel.grid.major = element_line(colour = "#C8B6EA55", linewidth = .4),
          legend.position = "top", legend.title = element_blank(),
          plot.background = element_rect(fill = "#FCF9FD", colour = NA),
          panel.background = element_rect(fill = "#FCF9FD", colour = NA),
          strip.text = element_text(face = "bold", colour = sim_pal[["purple"]]))
}
