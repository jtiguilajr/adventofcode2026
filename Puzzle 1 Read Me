# Advent of Code 2026 - Day 1 (PowerShell)

My PowerShell solution for Day 1 (Parts 1 & 2) of Advent of Code 2026.

## Overview
This script parses a list of numeric IDs from an input file, builds a frequency table using a hashtable, and calculates the product of both the most frequent and least frequent IDs.

## Approach & Logic
1. **Build the Frequency Table:**
   * Initialize an empty hashtable (`$hashcount`).
   * Iterate through the input file using `Get-Content`, cast each line to an integer (`[int]`), and increment its count in the hashtable.
2. **Part 1 (Most Frequent):**
   * Enumerate the hashtable, sort entries by count (`Value`) in descending order (`-Descending`), and select the top 3.
   * Extract the IDs (`Key`) and multiply them together.
3. **Part 2 (Least Frequent):**
   * Reuse the same hashtable, sort entries by count (`Value`) in ascending order, and select the bottom 3.
   * Extract the IDs (`Key`) and multiply them together.
