# Age and gene expression in an oncology teaching dataset

**José Andrés Zertuche Cedillo** · Bioinformatics coursework at UNIR México · Exploratory analysis in R

Of 30 expression measures, **AQ_casp3** showed lower ranks in the older group after false discovery rate correction. AQ_pten also crossed the unadjusted threshold, but its adjusted p-value was 0.287.

[Scientific report](report.md) · [All 30 aggregate results](results.csv) · [R analysis](analysis.R) · [Validation tests](validate.R)

![Effect size versus statistical evidence for 30 measures. Only AQ_casp3 meets the adjusted threshold.](figure.png)

## Reproduce the workflow

From the repository root, run the following commands with base R. Figure rendering requires Cairo graphics and a sans-serif font.

```sh
Rscript analysis.R
Rscript validate.R
Rscript figure.R
```

The first command generates a seeded **synthetic demonstration** with one programmed shift. The second checks deterministic results, known effects, ties and invalid inputs. The third regenerates the coursework figure from the aggregate table. Simulated values differ from the coursework.

## Verify the original analysis locally

The row-level teaching dataset is excluded. With authorized access, keep it outside the repository. The R analysis expects numeric age in `edad` and complete, finite, nonconstant numeric measures named `AQ_*`. The independent check also requires unique `id` values and the original 65 records.

```sh
Rscript analysis.R /path/to/input.csv
Rscript validate.R /path/to/input.csv
python3 crosscheck.py /path/to/input.csv
```

Use Python 3 with SciPy 1.11 or later and assertions enabled. Validation against the original data passed with R 4.5.0 and SciPy 1.17.0. All 150 numeric entries agreed within an absolute tolerance of 1e-10. The checks address computation, not clinical validity.

## Scope and attribution

The original R Markdown coursework examined age, treatment and tumor extent. This AI-assisted portfolio version focuses on age and adds effect sizes, multiple-testing correction, visualization and independent replication. It contains no individual records. The results are educational and exploratory.
