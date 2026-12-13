#!/usr/bin/env python3
"""Print WCAG 2.2 contrast ratios for pairs of colours.

Usage: contrast.py FOREGROUND BACKGROUND [FOREGROUND BACKGROUND ...]

Colours are hex, with or without '#', in 3- or 6-digit form. For each
pair, prints the ratio and whether it meets 4.5:1 (normal text), 3:1
(large text and non-text elements such as borders and focus) and 7:1
(AAA text). Exits 2 on bad input, 1 if any pair is below 3:1, else 0.
"""

import sys


def parse(value):
    digits = value.strip().lstrip("#")
    if len(digits) == 3:
        digits = "".join(c * 2 for c in digits)
    if len(digits) != 6:
        raise ValueError(f"not a hex colour: {value}")
    return [int(digits[i : i + 2], 16) / 255 for i in (0, 2, 4)]


def luminance(rgb):
    linear = [c / 12.92 if c <= 0.04045 else ((c + 0.055) / 1.055) ** 2.4 for c in rgb]
    return 0.2126 * linear[0] + 0.7152 * linear[1] + 0.0722 * linear[2]


def ratio(foreground, background):
    light, dark = sorted((luminance(foreground), luminance(background)), reverse=True)
    return (light + 0.05) / (dark + 0.05)


def main(args):
    if not args or len(args) % 2:
        print(__doc__.strip(), file=sys.stderr)
        return 2
    failed = False
    for fg, bg in zip(args[0::2], args[1::2]):
        try:
            value = ratio(parse(fg), parse(bg))
        except ValueError as error:
            print(error, file=sys.stderr)
            return 2
        marks = [
            f"text {'pass' if value >= 4.5 else 'FAIL'}",
            f"non-text {'pass' if value >= 3 else 'FAIL'}",
            f"AAA {'pass' if value >= 7 else 'no'}",
        ]
        failed = failed or value < 3
        print(f"#{fg.lstrip('#')} on #{bg.lstrip('#')}: {value:.2f}:1  " + ", ".join(marks))
    return 1 if failed else 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
