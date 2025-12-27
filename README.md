# Day 1: Secret Entrance

A polyglot programming challenge with solutions in 12+ programming languages.

## Overview

This repository contains multiple implementations of a circular dial simulation puzzle. Each solution reads rotation instructions and counts how many times a dial (positions 0-99) lands on position 0.

**See the full challenge description:** [docs/day-1-secret-enterance.md](docs/day-1-secret-enterance.md)

## Solutions

| Language   | File            | Command                                  |
| ---------- | --------------- | ---------------------------------------- |
| Python     | `solution.py`   | `python solution.py`                     |
| JavaScript | `solution.js`   | `node solution.js`                       |
| Ruby       | `solution.rb`   | `ruby solution.rb`                       |
| Java       | `solution.java` | `javac solution.java && java solution`   |
| Go         | `solution.go`   | `go run solution.go`                     |
| C          | `solution.c`    | `gcc solution.c -o solution && solution` |
| Rust       | `solution.rs`   | `rustc solution.rs && solution`          |
| PHP        | `solution.php`  | `php solution.php`                       |
| Perl       | `solution.pl`   | `perl solution.pl`                       |
| Bash       | `solution.sh`   | `bash solution.sh`                       |
| PowerShell | `solution.ps1`  | `powershell solution.ps1`                |
| Batch      | `solution.bat`  | `solution.bat`                           |

All solutions are located in the `solutions/` directory.

## Quick Start

### Automated Execution (Windows)

Run all available solutions automatically:

```powershell
# Install missing languages and run all solutions
.\scripts\run-all.ps1

# Run solutions with already-installed languages only
.\scripts\run-quick.ps1
```

### Manual Execution

```bash
cd solutions
python solution.py   # or any other solution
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
│   └── day-1-secret-enterance.md  # Challenge description
├── solutions/
│   ├── solution.py        # Python implementation
│   ├── solution.js        # JavaScript implementation
│   ├── solution.rb        # Ruby implementation
│   ├── solution.java      # Java implementation
│   ├── solution.go        # Go implementation
│   ├── solution.c         # C implementation
│   ├── solution.rs        # Rust implementation
│   ├── solution.php       # PHP implementation
│   ├── solution.pl        # Perl implementation
│   ├── solution.sh        # Bash implementation
│   ├── solution.ps1       # PowerShell implementation
│   └── solution.bat       # Batch implementation
├── scripts/
│   ├── run-all.ps1        # Run all solutions with auto-install
│   ├── run-quick.ps1      # Run available solutions only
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

Each solution implements the same core logic:

1. Start with dial at position 50, counter at 0
2. Read rotation instructions (e.g., "L 20", "R 15")
3. For each instruction:
   - Parse direction (L=left, R=right) and distance
   - Update position: `(position ± distance) mod 100`
   - Increment counter if position equals 0
4. Output the final counter value

**Key insight:** Modulo arithmetic handles the circular wrapping (0-99).

## Contributing

Contributions welcome! Add new language implementations or improve existing ones.

See [CONTRIBUTING.md](CONTRIBUTING.md) for guidelines.

## License

MIT License - see [LICENSE](LICENSE)
