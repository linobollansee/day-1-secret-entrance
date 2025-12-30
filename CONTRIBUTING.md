# Contributing to Day 1: Secret Entrance

Thank you for your interest in contributing! This guide will help you add new language implementations or improve existing solutions.

## Adding a New Language

### Steps

1. **Create your solution files** in the `solutions/` directory
   - Part 1: `solution.<extension>` (e.g., `solution.scala`, `solution.lua`)
   - Part 2: `solution_part2.<extension>` (e.g., `solution_part2.scala`)
2. **Implement the algorithms**

   **Part 1:**

   - Read input from `../data/input.txt` (relative to solutions directory)
   - Start at position 50 with counter 0
   - Process each rotation instruction (format: "L 20" or "R 15")
   - Update position using modulo 100 for circular wrapping
   - Count each time position equals 0 at the end of rotation
   - Print only the final count
   - Expected answer: **1034**

   **Part 2:**

   - Same input file
   - Count zero crossings **during** rotations, not just at the end
   - Track each position crossed during rotation
   - Handle circular wrapping (e.g., from 5 to 95 crosses 0)
   - Print format: "Password (Part 2): <number>"
   - Expected answer: **6166**

3. **Test your solutions**

   - Verify Part 1 produces 1034 with `data/input.txt`
   - Verify Part 2 produces 6166 with `data/input.txt`
   - Compare output with existing solutions

4. **Update documentation**
   - Add your language to the table in README.md
   - Create an installation script if needed (see below)

### Solution Templates

**Part 1:**

```pseudocode
position = 50
count = 0

for each line in input:
    parse direction and distance
    if direction == 'L':
        position = (position - distance) mod 100
    else:  # 'R'
        position = (position + distance) mod 100

    if position == 0:
        count += 1

print count
```

**Part 2:**

```pseudocode
position = 50
count = 0

for each line in input:
    parse direction and distance
    old_position = position

    if direction == 'L':
        new_position = (position - distance) mod 100
    else:  # 'R'
        new_position = (position + distance) mod 100

    # Count zeros crossed during rotation
    count += count_zero_crossings(old_position, new_position, distance, direction)
    position = new_position

print "Password (Part 2):", count
```

### Code Guidelines

- **Simplicity**: Prefer clear, readable code over cleverness
- **Idiomatic**: Use language-specific best practices
- **Minimal**: Avoid unnecessary dependencies
- **Standalone**: Solution should run with just the language's standard library
- **Comments**: Add brief comments for non-obvious logic
- **Output**:
  - Part 1: Print only the answer (a single integer: 1034)
  - Part 2: Print "Password (Part 2): 6166"

## Adding Installation Scripts

For languages requiring installation, create a PowerShell script in `scripts/`:

**File:** `scripts/install-<language>.ps1`

**Template:**

```powershell
# Install <Language>
# This script installs <Language> using winget

Write-Host "=== <Language> Installation Script ===" -ForegroundColor Cyan
Write-Host ""

# Function to check if a command exists
function Test-Command {
    param($Command)
    $null -ne (Get-Command $Command -ErrorAction SilentlyContinue)
}

# Check if <language> is already installed
if (Test-Command "<language-command>") {
    Write-Host "[OK] <Language> is already installed!" -ForegroundColor Green
    <language-command> --version
    Write-Host ""
    Write-Host "To update, run: winget upgrade <package-id>" -ForegroundColor Yellow
    exit 0
}

# Check for winget
if (-not (Test-Command "winget")) {
    Write-Host "[ERROR] winget is not available." -ForegroundColor Red
    Write-Host "Please install App Installer from Microsoft Store" -ForegroundColor Yellow
    exit 1
}

Write-Host "[INFO] Installing <Language>..." -ForegroundColor Yellow
winget install --id <package-id> -e --silent --accept-source-agreements --accept-package-agreements

# Refresh environment
$env:Path = [System.Environment]::GetEnvironmentVariable("Path","Machine") + ";" + [System.Environment]::GetEnvironmentVariable("Path","User")

# Verify
if (Test-Command "<language-command>") {
    Write-Host "[SUCCESS] <Language> installed successfully!" -ForegroundColor Green
    <language-command> --version
} else {
    Write-Host "[WARNING] May require terminal restart" -ForegroundColor Yellow
}
```

## File Naming Conventions

