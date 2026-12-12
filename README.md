# Age and gene expression in an oncology teaching dataset

**Question** · Which of 30 expression measurements differ between age groups after accounting for multiple comparisons?

The original UNIR México coursework used R Markdown to describe expression by age, treatment and tumor extent. This AI-assisted portfolio adaptation isolates the age comparison and adds effect sizes and Benjamini–Hochberg correction.

## What changed after adjustment?

The course dataset contained 65 records. A median split at 66.49 years (rounded for display) yielded 32 observations below the median and 33 at or above it. The two smallest two-sided Wilcoxon rank-sum p-values were independently recalculated with SciPy.

| Variable | Raw p | Adjusted p |
|---|---:|---:|
| AQ_casp3 | 0.00132 | 0.03958 |
| AQ_pten | 0.01914 | 0.28704 |

Only AQ_casp3 remained below 0.05 across the 30 age comparisons. These exploratory findings cannot establish causality or clinical utility. Splitting age loses information. A follow-up analysis could retain continuous age and account for treatment and tumor extent.

## Run the example

Run `Rscript analysis.R` with base R. The seeded example simulates 30 variables and introduces one shift. It produces different numbers from the coursework. Positive rank-biserial values indicate higher ranks in the older group.

For authorized local replication, run `Rscript analysis.R /path/to/input.csv`. Supply numeric age in `edad` and complete numeric measurements prefixed with `AQ_`. Tied measurements use the normal approximation. The course dataset stays outside this repository.
