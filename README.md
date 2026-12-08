# Simran Kaur · Marketing Analytics Portfolio

Quarto website for my IBM 6500 term project and job search: marketing analytics for fashion and beauty brands.

**Live site:** https://simrank-dm.github.io/SimranK-DM-Portfolio/

| Tab | File | What it is |
|---|---|---|
| Home | `index.qmd` | Profile, career objective, education, skills, certifications, featured work |
| Digital Marketing | `digital-marketing.qmd` → `projects/dm/` | GA4 channel strategy · AI/CGI beauty creative · nonprofit social strategy |
| Marketing Analytics | `marketing-analytics.qmd` → `projects/ma/` | Sephora econometrics report (codebook) · GA4 SQL funnel · Case 31 SEM · CEP meta-analysis |
| Resume | `resume.qmd` + `resume/Simran-Kaur-Resume.pdf` | HTML resume with PDF download |
| Beauty Reviews Deck | `presentation.qmd` → `presentation/sephora-deck.qmd` | Reveal.js deck with custom SCSS theme (`presentation/deck-theme.scss`) |
| Site Analytics ▾ | `traffic/` | GA4 traffic report, Search & SEO, tracking pipeline |

## Reproduce

Requires Quarto ≥ 1.6 and R ≥ 4.3 with `tidyverse`, `scales`, `gt`, `sandwich`, `lmtest`, `broom`, `patchwork`, `ggrepel`.

```bash
quarto render          # builds the site into docs/
Rscript R/make_thumbs.R   # optional: rebuild listing thumbnails
```

- `R/sephora_prep.R` cleans the Sephora data once; the report and the deck both source it, so their numbers match.
- `R/theme_sim.R` is the shared ggplot theme for every chart.
- `data/sephora_website_dataset.csv`: public Kaggle dataset "All Products Available on Sephora Website" (2020).
- `data/ga4-demo/`: outputs of my GA4 SQL pack on Google's public GA4 e-commerce sample.

## Turning on traffic analytics

1. Create a GA4 property for the site, paste the Measurement ID into `_quarto.yml` (`google-analytics:`), render and push.
2. Verify the site in Google Search Console, submit `sitemap.xml`, link GSC to GA4.
3. Turn on the GA4 → BigQuery daily export.
4. Run the queries on `traffic/traffic-report.qmd`, save `daily.csv`, `channels.csv`, `pages.csv`, `key_events.csv` into `data/ga4-site/`, then re-render. Placeholders switch to charts automatically.

## Deploy

GitHub Pages → Settings → Pages → Deploy from branch `main`, folder `/docs`.