| Language   | Extension | Example          |
| ---------- | --------- | ---------------- |
| Python     | `.py`     | `solution.py`    |
| JavaScript | `.js`     | `solution.js`    |
| TypeScript | `.ts`     | `solution.ts`    |
| Ruby       | `.rb`     | `solution.rb`    |
| Java       | `.java`   | `solution.java`  |
| C          | `.c`      | `solution.c`     |
| C++        | `.cpp`    | `solution.cpp`   |
| C#         | `.cs`     | `solution.cs`    |
| Go         | `.go`     | `solution.go`    |
| Rust       | `.rs`     | `solution.rs`    |
| PHP        | `.php`    | `solution.php`   |
| Perl       | `.pl`     | `solution.pl`    |
| Bash       | `.sh`     | `solution.sh`    |
| PowerShell | `.ps1`    | `solution.ps1`   |
| Batch      | `.bat`    | `solution.bat`   |
| Scala      | `.scala`  | `solution.scala` |
| Kotlin     | `.kt`     | `solution.kt`    |
| Swift      | `.swift`  | `solution.swift` |
| Lua        | `.lua`    | `solution.lua`   |
| Haskell    | `.hs`     | `solution.hs`    |
| OCaml      | `.ml`     | `solution.ml`    |
| F#         | `.fs`     | `solution.fs`    |
| Elixir     | `.ex`     | `solution.ex`    |
| Clojure    | `.clj`    | `solution.clj`   |
| R          | `.r`      | `solution.r`     |
| Julia      | `.jl`     | `solution.jl`    |
| Dart       | `.dart`   | `solution.dart`  |
| Zig        | `.zig`    | `solution.zig`   |
| Nim        | `.nim`    | `solution.nim`   |

## Testing Workflow

1. Place your solutions in `solutions/`
2. Test them manually:
   ```bash
   cd solutions
   <your-language-command> solution.<ext>         # Should output: 1034
   <your-language-command> solution_part2.<ext>   # Should output: Password (Part 2): 6166
   ```
3. Verify the output matches expected answers
4. Run automated tests:
   ```powershell
   .\scripts\run-quick.ps1        # Tests Part 1
   .\scripts\run-quick-part2.ps1  # Tests Part 2
   ```

## Common Pitfalls

- **Wrong working directory**: Solutions must read `../data/input.txt` relative to `solutions/` directory
- **Extra output**: Part 1 prints only the number, Part 2 prints "Password (Part 2): <number>"
- **Line endings**: Handle both Unix (`\n`) and Windows (`\r\n`) line endings - especially important for Bash
- **Modulo edge cases**: Ensure negative modulo works correctly (e.g., Python vs C)
- **Off-by-one errors**: Start at position 50, positions are 0-99
- **Part 2 crossing logic**: Don't forget to handle circular wrapping when counting crossings

## Improving Existing Solutions

Feel free to:

- Optimize performance
- Improve code clarity
- Add helpful comments
- Fix bugs
- Enhance error handling

Keep changes minimal and preserve the solution's functionality.

## Pull Request Guidelines

1. **One language per PR** - Keep changes focused
2. **Test thoroughly** - Ensure your solution works correctly
3. **Update README** - Add your language to the solutions table
4. **Follow style** - Match existing code conventions
5. **Clear description** - Explain what you added/changed

## Questions?

Open an issue if you:

- Need clarification on the challenge
- Find a bug in existing solutions
- Want to discuss a new feature
- Have trouble getting something to work

## License

By contributing, you agree your code will be licensed under the MIT License. 3. Include the run command in the table

### Pull Request Process

1. Fork the repository
2. Create a feature branch (`git checkout -b add-language-solution`)
3. Commit your changes (`git commit -am 'Add Language solution'`)
4. Push to the branch (`git push origin add-language-solution`)
5. Open a Pull Request

### What to Include in Your PR

- [ ] Solution file named correctly in `solutions/` directory
- [ ] Solution produces correct output for data/example.txt
- [ ] Solution produces correct output for data/input.txt
- [ ] Updated README.md with new language entry
- [ ] Installation script in `scripts/` (if needed)
- [ ] Brief description of any language-specific considerations

## Questions?

Feel free to open an issue if you have questions about contributing or need clarification on any aspect of the challenge or implementation.

## Code of Conduct

- Be respectful and constructive
- Focus on improving the project
- Help others learn and grow
- Keep discussions on-topic

## Recognition

All contributors will be recognized in the project. Thank you for helping make this a comprehensive multi-language reference!
