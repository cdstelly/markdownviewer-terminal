# Complete Feature List

This markdown viewer supports a comprehensive set of features for beautiful terminal rendering.

## Text Formatting

- **Bold text** using `**text**` or `__text__`
- *Italic text* using `*text*` or `_text_`
- ***Bold and italic*** using `***text***` or `___text___`
- ~~Strikethrough~~ using `~~text~~`
- ==Highlighted text== using `==text==`
- `Inline code` using backticks
- HTML entities: &copy; &reg; &trade; &lt; &gt; &amp;

## Headers (H1-H6)

All six levels of headers with unique styling:
- H1: Double-line borders in bright magenta
- H2: Single underline in bright cyan
- H3: Arrow (▶) in bright yellow
- H4: Small arrow (▸) in bright green
- H5: Bullet (•) in cyan
- H6: Dot (·) in white

Headers support inline formatting and emojis!

## Lists

### Unordered Lists
- Support for `-`, `*`, or `+` markers
- Nested lists with proper indentation
- Blue bullet points (•)

### Ordered Lists
1. Numbered lists with any starting number
2. Nested numbered lists
3. Cyan-colored numbers

### Task Lists
- [x] Completed tasks with green checkmarks (☑)
- [ ] Pending tasks with gray checkboxes (☐)
- GitHub-style `[x]` and `[ ]` syntax

### Definition Lists
Term: Definition format automatically detected
HTML: HyperText Markup Language
CSS: Cascading Style Sheets

## Code

### Inline Code
Use `backticks` for inline code with gray background and white text.

### Fenced Code Blocks
```python
def hello():
    print("Syntax highlighting!")
```

Features:
- Language labels shown at top
- Decorative borders (╭─╰)
- Gray background with white text
- Empty lines preserved

## Tables

Full table support with:
- Column headers
- Cell separators with vertical bars (│)
- Alignment indicators (`:---`, `:---:`, `---:`)
- Inline formatting within cells

| Feature | Status | Notes |
|---------|:------:|-------|
| Tables | ✓ | Fully supported |

## Rich Content

### Links
[Link text](url) displayed as underlined blue text with dimmed URL

### Images
![Alt text](url) shown with image icon (🖼) and path

### Blockquotes
> Blockquotes use vertical bars (┃)
> With italic yellow text
> And support **inline** formatting

### Keyboard Keys
Press <kbd>Ctrl</kbd>+<kbd>C</kbd> for special key formatting with keyboard emoji (⌨)

### Horizontal Rules
Three or more `---`, `***`, or `___` create visual separators

---

## Emojis

Shortcode support for common emojis:
- :smile: → 😊
- :heart: → ❤️
- :star: → ⭐
- :check: → ✓
- :x: → ✗
- :warning: → ⚠️
- :info: → ℹ️
- :fire: → 🔥
- :rocket: → 🚀
- :thumbsup: → 👍
- :thumbsdown: → 👎
- :eyes: → 👀
- :tada: → 🎉
- :bug: → 🐛
- :sparkles: → ✨

## Special Features

- **HTML Comments**: Automatically stripped `<!-- like this -->`
- **Empty Lines**: Handled gracefully without extra output
- **Nested Formatting**: Mix bold, italic, code, links, etc.
- **Standard Operations**: Works with pipes, grep, less, etc.
- **STDIN Support**: Can read from `/dev/stdin`

## Color Scheme

Carefully chosen colors for readability:
- Bright colors for headers and important elements
- Dimmed colors for secondary information
- Gray backgrounds for code
- Cyan for structural elements (borders, bars)
- Yellow for emphasis (italic, highlights)
- White/bright white for content
- Blue for interactive elements (links, bullets)
- Green for success indicators (checkboxes)

## Terminal Compatibility

- Works with any terminal supporting ANSI color codes
- Compatible with standard terminal operations
- Preserves formatting through pipes
- Works with `less -R` for pagination
- Searchable with `grep`
- Redirectable to files (with ANSI codes)
