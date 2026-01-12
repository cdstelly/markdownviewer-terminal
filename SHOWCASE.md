# Markdown Terminal Viewer Showcase

Welcome to the complete feature showcase! This document demonstrates every feature of the **md** viewer. :tada:

[repo]: https://github.com/anthropics/markdown-viewer "Official Repository"
[docs]: https://docs.example.com "Documentation"

---

## Part 1: Headers & Text Formatting

# Level 1 Header - Largest and Most Prominent
## Level 2 Header - Section Titles
### Level 3 Header - Subsections
#### Level 4 Header - Sub-subsections
##### Level 5 Header - Minor Sections
###### Level 6 Header - Smallest Headers

Headers support **bold**, *italic*, `code`, and :sparkles: emojis!

### Text Styling

This is **bold text** and this is *italic text*.

You can combine them: ***bold and italic*** together.

Here's ~~strikethrough~~ text and ==highlighted== text.

Mathematical notation: E = mc^2^ (superscript)

Chemical formulas: H~2~O and CO~2~ (subscript)

---

## Part 2: Code Blocks

### Fenced Code Blocks

```python
def fibonacci(n):
    """Calculate the nth Fibonacci number."""
    if n <= 1:
        return n
    return fibonacci(n-1) + fibonacci(n-2)

# Usage
result = fibonacci(10)
print(f"The 10th Fibonacci number is {result}")
```

```javascript
// Arrow function example
const greet = (name) => {
    console.log(`Hello, ${name}! Welcome to the terminal.`);
};

greet("World");
```

```bash
#!/bin/bash
# Shell script example
for file in *.md; do
    echo "Processing: $file"
    md "$file" | less -R
done
```

### Indented Code Blocks

Traditional 4-space indented code:

    function oldSchool() {
        return "Still works!";
    }

    const x = 42;

Inline code looks like this: `const answer = 42;`

---

## Part 3: Lists

### Unordered Lists

- First level item
- Another first level
  - Second level nested
  - Another second level
    - Third level nested
    - Deep nesting works!
- Back to first level

Alternative bullet styles:
* Asterisk bullets
+ Plus sign bullets
- Minus sign bullets

### Ordered Lists

1. First item
2. Second item
3. Third item
   1. Nested ordered
   2. Another nested
      1. Triple nested!
4. Back to main list

### Task Lists

Project checklist:
- [x] Create markdown viewer :white_check_mark:
- [x] Add color support
- [x] Implement all features
- [ ] World domination :rocket:
- [ ] Write more documentation

### Definition Lists

HTTP: HyperText Transfer Protocol
API: Application Programming Interface
JSON: JavaScript Object Notation
REST: Representational State Transfer
CLI: Command Line Interface

---

## Part 4: Blockquotes

> This is a simple blockquote.
> It can span multiple lines.

> **Blockquotes** can contain *formatting* and `code`.

### Nested Blockquotes

> Level 1 quote
>> Level 2 - nested quote
>>> Level 3 - deeply nested!
>>>> Level 4 - very deep
>>>>> Level 5 - ultra deep!

> You can also have quotes with lists:
> - Item one
> - Item two
>> And nested quotes with code:
>> `nested_code = True`

---

## Part 5: Links & References

### Regular Links

