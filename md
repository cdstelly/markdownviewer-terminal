#!/usr/bin/env python3
"""
Markdown Terminal Viewer - Pretty print markdown files in the terminal
"""

import sys
import re
import os
import argparse


class MarkdownViewer:
    # ANSI color codes
    RESET = "\033[0m"
    BOLD = "\033[1m"
    DIM = "\033[2m"
    ITALIC = "\033[3m"
    UNDERLINE = "\033[4m"

    # Colors
    RED = "\033[31m"
    GREEN = "\033[32m"
    YELLOW = "\033[33m"
    BLUE = "\033[34m"
    MAGENTA = "\033[35m"
    CYAN = "\033[36m"
    WHITE = "\033[37m"
    BRIGHT_RED = "\033[91m"
    BRIGHT_GREEN = "\033[92m"
    BRIGHT_YELLOW = "\033[93m"
    BRIGHT_BLUE = "\033[94m"
    BRIGHT_MAGENTA = "\033[95m"
    BRIGHT_CYAN = "\033[96m"
    BRIGHT_WHITE = "\033[97m"

    # Background colors
    BG_GRAY = "\033[100m"
    BG_BRIGHT_BLACK = "\033[100m"

    def __init__(self):
        self.in_code_block = False
        self.code_block_lang = None
        self.in_table = False
        self.table_alignments = []
        self.footnotes = {}  # Store footnote definitions
        self.link_refs = {}  # Store reference-style link definitions

    def render_line(self, line):
        """Render a single line of markdown"""

        # Strip HTML comments
        line = re.sub(r'<!--.*?-->', '', line)

        # Skip empty lines gracefully
        if not line.strip():
            return ''

        # Code blocks (fenced)
        if line.strip().startswith("```"):
            if not self.in_code_block:
                self.in_code_block = True
                self.code_block_lang = line.strip()[3:].strip()
                return f"{self.DIM}{self.CYAN}╭─ {self.code_block_lang or 'code'} {'─' * (60 - len(self.code_block_lang or 'code'))}{self.RESET}"
            else:
                self.in_code_block = False
                result = f"{self.DIM}{self.CYAN}╰{'─' * 66}{self.RESET}"
                self.code_block_lang = None
                return result

        # Inside code block
        if self.in_code_block:
            return f"{self.BG_GRAY}{self.BRIGHT_WHITE}  {line.rstrip()}{self.RESET}"

        # Indented code blocks (4 spaces or 1 tab)
        if not self.in_code_block and (line.startswith('    ') or line.startswith('\t')):
            # Check if previous line was also indented (part of same code block)
            code_line = line[4:] if line.startswith('    ') else line[1:]
            return f"{self.BG_GRAY}{self.BRIGHT_WHITE}  {code_line.rstrip()}{self.RESET}"

        # Headers (H1-H6)
        if line.startswith("#"):
            header_match = re.match(r'^(#{1,6})\s+(.+)$', line)
            if header_match:
                level = len(header_match.group(1))
                text = self.process_inline(header_match.group(2))

                if level == 1:
                    # Calculate length without ANSI codes for border
                    plain_text = re.sub(r'\033\[[0-9;]+m', '', text)
                    return f"\n{self.BOLD}{self.BRIGHT_MAGENTA}{'═' * len(plain_text)}{self.RESET}\n{self.BOLD}{self.BRIGHT_MAGENTA}{text}{self.RESET}\n{self.BOLD}{self.BRIGHT_MAGENTA}{'═' * len(plain_text)}{self.RESET}\n"
                elif level == 2:
                    plain_text = re.sub(r'\033\[[0-9;]+m', '', text)
                    return f"\n{self.BOLD}{self.BRIGHT_CYAN}{text}{self.RESET}\n{self.BRIGHT_CYAN}{'─' * len(plain_text)}{self.RESET}"
                elif level == 3:
                    return f"\n{self.BOLD}{self.BRIGHT_YELLOW}▶ {text}{self.RESET}"
                elif level == 4:
                    return f"\n{self.BOLD}{self.BRIGHT_GREEN}▸ {text}{self.RESET}"
                elif level == 5:
                    return f"\n{self.BOLD}{self.CYAN}• {text}{self.RESET}"
                else:  # H6
                    return f"\n{self.BOLD}{self.WHITE}· {text}{self.RESET}"

        # Horizontal rules
        if re.match(r'^(\*{3,}|-{3,}|_{3,})\s*$', line.strip()):
            return f"{self.DIM}{self.CYAN}{'─' * 70}{self.RESET}"

        # Blockquotes (including nested)
        if line.strip().startswith(">"):
            # Count the nesting level
            nesting = 0
            temp_line = line.strip()
            while temp_line.startswith(">"):
                nesting += 1
                temp_line = temp_line[1:].strip()

            quote_text = temp_line
            quote_text = self.process_inline(quote_text)

            # Add multiple bars for nested quotes
            bars = "┃ " * nesting
            return f"{self.DIM}{self.CYAN}{bars}{self.ITALIC}{self.BRIGHT_YELLOW}{quote_text}{self.RESET}"

        # Tables - Check for table rows
        if '|' in line and line.strip().startswith('|') or ('|' in line and not self.in_code_block):
            return self.render_table_row(line)

        # Task lists (GitHub-style checkboxes)
        task_match = re.match(r'^(\s*)[-*+]\s+\[([ xX])\]\s+(.+)$', line)
        if task_match:
            indent = task_match.group(1)
            checked = task_match.group(2).lower() == 'x'
            text = task_match.group(3)
            checkbox = f"{self.BRIGHT_GREEN}☑{self.RESET}" if checked else f"{self.DIM}☐{self.RESET}"
            return f"{indent}{checkbox} {self.process_inline(text)}"

        # Unordered lists
        if re.match(r'^\s*[-*+]\s+', line):
            indent_match = re.match(r'^(\s*)', line)
            indent = len(indent_match.group(1)) if indent_match else 0
            text = re.sub(r'^\s*[-*+]\s+', '', line)
            bullet = f"{self.BRIGHT_BLUE}•{self.RESET}"
            return f"{' ' * indent}{bullet} {self.process_inline(text)}"

        # Ordered lists
        if re.match(r'^\s*\d+\.\s+', line):
            indent_match = re.match(r'^(\s*)', line)
            indent = len(indent_match.group(1)) if indent_match else 0
            number_match = re.match(r'^\s*(\d+)\.\s+(.+)$', line)
            if number_match:
                num = number_match.group(1)
                text = number_match.group(2)
                return f"{' ' * indent}{self.BRIGHT_CYAN}{num}.{self.RESET} {self.process_inline(text)}"

        # Reference-style link definitions [id]: url "title"
        link_def = re.match(r'^\[([^\]]+)\]:\s*(\S+)(?:\s+"([^"]*)")?', line.strip())
        if link_def:
            ref_id = link_def.group(1).lower()
            url = link_def.group(2)
            title = link_def.group(3) or ""
            self.link_refs[ref_id] = (url, title)
            return f"{self.DIM}{self.CYAN}[{link_def.group(1)}]: {url}{self.RESET}"

        # Footnote definitions [^1]: text
        footnote_def = re.match(r'^\[\^([^\]]+)\]:\s*(.+)$', line.strip())
        if footnote_def:
            ref = footnote_def.group(1)
            text = footnote_def.group(2)
            self.footnotes[ref] = text
            return f"{self.DIM}{self.CYAN}[{ref}] {self.process_inline(text)}{self.RESET}"

        # Definition lists (term followed by : definition)
        # Only match if it's a short term (< 50 chars) followed by colon and definition
        # Avoid matching URLs, ratios, times, emoji shortcodes, etc.
        if line.strip() and ':' in line and not line.strip().startswith(':'):
            # Don't match lines with emoji shortcodes :emoji:
            if ':' in line and line.count(':') >= 2:
                # Check if this might be an emoji shortcode pattern
                emoji_pattern = re.search(r':[a-z_]+:', line)
                if emoji_pattern:
                    # Process as regular line, not definition list
                    return self.process_inline(line)

            parts = line.split(':', 1)
            if (len(parts) == 2 and parts[1].strip() and
                len(parts[0].strip()) < 50 and
                not '/' in parts[0] and
                not 'http' in line.lower() and
                not parts[0].strip().isdigit() and  # Avoid times like 12:30
                not any(c in parts[0] for c in ['(', ')', '[', ']', '{', '}', '<', '>'])):
                term = parts[0].strip()
                definition = parts[1].strip()
                return f"{self.BOLD}{self.BRIGHT_MAGENTA}{term}:{self.RESET} {self.process_inline(definition)}"

        # Regular paragraph - process inline formatting
        return self.process_inline(line)

    def render_table_row(self, line):
        """Render a table row"""
        # Skip if it's a table separator row (e.g., |---|---|)
        if re.match(r'^\s*\|[\s\-:|]+\|\s*$', line):
            # This is the alignment row
            parts = [p.strip() for p in line.split('|')[1:-1]]
            self.table_alignments = []
            for part in parts:
                if part.startswith(':') and part.endswith(':'):
                    self.table_alignments.append('center')
                elif part.endswith(':'):
                    self.table_alignments.append('right')
                else:
                    self.table_alignments.append('left')
            return f"{self.DIM}{self.CYAN}{'─' * 70}{self.RESET}"

        # Regular table row
        cells = [cell.strip() for cell in line.split('|')]
        # Remove empty first/last cells from | ... |
        if cells and cells[0] == '':
            cells = cells[1:]
        if cells and cells[-1] == '':
            cells = cells[:-1]

        formatted_cells = []
        for i, cell in enumerate(cells):
            processed = self.process_inline(cell)
            # Add padding
            formatted_cells.append(f" {processed} ")

        return f"{self.BRIGHT_CYAN}│{self.RESET}" + f"{self.BRIGHT_CYAN}│{self.RESET}".join(formatted_cells) + f"{self.BRIGHT_CYAN}│{self.RESET}"

    def process_inline(self, text):
        """Process inline markdown formatting"""

        # Emoji shortcodes (process FIRST before any other formatting to protect underscores)
        emoji_map = {
            ':smile:': '😊', ':grin:': '😁', ':joy:': '😂', ':sweat_smile:': '😅',
            ':heart:': '❤️', ':blue_heart:': '💙', ':green_heart:': '💚', ':yellow_heart:': '💛',
            ':star:': '⭐', ':star2:': '🌟',
            ':check:': '✓', ':heavy_check_mark:': '✔️', ':white_check_mark:': '✅',
            ':x:': '✗', ':heavy_x:': '✖️', ':cross_mark:': '❌',
            ':warning:': '⚠️', ':info:': 'ℹ️', ':question:': '❓', ':exclamation:': '❗',
            ':fire:': '🔥', ':rocket:': '🚀', ':zap:': '⚡',
            ':thumbsup:': '👍', ':thumbsdown:': '👎', ':+1:': '👍', ':-1:': '👎',
            ':eyes:': '👀', ':eye:': '👁️',
            ':tada:': '🎉', ':confetti_ball:': '🎊', ':balloon:': '🎈',
            ':bug:': '🐛', ':beetle:': '🪲',
            ':sparkles:': '✨', ':dizzy:': '💫', ':boom:': '💥',
            ':bulb:': '💡', ':mag:': '🔍', ':lock:': '🔒', ':unlock:': '🔓',
            ':key:': '🔑', ':link:': '🔗', ':gear:': '⚙️', ':wrench:': '🔧',
            ':hammer:': '🔨', ':pick:': '⛏️', ':construction:': '🚧',
            ':package:': '📦', ':file_folder:': '📁', ':open_file_folder:': '📂',
            ':page_facing_up:': '📄', ':clipboard:': '📋', ':pencil:': '✏️', ':pencil2:': '✏️',
            ':book:': '📖', ':books:': '📚', ':bookmark:': '🔖',
            ':computer:': '💻', ':keyboard:': '⌨️', ':desktop:': '🖥️', ':printer:': '🖨️',
            ':floppy_disk:': '💾', ':cd:': '💿', ':dvd:': '📀',
            ':hourglass:': '⌛', ':watch:': '⌚', ':alarm_clock:': '⏰',
            ':bell:': '🔔', ':loudspeaker:': '📢', ':mega:': '📣',
            ':trophy:': '🏆', ':medal:': '🏅', ':1st_place:': '🥇', ':2nd_place:': '🥈', ':3rd_place:': '🥉',
        }
        for shortcode, emoji in emoji_map.items():
            text = text.replace(shortcode, emoji)

        # Inline code (process early to protect from other formatting)
        text = re.sub(
            r'`([^`]+)`',
            lambda m: f"{self.BG_GRAY}{self.BRIGHT_WHITE} {m.group(1)} {self.RESET}",
            text
        )

        # HTML entities
        html_entities = {
            '&lt;': '<',
            '&gt;': '>',
            '&amp;': '&',
            '&quot;': '"',
            '&apos;': "'",
            '&nbsp;': ' ',
            '&copy;': '©',
            '&reg;': '®',
            '&trade;': '™',
        }
        for entity, char in html_entities.items():
            text = text.replace(entity, char)

        # Bold and italic (***text*** or ___text___)
        text = re.sub(
            r'(\*{3}|_{3})(.+?)\1',
            lambda m: f"{self.BOLD}{self.ITALIC}{self.BRIGHT_WHITE}{m.group(2)}{self.RESET}",
            text
        )

        # Bold (**text** or __text__)
        text = re.sub(
            r'(\*{2}|_{2})(.+?)\1',
            lambda m: f"{self.BOLD}{self.BRIGHT_WHITE}{m.group(2)}{self.RESET}",
            text
        )

        # Italic (*text* or _text_)
        text = re.sub(
            r'(\*|_)(.+?)\1',
            lambda m: f"{self.ITALIC}{self.BRIGHT_YELLOW}{m.group(2)}{self.RESET}",
            text
        )

        # Strikethrough (~~text~~)
        text = re.sub(
            r'~~(.+?)~~',
            lambda m: f"{self.DIM}{m.group(1)}{self.RESET}",
            text
        )

        # Highlight (==text==)
        text = re.sub(
            r'==(.+?)==',
            lambda m: f"\033[43m\033[30m{m.group(1)}{self.RESET}",
            text
        )

        # Keyboard keys (<kbd>text</kbd>)
        text = re.sub(
            r'<kbd>(.+?)</kbd>',
            lambda m: f"{self.DIM}⌨  [{self.BRIGHT_WHITE}{m.group(1)}{self.RESET}{self.DIM}]{self.RESET}",
            text
        )

        # Superscript (x^2^ or <sup>text</sup>)
        text = re.sub(r'\^(.+?)\^', lambda m: f"^({m.group(1)})", text)
        text = re.sub(r'<sup>(.+?)</sup>', lambda m: f"^({m.group(1)})", text)

        # Subscript (H~2~O or <sub>text</sub>)
        text = re.sub(r'~(.+?)~(?!~)', lambda m: f"_({m.group(1)})", text)
        text = re.sub(r'<sub>(.+?)</sub>', lambda m: f"_({m.group(1)})", text)

        # Footnote references [^1]
        text = re.sub(
            r'\[\^([^\]]+)\]',
            lambda m: f"{self.DIM}{self.CYAN}[{m.group(1)}]{self.RESET}",
            text
        )

        # Images ![alt](url) - Process before links!
        text = re.sub(
            r'!\[([^\]]*)\]\(([^\)]+)\)',
            lambda m: f"{self.BRIGHT_GREEN}🖼  {m.group(1) or 'Image'}{self.RESET} {self.DIM}({m.group(2)}){self.RESET}",
            text
        )

        # Links [text](url)
        text = re.sub(
            r'\[([^\]]+)\]\(([^\)]+)\)',
            lambda m: f"{self.UNDERLINE}{self.BRIGHT_BLUE}{m.group(1)}{self.RESET} {self.DIM}({m.group(2)}){self.RESET}",
            text
        )

        # Reference-style links [text][ref] or [text][]
        def replace_ref_link(match):
            link_text = match.group(1)
            ref_id = (match.group(2) or link_text).lower()
            if ref_id in self.link_refs:
                url, title = self.link_refs[ref_id]
                return f"{self.UNDERLINE}{self.BRIGHT_BLUE}{link_text}{self.RESET} {self.DIM}({url}){self.RESET}"
            return match.group(0)  # Return original if ref not found

        text = re.sub(r'\[([^\]]+)\]\[([^\]]*)\]', replace_ref_link, text)

        # Bare URLs (auto-linking)
        text = re.sub(
            r'(?<!["\(>])(https?://[^\s<>"]+)',
            lambda m: f"{self.UNDERLINE}{self.BRIGHT_BLUE}{m.group(1)}{self.RESET}",
            text
        )

        # Email addresses
        text = re.sub(
            r'\b([a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,})\b',
            lambda m: f"{self.UNDERLINE}{self.BRIGHT_BLUE}{m.group(1)}{self.RESET}",
            text
        )

        # Abbreviations (e.g., HTML, CSS, API - all caps 2+ letters)
        text = re.sub(
            r'\b([A-Z]{2,})\b',
            lambda m: f"{self.BOLD}{m.group(1)}{self.RESET}",
            text
        )

        return text

    def render(self, content):
        """Render the entire markdown content"""
        lines = content.split('\n')
        output = []

        for line in lines:
            rendered = self.render_line(line)
            output.append(rendered)

        return '\n'.join(output)


