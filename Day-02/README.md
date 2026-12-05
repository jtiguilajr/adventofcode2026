# Advent of Code 2026 - Day 2 (PowerShell)

My PowerShell solution for Day 2 (Parts 1 & 2) of Advent of Code 2026.

## Overview
This script parses a sequence of color-coded instructions (`r`, `o`, `y`, `g`, `b`, `v`) from an input file, maps each character to a numeric position on a 6-point circular track, and calculates the total number of steps required for a robot pointer to visit each target in sequence—both in its original order (Part 1) and sorted in descending order (Part 2).

## Approach & Logic
1. **Parse & Map Input:**
   * Read the raw character sequence using `Get-Content -Raw` and convert it to a character array via `.ToCharArray()`.
   * Use a `switch` statement to map each color character (`o`, `y`, `g`, `b`, `v`, `r`) to a corresponding integer (`1` through `6`) and store the sequence in `$pointArr`.
2. **State-Machine Step Calculation (`Get-Count`):**
   * Define a reusable function (`Get-Count`) that tracks the robot's current position (`$pointer`, initialized at `0`) and accumulates total moves (`$count`).
   * Evaluate the transition distance from the current pointer state to the next target position across all 6 positions on the loop, updating `$pointer` and incrementing `$count` accordingly.
3. **Part 1 (Original Sequence):**
   * Pass the mapped `$pointArr` directly into `Get-Count` to calculate the baseline move count (`$regCount`).
4. **Part 2 (Sorted Sequence):**
   * Sort `$pointArr` in descending order using `Sort-Object -Descending` (`$sorted`) and pass it into `Get-Count` to compute the reordered move count (`$sortedCount`).
