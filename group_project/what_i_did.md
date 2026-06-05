# What I Did

## Goal
I'm in **Group B**. I wanted a Quarto document that reads every CSV file in
`data/`, shows what a single row represents, and explains every column.

## Result

I created **`group_project/data_dictionary.qmd`** — a rendered HTML document
with:

- **Format:** HTML with table of contents, foldable code blocks, embedded
  resources
- **R + tidyverse** code chunks using `read_csv()` and `glimpse()` for every
  file
- **All 14 CSV files** covered, organised by dataset:

| Dataset | Files | Topic |
|---------|-------|-------|
| **Group B — Menstruation** | 4 files | Menstrual cycle phases, PCOS, birth control, cytokines, immune cells |
| **Group A — Yogurt** | 4 files | Yogurt vs unchanged diet, qPCR bacteria loads, Luminex cytokines |
| **Instructional (UKZN 2023)** | 5 files | Treatment vs placebo trial, clinical measures, ELISA, flow cytometry |
| **Modeling — Sorghum** | 1 file | Gene expression timecourse in sorghum |

## What I added at the end

I added `nrow(sample_ids)` to the second code chunk so it prints the row count
(108) right after `glimpse()`.

## Preview

The preview runs as a detached background process:

```
setsid quarto preview group_project/data_dictionary.qmd --no-browser --port 4321
```

Opened via the Codespace forwarded URL:

```
https://sturdy-enigma-xr5vpq7r6466hpg4x-4321.app.github.dev/
```

Log: `/tmp/quarto-preview.log`
