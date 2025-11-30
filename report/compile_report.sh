#!/bin/bash

# Compilation script for PageRank LaTeX report

echo "=== Compiling PageRank Report ==="
echo ""

# Check if pdflatex is installed
if ! command -v pdflatex &> /dev/null; then
    echo "Error: pdflatex is not installed."
    echo "Please install a LaTeX distribution (e.g., TeX Live, MacTeX)."
    exit 1
fi

# Check if figures directory exists
if [ ! -d "figures" ]; then
    echo "Warning: figures/ directory not found."
    echo "Please run the Jupyter notebook from the parent directory to generate figures."
    exit 1
fi

# Compile the document (run twice for references)
echo "First pass..."
pdflatex -interaction=nonstopmode report.tex > /dev/null 2>&1

if [ $? -ne 0 ]; then
    echo "Error during first compilation pass. Check report.log for details."
    exit 1
fi

echo "Second pass..."
pdflatex -interaction=nonstopmode report.tex > /dev/null 2>&1

if [ $? -ne 0 ]; then
    echo "Error during second compilation pass. Check report.log for details."
    exit 1
fi

# Clean up auxiliary files
echo "Cleaning up auxiliary files..."
rm -f report.aux report.log report.out report.toc

echo ""
echo "=== Compilation Successful! ==="
echo "Output: report.pdf"