Visit [Google](https://google.com) for search.

Check out the [GitHub repository](https://github.com) for code.

### Reference-Style Links

This uses a [reference link][repo] and another [reference][docs].

You can also use implicit references: [repo][] and [docs][].

The same reference works multiple times: [repo][], [repo][], [repo][]!

### Bare URLs

Bare URLs are auto-detected: https://www.anthropic.com

Email addresses too: support@example.com and info@company.org

### Images

![Terminal Icon](https://example.com/terminal.png)

![Sample Screenshot](https://example.com/screenshot.jpg)

---

## Part 6: Tables

### Simple Table

| Feature | Status | Priority |
|---------|--------|----------|
| Headers | ✅ Done | High |
| Lists | ✅ Done | High |
| Tables | ✅ Done | Medium |
| Emojis | ✅ Done | Low |

### Table with Alignment

| Left Aligned | Center Aligned | Right Aligned |
|:-------------|:--------------:|--------------:|
| Text | Text | Text |
| $10.00 | $20.00 | $30.00 |
| Alpha | Beta | Gamma |

### Table with Formatting

| Name | Description | Link |
|------|-------------|------|
| **Bold** | Using `code` | [Click][repo] |
| *Italic* | With ==highlight== | https://example.com |
| ~~Strike~~ | And :heart: emoji | support@example.com |

---

## Part 7: Special Elements

### Keyboard Keys

Copy: <kbd>Ctrl</kbd>+<kbd>C</kbd> or <kbd>Cmd</kbd>+<kbd>C</kbd>

Paste: <kbd>Ctrl</kbd>+<kbd>V</kbd> or <kbd>Cmd</kbd>+<kbd>V</kbd>

Save: <kbd>Ctrl</kbd>+<kbd>S</kbd>

Quit: <kbd>Ctrl</kbd>+<kbd>Q</kbd> or <kbd>Cmd</kbd>+<kbd>Q</kbd>

### HTML Entities

Copyright &copy; 2024 | Registered &reg; | Trademark &trade;

Mathematical: &lt; less than, &gt; greater than, &amp; ampersand

Special: &nbsp; (non-breaking space)

### Footnotes

This paragraph has a footnote[^1] and another one[^note].

You can reference the same footnote[^1] multiple times.

Here's a footnote with special content[^special].

[^1]: This is the first footnote with simple text.

[^note]: This is a named footnote. It can have longer identifiers.

[^special]: This footnote contains **bold**, *italic*, `code`, and a [link][repo]!

---

## Part 8: Emojis Showcase

### Emotions & Reactions
:smile: :grin: :joy: :sweat_smile: :thumbsup: :thumbsdown: :+1: :-1: :eyes:

### Hearts & Love
:heart: :blue_heart: :green_heart: :yellow_heart:

### Status Indicators
:check: :heavy_check_mark: :white_check_mark: :x: :heavy_x: :cross_mark:

### Alerts & Information
:warning: :info: :question: :exclamation:

### Energy & Action
:fire: :rocket: :zap: :sparkles: :dizzy: :boom:

### Development & Tools
:bug: :beetle: :wrench: :hammer: :gear: :construction: :pick:

### Files & Documents
:file_folder: :open_file_folder: :page_facing_up: :clipboard: :pencil: :pencil2:
:book: :books: :bookmark:

### Technology
:computer: :keyboard: :desktop: :printer: :package:
:floppy_disk: :cd: :dvd:

### Security & Access
:lock: :unlock: :key: :link:

### Achievements
:trophy: :medal: :1st_place: :2nd_place: :3rd_place:

### Celebration
:tada: :confetti_ball: :balloon:

### Time & Communication
:hourglass: :watch: :alarm_clock: :bell: :loudspeaker: :mega:

### Utility
:bulb: :mag: :star: :star2:

---

## Part 9: Complex Examples

### Mixed Content Paragraph

This paragraph demonstrates **bold text** with *italic text* and ***both combined***.
It includes `inline code`, a [reference link][repo], a bare URL https://example.com,
an email address dev@company.com, abbreviations like HTML and API, superscript x^2^,
subscript H~2~O, ~~strikethrough~~, ==highlight==, and emojis :rocket: :fire: :sparkles:!

### Nested Combinations

> **Quote with formatting**
>
> This quote contains:
> - A list item with `code`
> - A [link][docs] and :star: emoji
> - Mathematical formula: E = mc^2^[^einstein]
>
>> **Nested quote** with a table:
>>
>> | A | B |
>> |---|---|
>> | 1 | 2 |

[^einstein]: Einstein's equation from special relativity.

### Code with Context

Here's how to use the viewer:

```bash
# View a file
md README.md

# With pagination
md LONG_FILE.md | less -R

# From stdin
cat file.md | md -

# Without colors
md file.md --no-color
```

The `md` command supports all standard terminal operations! :white_check_mark:

---

## Part 10: All Features Summary

This document showcased:

1. ✅ Six header levels (H1-H6)
2. ✅ All text formatting (bold, italic, strike, highlight, super/sub)
3. ✅ Fenced code blocks with language labels
4. ✅ Indented code blocks (4 spaces)
5. ✅ Inline code
6. ✅ Unordered lists (3 levels+)
7. ✅ Ordered lists (nested)
8. ✅ Task lists with checkboxes
9. ✅ Definition lists
10. ✅ Blockquotes (5 levels+ nesting)
11. ✅ Regular links
12. ✅ Reference-style links
13. ✅ Bare URL detection
14. ✅ Email detection
15. ✅ Images
16. ✅ Tables with alignment
17. ✅ Keyboard keys
18. ✅ HTML entities
19. ✅ Footnotes
20. ✅ 60+ emoji shortcodes
21. ✅ Abbreviation detection
22. ✅ Horizontal rules
23. ✅ HTML comment stripping

---

**Thank you for using the Markdown Terminal Viewer!** :tada:

Version: 2.2.0 | Created with :heart: by Claude

---

*This showcase demonstrates every feature. Try viewing it with:*
```bash
md SHOWCASE.md
```
