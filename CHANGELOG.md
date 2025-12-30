# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/).

## [2.0.0] - 2025-12-30

### Added

- Part 2 solutions in all 12 languages (zero crossing during rotations)
- Part 2 documentation (docs/day-1-secret-enterance-part-two.md)
- New script: run-quick-part2.ps1 for automated Part 2 testing
- Execution timing for each language in both quick-run scripts
- Total script execution time display
- Enhanced error detection using $LASTEXITCODE
- Unix line ending support for Bash scripts (WSL compatibility)

### Changed

- Updated README.md with Part 2 information and improved structure
- Improved answer display in both run-quick scripts (cleaner output)
- Changed status indicators from ▶ to >> for better compatibility
- Updated quick-run scripts to use [OK]/[FAIL] status codes
- Enhanced final answer display (no redundant labels)

### Fixed

- PowerShell script detection issues
- Bash script line ending problems (CRLF → LF conversion)
- Input file line endings for Bash compatibility
- String truncation in Group-Object operations
- Background color display truncation issues

## [1.1.0] - 2025-12-27

### Changed

- Replaced all emoji characters with text status indicators
- Removed UTF-8 encoding setup from all PowerShell scripts
- Updated status messages: [SUCCESS], [FAILED], [WARNING], [NOT AVAILABLE], [OK], [ERROR], [INFO]
- Improved console compatibility across different terminals
- Rewrote all markdown documentation for clarity

### Fixed

- Emoji display issues in PowerShell scripts
- Console output formatting in run-all.ps1 and run-quick.ps1

## [1.0.0] - 2025-12-27

### Added

- Initial project release
- Challenge documentation (docs/day-1-secret-enterance.md)
- Solutions in 12 programming languages:
  - Python (solution.py)
  - JavaScript (solution.js)
  - Ruby (solution.rb)
  - Java (solution.java)
  - Go (solution.go)
  - C (solution.c)
  - Rust (solution.rs)
  - PHP (solution.php)
  - Perl (solution.pl)
  - Bash (solution.sh)
  - PowerShell (solution.ps1)
  - Batch (solution.bat)
- Automated installation scripts for all languages (Windows/winget)
- Automation scripts:
  - run-all.ps1 (install and run all solutions)
  - run-quick.ps1 (run available solutions only)
- Verification script (test/verify.py)
- Input data files:
  - data/input.txt (puzzle input)
  - data/example.txt (sample input)
- Project documentation:
  - README.md
  - CONTRIBUTING.md
  - CHANGELOG.md
  - LICENSE (MIT)
- Test results tracking (test/results.md)

### Features

- Cross-language polyglot implementation
- Automated language installation via winget
- Comprehensive testing and verification
- Windows PowerShell automation
- Circular dial simulation algorithm

---

## Release Guidelines

### Version Format

- **Major** (X.0.0): Breaking changes, major features
- **Minor** (0.X.0): New features, backward compatible
- **Patch** (0.0.X): Bug fixes, documentation updates

### Change Categories

- **Added**: New features
- **Changed**: Changes to existing functionality
- **Deprecated**: Soon-to-be removed features
- **Removed**: Removed features
- **Fixed**: Bug fixes
- **Security**: Security improvements
