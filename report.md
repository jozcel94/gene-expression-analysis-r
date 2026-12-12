# Age-stratified expression patterns in an oncology teaching dataset

José Andrés Zertuche Cedillo · Bioinformatics graduate coursework · UNIR México

## Abstract

We compared 30 expression measures across two age groups in 65 teaching records. Two measures had nominal p-values below 0.05. After Benjamini–Hochberg adjustment, only AQ_casp3 met the 5% false discovery rate threshold. Its values tended to be lower in the older group. This finding warrants sensitivity analysis before biological interpretation.

## Research question and data

Which expression measures show evidence of a distributional difference across the sample median age? The source was the course file `MUBioinfo_dataset_genes_oct2025.csv`. All 65 identifiers were distinct. Age and all 30 AQ-prefixed variables were complete. Measurement units, preprocessing and sampling procedures were not independently verified. Values are reported on the supplied scale.

## Statistical methods

The median age was 66.488708 years. We assigned 32 records below the median to the younger group and 33 at or above it to the older group. We treated records as independent. Unique identifiers alone cannot establish independence.

We performed two-sided Wilcoxon rank-sum tests. No expression values were tied within a measure, so all 30 tests used exact probabilities. The script uses a normal approximation with continuity correction if ties occur. We applied Benjamini–Hochberg adjustment jointly to the 30 age comparisons. Separate coursework comparisons by treatment or disease extent were outside this family.

Rank-biserial correlation equals twice the older group's Mann–Whitney U divided by 1,056 possible cross-group pairs, minus one. Negative values indicate lower ranks in the older group. The test compares distributions and need not represent a pure shift in medians.

## Results

| Measure | Median below cutoff | Median at or above cutoff | Rank-biserial r | Raw p | Adjusted p |
|---|---:|---:|---:|---:|---:|
| AQ_casp3 | 0.06086 | 0.04170 | −0.456 | 0.00132 | 0.03958 |
| AQ_pten | 0.05432 | 0.04535 | −0.337 | 0.01914 | 0.28704 |

These were the only nominal findings. For AQ_casp3 the older observation had a lower value in 769 of 1,056 cross-group pairs (72.8%). These pairs reuse observations and are not independent samples.

![The strongest shift is toward lower AQ_casp3 ranks in the older group.](figure.png)

**Figure 1.** Each point represents one expression measure. Height encodes the negative base-10 logarithm of the unadjusted p-value. The dashed line marks the nominal 0.05 threshold. Green indicates significance after correction. Several points overlap near zero. [Full results](results.csv)

## Interpretation and limitations

A median split discards age information and makes results dependent on this sample's cutoff. Treatment and disease extent could influence the observed pattern. The small sample, uncertain measurement provenance and lack of an independent cohort limit generalization. The results cannot establish causality, biomarker performance or clinical utility.

A follow-up analysis should model continuous age, assess confounding by treatment and disease extent, quantify uncertainty around effects and test stability in independent data.

## Computational checks

[Base R tests](validate.R) cover positive and negative effects, age ties at the cutoff, measurement ties and malformed input. [Independent Python replication](crosscheck.py) used pairwise comparisons for effect sizes and SciPy for exact probabilities and multiplicity adjustment. Both group medians, effect sizes, raw and adjusted p-values matched across all 30 measures within 1e-10.

## Method reference

Benjamini Y, Hochberg Y (1995). Controlling the false discovery rate. [Journal of the Royal Statistical Society, Series B, 57, 289–300](https://doi.org/10.1111/j.2517-6161.1995.tb02031.x).
