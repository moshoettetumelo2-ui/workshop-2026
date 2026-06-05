# Create a 4-slide PowerPoint presentation
# Slide 1: Table 1 (Demographics)
# Slide 2: Figure (Cytokine boxplots)
# Slide 3: Table 4 (Mixed-effects models for all cytokines)
# Slide 4: Fold-change table (back-transformed from log10)

library(tidyverse)
library(gtsummary)
library(lme4)
library(broom.mixed)
library(officer)
library(flextable)

# ---- Load data ----
samples <- read_csv("../data/group_b_menstruation/00_sample_ids_period.csv", show_col_types = FALSE)
luminex <- read_csv("../data/group_b_menstruation/02_luminex_period.csv", show_col_types = FALSE)
meta <- read_csv("../data/group_b_menstruation/01_participant_metadata_period.csv", show_col_types = FALSE)

# ---- Slide 1: Table 1 - Demographics ----
tbl1 <- meta |>
  select(arm, age, pcos_status, period_product) |>
  tbl_summary(
    by = arm,
    label = list(
      age ~ "Age (years)",
      pcos_status ~ "PCOS Status",
      period_product ~ "Menstrual Product"
    ),
    statistic = list(
      all_continuous() ~ "{mean} ({sd})",
      all_categorical() ~ "{n} ({p}%)"
    ),
    digits = list(age ~ c(1, 1))
  ) |>
  add_overall() |>
  add_n() |>
  add_p(test = list(age ~ "t.test")) |>
  modify_header(label = "**Characteristic**") |>
  bold_labels()

ft1 <- tbl1 |> as_flex_table()

# ---- Slide 2: Figure - Cytokine boxplots ----
fig_path <- "fig_cytokines.png"

# ---- Slide 3: Table 4 - Mixed-effects models for all cytokines ----
df_model <- luminex |>
  inner_join(samples, by = "sample_id") |>
  left_join(meta, by = c("pid", "arm")) |>
  mutate(time_point = factor(time_point,
                             levels = c("week_prior", "onset", "end_bleeding", "week_post")),
         pcos_status = factor(pcos_status,
                              levels = c("no disease", "pcos")),
         arm = factor(arm,
                      levels = c("no_birth_control", "birth_control")),
         log_conc = log10(conc))

cytokines <- unique(df_model$cytokine)
tables <- list()
for (cyt in cytokines) {
  dat <- df_model |> filter(cytokine == cyt)
  m <- lmer(log_conc ~ time_point + pcos_status + arm + (1|pid), data = dat)
  tables[[cyt]] <- tbl_regression(m, intercept = TRUE,
                                   estimate_fun = function(x) style_sigfig(x, digits = 2))
}

tbl4 <- tbl_merge(tbls = tables, tab_spanner = names(tables))
ft4 <- tbl4 |> as_flex_table()

# ---- Slide 4: Fold-change table - back-transformed coefficients ----
fold_rows <- list()
for (cyt in cytokines) {
  dat <- df_model |> filter(cytokine == cyt)
  m <- lmer(log_conc ~ time_point + pcos_status + arm + (1|pid), data = dat)
  
  td <- tidy(m, conf.int = TRUE, conf.level = 0.95) |>
    filter(term != "(Intercept)") |>
    mutate(
      cytokine = cyt,
      term = str_replace_all(term, "time_point|pcos_status|arm", ""),
      fc = 10^estimate,
      fc_lo = 10^conf.low,
      fc_hi = 10^conf.high,
      display = paste0(
        format(round(fc, 2), nsmall = 2),
        " (", format(round(fc_lo, 2), nsmall = 2),
        ", ", format(round(fc_hi, 2), nsmall = 2), ")"
      )
    )
  fold_rows[[cyt]] <- td
}

fc_table <- bind_rows(fold_rows) |>
  select(term, cytokine, display) |>
  pivot_wider(names_from = cytokine, values_from = display)

ft_fc <- fc_table |> 
  flextable() |>
  set_header_labels(term = "Predictor") |>
  theme_box() |>
  autofit() |>
  align(align = "center", part = "body") |>
  align(j = 1, align = "left", part = "body")

# ---- Build PPTX ----
ppt <- read_pptx()

# --- Slide 1: Table 1 ---
ppt <- add_slide(ppt, layout = "Title and Content", master = "Office Theme")
ppt <- ph_with(ppt, value = "Table 1: Participant Demographics by Contraceptive Use",
               location = ph_location_type(type = "title"))
ppt <- ph_with(ppt, value = ft1,
               location = ph_location_type(type = "body"))

# --- Slide 2: Figure ---
ppt <- add_slide(ppt, layout = "Title and Content", master = "Office Theme")
ppt <- ph_with(ppt, value = "Figure: Cytokine Concentrations Across Menstrual Phases",
               location = ph_location_type(type = "title"))
ppt <- ph_with(ppt, value = external_img(fig_path, width = 9, height = 5.5),
               location = ph_location_type(type = "body"))

# --- Slide 3: Table 4 ---
ppt <- add_slide(ppt, layout = "Title and Content", master = "Office Theme")
ppt <- ph_with(ppt, value = "Table 4: Mixed-Effects Models for All 8 Cytokines",
               location = ph_location_type(type = "title"))
ppt <- ph_with(ppt, value = ft4,
               location = ph_location_type(type = "body"))

# --- Slide 4: Fold-change table ---
ppt <- add_slide(ppt, layout = "Title and Content", master = "Office Theme")
ppt <- ph_with(ppt, value = "Table 5: Fold-Changes from Mixed-Effects Models",
               location = ph_location_type(type = "title"))
ppt <- ph_with(ppt, value = ft_fc,
               location = ph_location_type(type = "body"))

# ---- Save ----
out_path <- "presentation.pptx"
print(ppt, target = out_path)
cat("Presentation saved to:", out_path, "\n")
