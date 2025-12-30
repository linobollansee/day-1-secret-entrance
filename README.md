# Day 1: Secret Entrance

A polyglot programming challenge with solutions in 12+ programming languages.

## Overview

This repository contains multiple implementations of a circular dial simulation puzzle in two parts:

- **Part 1**: Count how many times a dial (positions 0-99) lands on position 0 after all rotations
- **Part 2**: Count how many times the dial crosses through position 0 during rotations (not just at the end)

Each solution reads rotation instructions and performs the circular dial calculations.

**See the full challenge descriptions:**

- Part 1: [docs/day-1-secret-enterance.md](docs/day-1-secret-enterance.md)
- Part 2: [docs/day-1-secret-enterance-part-two.md](docs/day-1-secret-enterance-part-two.md)

## Solutions

| Language   | Part 1 File     | Part 2 File           | Command Examples                         |
| ---------- | --------------- | --------------------- | ---------------------------------------- |
| Python     | `solution.py`   | `solution_part2.py`   | `python solution.py`                     |
| JavaScript | `solution.js`   | `solution_part2.js`   | `node solution.js`                       |
| Ruby       | `solution.rb`   | `solution_part2.rb`   | `ruby solution.rb`                       |
| Java       | `solution.java` | `solution_part2.java` | `javac solution.java && java solution`   |
| Go         | `solution.go`   | `solution_part2.go`   | `go run solution.go`                     |
| C          | `solution.c`    | `solution_part2.c`    | `gcc solution.c -o solution && solution` |
| Rust       | `solution.rs`   | `solution_part2.rs`   | `rustc solution.rs && solution`          |
| PHP        | `solution.php`  | `solution_part2.php`  | `php solution.php`                       |
| Perl       | `solution.pl`   | `solution_part2.pl`   | `perl solution.pl`                       |
| Bash       | `solution.sh`   | `solution_part2.sh`   | `bash solution.sh`                       |
| PowerShell | `solution.ps1`  | `solution_part2.ps1`  | `powershell solution.ps1`                |
| Batch      | `solution.bat`  | `solution_part2.bat`  | `solution.bat`                           |

All solutions are located in the `solutions/` directory.

## Quick Start

### Automated Execution (Windows)

Run all available solutions automatically:

```powershell
# Run Part 1 solutions (already-installed languages only)
.\scripts\run-quick.ps1

# Run Part 2 solutions (already-installed languages only)
.\scripts\run-quick-part2.ps1

# Install missing languages and run all Part 1 solutions
.\scripts\run-all.ps1
```

Both quick-run scripts display:

- Individual execution times for each language
- Summary table with all results
- Final answer verification
- Total execution time

### Manual Execution

```bash
cd solutions
python solution.py        # Part 1
python solution_part2.py  # Part 2
```

All solutions read from `../data/input.txt` and output the answer to stdout.

## Installation

### Windows (PowerShell)

Individual language installers are provided:

```powershell
.\scripts\install-python.ps1
.\scripts\install-nodejs.ps1
.\scripts\install-ruby.ps1
.\scripts\install-java.ps1
.\scripts\install-go.ps1
.\scripts\install-gcc.ps1
.\scripts\install-rust.ps1
.\scripts\install-php.ps1
.\scripts\install-perl.ps1
.\scripts\install-bash.ps1
```

Or let `run-all.ps1` install everything automatically via winget.

### Other Platforms

Install languages using your system's package manager:

```bash
# Ubuntu/Debian
sudo apt install python3 nodejs ruby-full default-jdk golang gcc rustc php perl bash

# macOS
brew install python node ruby openjdk go gcc rust php perl bash

# Arch
sudo pacman -S python nodejs ruby jdk-openjdk go gcc rust php perl bash
```

## Testing

Verify all solutions produce identical results:

```powershell
cd test
python verify.py
```

The verification script runs all available solutions and compares outputs.

## Project Structure

```
day-1-secret-entrance/
├── data/
│   ├── input.txt          # Puzzle input
│   └── example.txt        # Sample input for testing
├── docs/
│   ├── day-1-secret-enterance.md          # Part 1 challenge
│   └── day-1-secret-enterance-part-two.md # Part 2 challenge
├── solutions/
│   ├── solution.py        # Python Part 1
│   ├── solution_part2.py  # Python Part 2
│   ├── solution.js        # JavaScript Part 1
│   ├── solution_part2.js  # JavaScript Part 2
│   └── ... (12 languages × 2 parts)
├── scripts/
│   ├── run-all.ps1        # Run all solutions with auto-install
│   ├── run-quick.ps1      # Run Part 1 solutions (fast)
│   ├── run-quick-part2.ps1 # Run Part 2 solutions (fast)
│   └── install-*.ps1      # Language installation scripts
├── test/
│   ├── verify.py          # Solution verification tool
│   └── results.md         # Test execution results
├── README.md              # This file
├── CONTRIBUTING.md        # Contribution guide
├── CHANGELOG.md           # Version history
└── LICENSE                # MIT License
```

## Algorithm

### Part 1

Each solution implements this logic:

1. Start with dial at position 50, counter at 0
2. Read rotation instructions (e.g., "L 20", "R 15")
3. For each instruction:
   - Parse direction (L=left, R=right) and distance
   - Update position: `(position ± distance) mod 100`
   - Increment counter if position equals 0
4. Output the final counter value

**Answer: 1034**

### Part 2

Enhanced logic that counts zero crossings during rotations:

1. Start with dial at position 50, counter at 0
2. For each rotation instruction:
   - Track each step of the rotation from start to end position
   - Count how many times position 0 is crossed during the rotation
   - Handle circular wrapping (e.g., moving from 5 to 95 crosses through 0)
3. Output the total count

**Answer: 6166**

**Key insight:** Modulo arithmetic handles the circular wrapping (0-99).

## Contributing

Contributions welcome! Add new language implementations or improve existing ones.

See [CONTRIBUTING.md](CONTRIBUTING.md) for guidelines.

## License

MIT License - see [LICENSE](LICENSE)
