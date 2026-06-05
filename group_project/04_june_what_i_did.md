# 04 June — What I Did

## Goal

Continue analysing cytokine levels across the menstrual cycle in **Group B** (menstruation study). Today I added a demographics table, explored cytokine patterns with boxplots and pairwise comparisons, built a mixed-effects model, and wrote up the full analysis in the HTML document.

## What I did

### 1. Added Table 1 — Participant Demographics

Added a demographics table using `gtsummary::tbl_summary()` right after `01_participant_metadata_period.csv` in `data_dictionary.qmd`.

- Shows age (mean, SD), PCOS status, and menstrual product — broken down by birth control group
- Includes an **Overall** column and a **p-value** column
- Age uses a **t-test**; categorical variables use Chi-squared / Fisher's exact test
- Result: no significant differences between groups on these demographics (good — groups are comparable)

### 2. Cytokine boxplots with log scale

Created a faceted `ggboxplot()` figure for all 8 cytokines, with:

- **X-axis**: week_prior → onset → end_bleeding → week_post (chronological order)
- **Y-axis**: log10 scale — cytokine data is log-normal, so raw scale squashes points
- **Kruskal-Wallis **** annotation**: placed above each panel (all p < 0.0001)

### 3. Pairwise comparison table

Added a `gt` table below the figure showing **Wilcoxon rank-sum pairwise comparisons** for every pair of menstrual phases, per cytokine.

- P-values adjusted using FDR (Benjamini-Hochberg)
- Grouped by cytokine with comparison, N1, N2, adjusted p-value, and significance stars
- Key findings: onset vs end_bleeding is NS for all cytokines (menses is similar within itself); week_prior vs week_post is NS for most; every menses-vs-luteal comparison is `****`

### 4. Written interpretation

Wrote a detailed explanation of the results with the chronological x-axis order:

- **Left column (IL-1a, IL-1b, TNFa, IL-6)**: low in luteal phase, spike during menses — pro-inflammatory cytokines from tissue breakdown
- **Right column (MIG, MIP-3a, IP-10, IFNg)**: high in luteal phase, drop during menses — chemokines recruiting immune cells, possibly preparing for pregnancy
- **Takeaway**: The vaginal immune environment swings between two states — inflammatory during menses and chemokine-rich in the luteal phase

### 5. Mixed-effects model (lmer)

Added a modelling section with the reasoning:

- **Why lmer()**: each participant has 4 repeated samples, so `lm()` would give incorrect standard errors. A random intercept per participant `(1|pid)` accounts for within-person correlation.
- **IL-1a example**: one model with `tbl_regression()` showing coefficients for time_point, pcos_status, and arm. Includes a walk-through of what each coefficient means.
- **All 8 cytokines merged**: `tbl_merge()` produces a wide coefficient table with all 8 models side by side.

### 6. Log transformation for boxplots

When the first draft of the boxplot had most points squashed at the bottom, I added `scale_y_log10()` — the standard approach for log-normal cytokine data. No zeros in the data, so it works cleanly.

## Files modified

- `group_project/data_dictionary.qmd` — all changes to the Quarto document
- `group_project/data_dictionary.html` — auto-rendered by `quarto preview`

## Preview

Still running via `quarto preview` on port 4321.