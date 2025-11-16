# Typst Paper Template

A comprehensive template for writing academic papers in Typst with
built-in style checking, automated builds, and CI/CD integration.

## Features

- **Modular Structure**: Self-contained sections in separate folders
- **Centralized Configuration**: Single `includes.typ` file
- **Bibliography Management**: Hayagriva-style `refs.yml`
- **Style Checking**: Automated checks for writing quality
  - Passive voice detection
  - Nominalization warnings
  - Long sentence detection
  - Bracket/quote matching
  - Line length validation (<80 chars)
- **Build Automation**: Simple build and clean scripts
- **CI/CD Ready**: GitHub Actions workflow included
- **Git Configuration**: Proper `.gitignore` and `.gitattributes`

## Prerequisites

- [Typst](https://github.com/typst/typst) (latest version)
- Perl 5.x (for style checking scripts)
- Bash (for build scripts)

## Quick Start

1. Clone this repository:
   ```bash
   git clone <repository-url>
   cd typst-paper-template
   ```

2. Edit your paper content in the `sections/` folders

3. Update metadata in `main.typ` (title, authors, etc.)

4. Build your paper:
   ```bash
   ./build.sh
   ```

5. Find the PDF in `bin/paper.pdf`

## Project Structure

```
.
├── main.typ                 # Main paper file
├── includes.typ             # Central formatting and functions
├── refs.yml                 # Bibliography (Hayagriva format)
├── build.sh                 # Build script
├── clean.sh                 # Clean artifacts
├── sections/                # Paper sections
│   ├── abstract/
│   │   └── abstract.typ
│   ├── introduction/
│   │   └── introduction.typ
│   ├── methods/
│   │   └── methods.typ
│   ├── results/
│   │   └── results.typ
│   ├── discussion/
│   │   └── discussion.typ
│   └── conclusion/
│       └── conclusion.typ
├── scripts/                 # Style checking scripts
│   ├── check-style.sh
│   ├── check-passive-voice.pl
│   ├── check-nominalizations.pl
│   ├── check-sentence-length.pl
│   ├── check-brackets.pl
│   └── check-line-length.pl
├── bin/                     # Build artifacts (created on build)
└── .github/
    └── workflows/
        └── build-and-check.yml
```

## Usage

### Building the Paper

```bash
./build.sh
```

This compiles `main.typ` and outputs `bin/paper.pdf`.

### Cleaning Build Artifacts

```bash
./clean.sh
```

This removes all files from the `bin/` directory.

### Running Style Checks

Run all style checks:
```bash
./scripts/check-style.sh
```

Run individual checks:
```bash
# Check line length
perl scripts/check-line-length.pl main.typ

# Check passive voice
perl scripts/check-passive-voice.pl sections/introduction/introduction.typ

# Check nominalizations
perl scripts/check-nominalizations.pl sections/methods/methods.typ

# Check sentence length
perl scripts/check-sentence-length.pl sections/discussion/discussion.typ

# Check brackets and quotes
perl scripts/check-brackets.pl main.typ
```

## Writing Your Paper

### Adding Content

Edit the files in `sections/` to add your content:

- `sections/abstract/abstract.typ` - Paper abstract
- `sections/introduction/introduction.typ` - Introduction
- `sections/methods/methods.typ` - Methodology
- `sections/results/results.typ` - Results
- `sections/discussion/discussion.typ` - Discussion
- `sections/conclusion/conclusion.typ` - Conclusion

### Managing References

Add references to `refs.yml` in Hayagriva format:

```yaml
smith2023:
  type: article
  title: Example Article Title
  author:
    - Smith, John
    - Doe, Jane
  date: 2023
  parent:
    type: periodical
    title: Journal Name
    volume: 42
    issue: 3
    page-range: 123-145
```

Cite in your paper:
```typst
Previous work @smith2023 has shown...
```

### Using Helper Functions

The `includes.typ` file provides helper functions:

```typst
// Figures
#fig(
  image("figure.png"),
  caption: [Figure caption]
)

// Tables
#tbl(
  table(...),
  caption: [Table caption]
)

// Code blocks
#code([
  fn main() {
    println!("Hello");
  }
], caption: [Code example])
```

## Style Checking

The template includes several style checking scripts:

### Passive Voice Checker

Detects passive voice constructions (be + past participle):
- "The experiment was conducted..."
- "Results were analyzed..."

### Nominalization Checker

Warns about excessive use of nominalizations:
- Words ending in -tion, -sion, -ment, -ness, -ity, etc.
- Example: "implementation" instead of "implement"

### Sentence Length Checker

Warns about sentences longer than 25 words to improve readability.

### Bracket/Quote Matching

Ensures all brackets (), [], {} and quotes "", '' are properly
matched.

### Line Length Checker

Ensures lines are under 80 characters (excluding URLs) for better
version control.

## CI/CD

The template includes a GitHub Actions workflow that:

1. **Style Checks**: Runs all style checking scripts
2. **Line Ending Check**: Ensures Unix (LF) line endings
3. **Build**: Compiles the paper to PDF
4. **Artifact Upload**: Saves the PDF as a build artifact
5. **Structure Validation**: Checks required files exist

The workflow runs on:
- Push to `main`, `master`, or `develop` branches
- Pull requests to `main` or `master`
- Manual trigger via `workflow_dispatch`

## Customization

### Changing Paper Format

Edit `includes.typ` to modify:
- Page size and margins
- Font and text size
- Heading styles
- Citation style

### Adding New Sections

1. Create a new folder in `sections/`
2. Add your content in a `.typ` file
3. Include it in `main.typ`:
   ```typst
   #include "sections/newsection/newsection.typ"
   ```

### Modifying Style Checks

Edit the Perl scripts in `scripts/` to adjust:
- Maximum sentence length (default: 25 words)
- Maximum line length (default: 80 characters)
- Passive voice patterns
- Nominalization whitelist

## Troubleshooting

### Build Fails

- Ensure Typst is installed and in your PATH
- Check for syntax errors in `.typ` files
- Verify all referenced files exist

### Style Checks Fail

- Review warnings and decide if changes are needed
- Some warnings are informational (e.g., nominalizations)
- Edit scripts to adjust thresholds if needed

### CI/CD Fails

- Check GitHub Actions logs for specific errors
- Ensure all required files are committed
- Verify `.gitattributes` is properly configured

## Contributing

Feel free to:
- Add new style checking scripts
- Improve existing checks
- Add templates for specific paper types
- Enhance the CI/CD workflow

## License

See LICENSE file for details.

## Resources

- [Typst Documentation](https://typst.app/docs)
- [Hayagriva Bibliography Format](https://github.com/typst/hayagriva)
- [Academic Writing Style Guide](https://owl.purdue.edu/owl)
