# Chinese text

For interfaces that show Chinese, especially to learners.

- Mark Chinese with `lang="zh-Hans"` or `lang="zh-Hant"`. Browsers use
  it to choose the right glyph shapes, and screen readers to choose a
  voice. A page whose root is `lang="en"` still needs the attribute on
  each Chinese element.
- Set Han characters at about 1.25 times the surrounding Latin size. Use
  a line height of about 1.7 for text that mixes the two.
- Use a sans-serif (hei) face for interface text, from a stack such as
  `"PingFang SC", "Noto Sans SC", "Microsoft YaHei", sans-serif`.
- For characters being taught, use a regular-script (kai) face such as
  `LXGW WenKai`, `Kaiti SC` or `KaiTi`. Its strokes match handwriting, so the
  structure learners copy is visible. Calligraphic display faces (for
  example Ma Shan Zheng) change the standard forms; keep them for
  decoration, if at all.
- A web font for Chinese is large. Subset it to the characters used, or
  rely on system fonts with a well-ordered stack.
- Show pinyin with tone marks, not tone numbers, unless the user prefers
  numbers. Use `<ruby>` with `<rt>` to place it above characters.
- Tone colours are a common learner convention. If used, they must
  accompany the tone marks, never replace them, and each must pass
  contrast in both modes.
- Don't letter-space Chinese, and don't apply `text-transform`.
