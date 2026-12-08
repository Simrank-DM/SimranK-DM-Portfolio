# Clean the public Sephora product dataset (Kaggle, scraped 2020) for review-volume modeling.
suppressPackageStartupMessages(library(tidyverse))
raw <- readr::read_csv(here_path("data/sephora_website_dataset.csv"), show_col_types = FALSE)

group_of <- function(cat) {
  c <- tolower(cat)
  case_when(
    str_detect(c, "perfume|cologne|fragrance|rollerball|body mist|candle|diffuser") ~ "Fragrance",
    str_detect(c, "set|kit|gift") ~ "Value & gift sets",
    str_detect(c, "color care|shampoo|conditioner|hair|scalp|dry shampoo|curl|blow|flat iron|brush|comb") ~ "Hair",
    str_detect(c, "lip|mascara|eye|brow|lash|foundation|concealer|blush|bronzer|highlight|powder|primer|palette|contour|setting|bb |cc |tinted|makeup|nail|face primer|color correct|blotting") ~ "Makeup",
    str_detect(c, "moistur|serum|cleans|wash|mask|toner|exfol|peel|sunscreen|spf|treatment|oil|mist|night|eye cream|acne|anti-aging|skincare|face|balm|tann|after sun|decollete|cellulite|supplement|wellness|teeth") ~ "Skincare",
    str_detect(c, "body|bath|shower|hand|lotion|deodor|shav|aftershave") ~ "Bath & body",
    str_detect(c, "roller|tool|sponge|applicator|mirror|bag|case|accessor|tweez|sharpener|cotton|device") ~ "Tools & accessories",
    TRUE ~ "Other")
}

sephora <- raw %>%
  filter(number_of_reviews > 0, rating > 0, price > 0) %>%
  transmute(
    id, brand, category, name,
    reviews = number_of_reviews, loves = love, rating, price,
    log_reviews = log(reviews), log_price = log(price),
    group = factor(group_of(category)),
    price_tier = cut(price, c(0, 25, 50, 100, Inf), right = FALSE,
                     labels = c("Under $25", "$25–49", "$50–99", "$100+")),
    online_only = online_only == 1, exclusive = exclusive == 1,
    limited_edition = limited_edition == 1, limited_time_offer = limited_time_offer == 1,
    mini = str_detect(tolower(paste(name, size)), "mini|travel") | category %in% c("Rollerballs & Travel Size", "Mini Size"),
    own_label = brand == "SEPHORA COLLECTION")
sephora$group <- relevel(sephora$group, ref = "Skincare")