def main():
    parser = argparse.ArgumentParser(
        description='Pretty print markdown files in the terminal',
        formatter_class=argparse.RawDescriptionHelpFormatter,
        epilog="""
Examples:
  md README.md              # View a markdown file
  md file.md --no-color     # Disable colors
  md --version              # Show version
  cat file.md | md -        # Read from stdin
        """
    )
    parser.add_argument('file', help='Markdown file to view (use "-" for stdin)')
    parser.add_argument('--no-color', '--no-colour', action='store_true',
                        help='Disable colored output')
    parser.add_argument('--version', action='version', version='md 2.2.0')

    args = parser.parse_args()

    # Read content
    try:
        if args.file == '-' or args.file == '/dev/stdin':
            content = sys.stdin.read()
        else:
            if not os.path.exists(args.file):
                print(f"{MarkdownViewer.RED}Error: File '{args.file}' not found{MarkdownViewer.RESET}")
                sys.exit(1)
            with open(args.file, 'r', encoding='utf-8') as f:
                content = f.read()

        viewer = MarkdownViewer()
        rendered = viewer.render(content)

        # Strip ANSI codes if --no-color
        if args.no_color:
            rendered = re.sub(r'\033\[[0-9;]+m', '', rendered)

        print(rendered)

    except KeyboardInterrupt:
        print()
        sys.exit(0)
    except Exception as e:
        print(f"{MarkdownViewer.RED}Error: {e}{MarkdownViewer.RESET}")
        sys.exit(1)


if __name__ == "__main__":
    main()
