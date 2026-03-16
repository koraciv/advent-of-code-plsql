# 🎄 Advent of Code in Oracle PL/SQL

This repository contains my solutions to the [Advent of Code](https://adventofcode.com/) programming puzzles, solved entirely using **Oracle PL/SQL**.

While most tackle these puzzles in Python or Rust, my goal is to push the boundaries of relational databases by leveraging advanced SQL, PL/SQL collections, pipelined functions, and recursive subquery factoring.

## 🏗️ Architecture
* **`utils/`**: Contains core database setup scripts and a custom `aoc_helper_pkg` designed to handle file I/O (`UTL_FILE`) and string tokenization across all puzzles.
* **`YYYY/day_XX/`**: Contains the input data, table DDLs, PL/SQL packages, and a `run.sql` execution script for each specific day.

## 🚀 How to Run
1. Ensure you have an Oracle Database instance running (19c or higher recommended).
2. Run `utils/setup_schema.sql` as `SYSDBA` to create the `AOC_USER` and grant necessary directory privileges.
3. Map your local repository directory to the Oracle `AOC_INPUT_DIR` directory object.
4. Execute `run.sql` within any day's folder to compile and solve the puzzle.

## 📅 Progress
* [2025 Solutions](2025/) - ⭐️ (In Progress)
* . . .
* [2015 Solutions](2015/) - (Planned)
