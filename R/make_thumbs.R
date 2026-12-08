# Generates listing thumbnails from the project data. Run from the project root: Rscript R/make_thumbs.R
here_path <- function(p) p
source("R/theme_sim.R"); source("R/sephora_prep.R")
suppressPackageStartupMessages(library(ggrepel))
save_thumb <- function(p, f) ggsave(file.path("images/thumbs", f), p, width = 8, height = 5, dpi = 150, bg = "#FCF9FD")
th <- theme_sim(17) + theme(plot.margin = margin(22, 26, 18, 22))

m <- lm(log_reviews ~ rating + I(rating^2) + log_price + online_only + exclusive + limited_edition + mini + own_label + group, data = sephora)
co <- tibble(term = c("Online-only", "Limited edition", "Mini / travel", "Sephora exclusive", "Makeup vs skincare", "Fragrance vs skincare"),
             b = coef(m)[c("online_onlyTRUE", "limited_editionTRUE", "miniTRUE", "exclusiveTRUE", "groupMakeup", "groupFragrance")]) |>
  mutate(e = exp(b) - 1, term = fct_reorder(term, e))
save_thumb(ggplot(co, aes(e, term, fill = e > 0)) + geom_col(width = .62) +
  geom_text(aes(label = percent(e, accuracy = 1), hjust = ifelse(e > 0, -.15, 1.15)), fontface = "bold", size = 5.5, colour = sim_pal["ink"]) +
  scale_fill_manual(values = c(`TRUE` = sim_pal[["berry"]], `FALSE` = sim_pal[["purple"]]), guide = "none") +
  scale_x_continuous(labels = percent, expand = expansion(mult = .25)) +
  labs(title = "What moves Sephora review counts", x = NULL, y = NULL) + th, "sephora.png")

sm <- read_csv("data/ga4-demo/source_medium_dec2020.csv", show_col_types = FALSE) |>
  filter(!source %in% c("(not set)", "(data deleted)", "analytics.google.com")) |>
  mutate(lab = paste(source, "/", medium) |> str_replace("shop.googlemerchandisestore.com|googlemerchandisestore.com", "self"),
         paid = medium == "cpc")
save_thumb(ggplot(sm, aes(sessions, session_conv_rate_pct)) +
  geom_point(aes(size = converting_sessions, fill = paid), shape = 21, colour = "white", stroke = 1) +
  geom_text_repel(aes(label = lab), size = 4.2, seed = 3, colour = sim_pal["ink"], box.padding = .7, point.padding = .5, min.segment.length = 0) +
  scale_fill_manual(values = c(`TRUE` = sim_pal[["berry"]], `FALSE` = sim_pal[["purple"]]), guide = "none") +
  scale_size(range = c(4, 14), guide = "none") + scale_x_continuous(labels = comma, expand = expansion(mult = c(.08, .18))) + scale_y_continuous(expand = expansion(mult = .15)) +
  labs(title = "Traffic volume vs. conversion by channel", x = "Sessions", y = "Conv. rate %") + th, "ga4-channels.png")

fun <- read_csv("data/ga4-demo/funnel_dec2020.csv", show_col_types = FALSE) |>
  mutate(step = fct_reorder(str_replace(step, "_", " "), -step_order))
save_thumb(ggplot(fun, aes(users, step)) + geom_col(aes(fill = step_order == 2), width = .68) +
  geom_text(aes(label = comma(users)), hjust = -.12, fontface = "bold", size = 5.5, colour = sim_pal["ink"]) +
  scale_fill_manual(values = c(`TRUE` = sim_pal[["berry"]], `FALSE` = sim_pal[["purple"]]), guide = "none") +
  scale_x_continuous(labels = comma, expand = expansion(mult = c(0, .2))) +
  labs(title = "69% leave before adding to cart", x = NULL, y = NULL) + th, "sql-funnel.png")
cat("thumbs done\n")
