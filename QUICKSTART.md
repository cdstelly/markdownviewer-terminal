# Quick Start Guide

Get started with the Markdown Terminal Viewer in 60 seconds! :rocket:

## Installation

### Automatic Installation

```bash
./install.sh
```

Choose your preferred installation method when prompted.

### Manual Installation

```bash
# Copy to system directory (requires sudo)
sudo cp md /usr/local/bin/
sudo chmod +x /usr/local/bin/md

# Or install to user directory (no sudo)
mkdir -p ~/.local/bin
cp md ~/.local/bin/
chmod +x ~/.local/bin/md
export PATH="$HOME/.local/bin:$PATH"
```

## Basic Usage

```bash
# View a markdown file
md README.md

# View from stdin
cat file.md | md -
echo "# Hello World" | md -

# Get help
md --help

# Check version
md --version
```

## Advanced Usage

```bash
# With pagination (recommended for long files)
md LONG_FILE.md | less -R

# Search within rendered output
md file.md | grep "keyword"

# Disable colors (for logging or piping)
md file.md --no-color

# Save rendered output
md file.md > output.txt
```

## Features at a Glance

### Text Formatting
- **Bold**, *italic*, ***bold-italic***
- ~~Strikethrough~~, ==highlight==
- x^2^ superscript, H~2~O subscript

### Code
- ``` fenced code blocks with language labels
- `inline code` highlighting
- Indented code blocks (4 spaces)

### Lists
- Bullet lists (-, *, +)
- Numbered lists (1. 2. 3.)
- Task lists (- [x] done, - [ ] pending)

### Links & Media
- [Regular links](url)
- [Reference][style] links
- Auto-detected https://urls.com
- Auto-detected email@example.com
- ![Images](url)

### Structure
- Six header levels (# to ######)
- > Blockquotes (nestable!)
- Horizontal rules (---)
- | Tables | with | alignment |
- Footnotes[^1]

### Special
- 60+ :emoji: shortcodes
- <kbd>Keyboard</kbd> keys
- HTML entities (&copy;, &reg;)
- HTML comments (stripped)
- ALL CAPS abbreviations auto-bolded

## Try It Out!

```bash
# View the complete showcase
md SHOWCASE.md | less -R

# See all features
md FEATURES.md

# Check version history
md CHANGELOG.md

# Read the full README
md README.md
```

## Tips & Tricks

### Pagination
Always use `less -R` for long files to preserve colors:
```bash
md LONG_FILE.md | less -R
```

### Integration
Add to your shell aliases:
```bash
# ~/.bashrc or ~/.zshrc
alias mdv='md'
alias mdless='md "$@" | less -R'
```

### Plain Text Output
Need plain text without colors?
```bash
md file.md --no-color
```

### Piping
The viewer works great in pipelines:
```bash
cat *.md | md - | grep "TODO"
```

## Getting Help

- **Help**: `md --help`
- **Version**: `md --version`
- **Examples**: `md SHOWCASE.md`
- **Features**: `md FEATURES.md`
- **Changelog**: `md CHANGELOG.md`

## Requirements

- Python 3.x (that's it!)
- Any ANSI-compatible terminal

## What's Next?

1. View the showcase: `md SHOWCASE.md`
2. Try your own files: `md YOUR_FILE.md`
3. Explore all features: `md FEATURES.md`

---

**Enjoy beautiful markdown in your terminal!** :sparkles:

[^1]: Footnotes appear at the bottom with references.
