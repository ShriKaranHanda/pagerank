# PageRank Technical Report

This directory contains a comprehensive LaTeX technical report for the PageRank project.

## Files

- `report.tex` - Main LaTeX source file
- `compile_report.sh` - Shell script to compile the report
- `figures/` - Directory containing all figures exported from the notebook
- `report.pdf` - Generated PDF report (after compilation)
- `README.md` - This file

## Generating Figures

Before compiling the report, you must generate the figures by running the Jupyter notebook from the parent directory:

```bash
cd ..
jupyter notebook pagerank.ipynb
```

Run all cells in the notebook. The modified notebook will automatically save all figures to the `report/figures/` directory:

- `graph_structure.png` - Web graph structure
- `graph_with_pagerank.png` - Graph with PageRank-weighted nodes
- `convergence_vs_tolerance.png` - Convergence analysis vs. tolerance
- `convergence_vs_alpha.png` - Convergence analysis vs. damping factor
- `pagerank_comparison.png` - Comparison of different methods
- `eigenvalue_spectrum.png` - Eigenvalue spectrum analysis
- `spectral_gap_vs_alpha.png` - Spectral gap vs. damping factor
- `pagerank_distribution.png` - PageRank distribution analysis

## Compiling the Report

### Using the Compilation Script (Recommended)

Navigate to the report directory and run:

```bash
cd report
./compile_report.sh
```

This will:
1. Check for required dependencies
2. Run pdflatex twice (for references)
3. Clean up auxiliary files
4. Generate `report.pdf`

### Manual Compilation

If you prefer to compile manually:

```bash
pdflatex report.tex
pdflatex report.tex
```

Run pdflatex twice to ensure all cross-references and table of contents are correct.

## Report Contents

The report includes:

1. **Introduction**
   - Background on PageRank algorithm
   - Problem statement and objectives

2. **Mathematical Background**
   - Markov chains and stationary distributions
   - Perron-Frobenius theorem
   - Power iteration method
   - Convergence analysis

3. **Methodology**
   - Graph construction
   - Link matrix construction
   - Google matrix formulation
   - Mathematical justifications

4. **Results**
   - Graph structure analysis
   - PageRank scores and rankings
   - Convergence analysis (tolerance and damping factor)
   - Validation against scipy and NetworkX
   - Spectral analysis

5. **Discussion**
   - Interpretation of convergence behavior
   - Effect of damping factor
   - Spectral gap and network structure
   - Practical implications

6. **Conclusion**
   - Summary of findings
   - Theoretical insights
   - Limitations and future work

7. **References**
   - Bibliography with key papers on PageRank

## Requirements

To compile the report, you need a LaTeX distribution with the following packages:
- amsmath, amssymb, amsthm
- graphicx
- hyperref
- algorithm, algpseudocode
- booktabs
- caption, subcaption

Most standard LaTeX distributions (TeX Live, MacTeX) include these packages by default.

## Notes

- The report is designed as a technical report for a course assignment
- All mathematical formulations include rigorous justifications
- No code snippets are included (the report supplements the Jupyter notebook)
- All figures from the notebook are referenced in the report
- The report uses proper mathematical notation and theorem environments

