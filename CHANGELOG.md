# Changelog

All notable changes to the Markdown Terminal Viewer.

## [2.2.0] - 2026-01-12

### Added - Iteration 5
- **Indented code blocks** - Support for 4-space or tab-indented code
  - Alternative to fenced code blocks
  - Automatically detects and formats indented code
- **Reference-style links** - Full support for reference links
  - `[text][ref]` syntax
  - `[text][]` shortcut (uses text as ref)
  - Link definitions `[ref]: url "title"`
  - References can be reused multiple times
- **Performance improvements** - Optimized for large files

## [2.1.0] - 2026-01-12

### Added - Iteration 4
- **Nested blockquotes** - Support for multiple levels of quote nesting with visual bars
  - `>` Level 1
  - `>>` Level 2
  - `>>>` Level 3 and beyond
- **Footnote support** - Full footnote functionality
  - Inline references with `[^1]` syntax
  - Definitions with `[^1]: text` syntax
  - Footnotes can be referenced multiple times
  - Work in quotes, tables, and all content types
- **Improved emoji detection** - Fixed conflicts with definition lists
  - Emoji shortcodes now work in all contexts including headers

### Fixed
- Definition list detection no longer interferes with emoji shortcodes
- Emoji processing correctly handles `:emoji:` patterns in all line types

## [2.0.0] - 2026-01-11

### Added - Iteration 3
- **Command-line arguments** with argparse
  - `--help` flag for usage information
  - `--version` flag showing version 2.0.0
  - `--no-color` flag to disable colored output
  - Support for `-` to read from stdin
- **Automatic URL detection** - Bare URLs are now automatically underlined and colored
- **Email address detection** - Automatically formats email addresses as links
- **Abbreviation detection** - ALL CAPS words (2+ letters) are automatically bolded
- **Superscript support** using `^text^` or `<sup>text</sup>` syntax
- **Subscript support** using `~text~` or `<sub>text</sub>` syntax (not conflicting with strikethrough)
- **60+ emoji shortcodes** including:
  - Emotions: :smile: :grin: :joy:
  - Hearts: :heart: :blue_heart: :green_heart: :yellow_heart:
  - Symbols: :star: :fire: :rocket: :zap: :sparkles:
  - Status: :check: :x: :warning: :info:
  - Dev tools: :bug: :wrench: :gear: :construction:
  - Files: :file_folder: :clipboard: :book: :package:
  - Tech: :computer: :keyboard: :floppy_disk:
  - Achievements: :trophy: :medal: :1st_place:
  - And many more!

### Improved
- **Emoji processing** moved to beginning of inline processing to prevent conflicts with italic/bold markers
- **Definition list detection** improved to avoid false matches with URLs, times, and ratios
- **Error handling** with KeyboardInterrupt support
- **Help text** with examples

### Added - Iteration 2
- **Table support** with column alignment (left, center, right)
- **Task lists** with GitHub-style `[x]` and `[ ]` checkboxes
- **Highlight syntax** using `==text==`
- **Keyboard key** formatting with `<kbd>key</kbd>` syntax
- **HTML entity** rendering (&copy;, &reg;, &trade;, etc.)
- **HTML comment** stripping
- **Definition lists** with automatic term: definition detection
- **Enhanced headers** that support inline formatting and emojis
- **Enhanced blockquotes** that support inline formatting
- 15 emoji shortcodes (:smile:, :rocket:, :fire:, etc.)

### Added - Iteration 1 (Initial Release)
- Six levels of headers with unique colors and symbols
- Text formatting: bold, italic, bold-italic, strikethrough
- Fenced code blocks with language labels and decorative borders
- Inline code with gray background
- Unordered lists with bullet points
- Ordered lists with colored numbers
- Blockquotes with vertical bars
- Links with URLs displayed
- Images with emoji indicators
- Horizontal rules
- ANSI color codes for beautiful terminal output
- Hashtag removal from headers

## Version History

- **1.0.0** - Initial release with core markdown features
- **1.5.0** - Added tables, task lists, highlights, and keyboard keys
- **2.0.0** - Added CLI arguments, auto-linking, scientific notation, and 60+ emojis
