# Markdown Terminal Viewer

A beautiful command-line markdown viewer with rich formatting and colors.

## Features

### Core Formatting
- **Headers**: Six levels of headers with different colors and styles
- **Text Formatting**: Bold, italic, bold-italic, strikethrough, and ==highlighting==
- **Code Blocks**: Fenced (```) and indented (4 spaces) code blocks
- **Inline Code**: Styled inline code snippets with gray background
- **Horizontal Rules**: Visual separators

### Lists
- **Ordered Lists**: Numbered lists with colored numbers
- **Unordered Lists**: Bullet lists with proper indentation
- **Task Lists**: GitHub-style checkboxes [x] and [ ]
- **Definition Lists**: Term: definition pairs

### Rich Content
- **Links**: Regular `[text](url)` and reference-style `[text][ref]` links
- **Images**: Image indicators with emoji and alt text
- **Blockquotes**: Styled quote blocks with vertical bars (supports nesting!)
- **Footnotes**: Full footnote support with `[^1]` syntax
- **Tables**: Full table support with alignment (left, center, right)
- **Keyboard Keys**: Special formatting for <kbd>keys</kbd>
- **Emojis**: 60+ shortcode support (:smile:, :rocket:, :fire:, etc.)
- **HTML Entities**: Proper rendering of &copy;, &reg;, etc.
- **HTML Comments**: Automatically stripped from output

### Automatic Detection
- **Bare URLs**: Automatically detected and formatted (https://example.com)
- **Email Addresses**: Auto-formatted as links (user@example.com)
- **Abbreviations**: ALL CAPS words automatically bolded (HTML, API, CSS)

### Scientific Notation
- **Superscript**: x^2^ or <sup>2</sup> renders as x^(2)
- **Subscript**: H~2~O or <sub>2</sub> renders as H_(2)O

## Installation

1. Make sure Python 3 is installed
2. Copy the `md` script to a directory in your PATH (e.g., `/usr/local/bin/`)
3. Make it executable: `chmod +x md`

## Usage

### Basic Usage

```bash
md <file>                 # View a markdown file
md --help                 # Show help message
md --version              # Show version (2.2.0)
```

### Advanced Usage

```bash
# Read from stdin
cat README.md | md -
echo "# Hello" | md -

# Disable colors (for piping or logging)
md file.md --no-color
md file.md --no-colour    # British spelling also supported

# Pipe through pager
md LONG_FILE.md | less -R

# Search within rendered output
md file.md | grep "keyword"
```

### Installation

```bash
# Option 1: Copy to PATH
sudo cp md /usr/local/bin/
chmod +x /usr/local/bin/md

# Option 2: Create symlink
ln -s /Users/cdstelly/code/mdcliviewer/md /usr/local/bin/md
```

## Styling

The viewer uses ANSI color codes to create beautiful formatting:

### Headers
- **H1**: Bright magenta with double-line borders (═)
- **H2**: Bright cyan with single-line underline (─)
- **H3**: Bright yellow with arrow (▶)
- **H4**: Bright green with arrow (▸)
- **H5**: Cyan with bullet (•)
- **H6**: White with dot (·)

### Text & Code
- **Bold**: Bright white bold
- **Italic**: Yellow italic
- **Highlight**: Yellow background with black text
- **Strikethrough**: Dimmed text
- **Inline Code**: Gray background with white text
- **Code Blocks**: Gray background with cyan decorative borders (╭─╰)

### Lists & Content
- **Unordered Lists**: Blue bullets (•)
- **Ordered Lists**: Cyan numbers
- **Task Lists**: Green checkmarks (☑) and gray checkboxes (☐)
- **Blockquotes**: Cyan vertical bar (┃) with yellow italic text
- **Tables**: Cyan borders (│) with proper cell separation
- **Links**: Underlined bright blue with dimmed URL
- **Images**: Green icon (🖼) with dimmed path
- **Keyboard Keys**: Keyboard emoji (⌨) with bracketed keys

## Testing

Test the viewer with the included sample files:

```bash
./md sample.md                # Basic features
./md test-enhanced.md         # Enhanced features
./md comprehensive-test.md    # All features
```

## Supported Emoji Shortcodes (60+)

The viewer supports 60+ emoji shortcodes organized by category:

### Emotions & Reactions
`:smile:` 😊 `:grin:` 😁 `:joy:` 😂 `:thumbsup:` 👍 `:thumbsdown:` 👎 `:eyes:` 👀

### Hearts & Love
`:heart:` ❤️ `:blue_heart:` 💙 `:green_heart:` 💚 `:yellow_heart:` 💛

### Status & Indicators
`:check:` ✓ `:heavy_check_mark:` ✔️ `:white_check_mark:` ✅ `:x:` ✗ `:cross_mark:` ❌

### Alerts & Info
`:warning:` ⚠️ `:info:` ℹ️ `:question:` ❓ `:exclamation:` ❗

### Energy & Action
`:fire:` 🔥 `:rocket:` 🚀 `:zap:` ⚡ `:sparkles:` ✨ `:boom:` 💥 `:dizzy:` 💫

### Development & Tools
`:bug:` 🐛 `:wrench:` 🔧 `:hammer:` 🔨 `:gear:` ⚙️ `:construction:` 🚧 `:pick:` ⛏️

### Files & Documents
`:file_folder:` 📁 `:open_file_folder:` 📂 `:page_facing_up:` 📄 `:clipboard:` 📋 `:pencil:` ✏️ `:book:` 📖 `:books:` 📚 `:bookmark:` 🔖

### Technology & Devices
`:computer:` 💻 `:keyboard:` ⌨️ `:desktop:` 🖥️ `:printer:` 🖨️ `:package:` 📦 `:floppy_disk:` 💾 `:cd:` 💿

### Security & Access
`:lock:` 🔒 `:unlock:` 🔓 `:key:` 🔑 `:link:` 🔗

### Achievements & Success
`:trophy:` 🏆 `:medal:` 🏅 `:1st_place:` 🥇 `:2nd_place:` 🥈 `:3rd_place:` 🥉

### Celebration
`:tada:` 🎉 `:confetti_ball:` 🎊 `:balloon:` 🎈

### Time & Communication
`:hourglass:` ⌛ `:watch:` ⌚ `:alarm_clock:` ⏰ `:bell:` 🔔 `:loudspeaker:` 📢

### Utility
`:bulb:` 💡 `:mag:` 🔍 `:star:` ⭐ `:star2:` 🌟

See `test-iteration3.md` for a complete visual reference!

## Requirements

- Python 3.x
- Terminal with ANSI color support (most modern terminals)

## Tips

- Works great with `less -R` for pagination: `md file.md | less -R`
- Pipe to `grep` to search: `md file.md | grep "keyword"`
- Works with standard terminal operations and redirects

## License

MIT
