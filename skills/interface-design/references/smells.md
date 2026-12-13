# LLM interface smells

Patterns that make generated interfaces look generic. Adapted from
[LLM UI Smells](https://gist.github.com/birep/bb865b2799d3f86d55fde62d7911afbb),
which its author placed in the public domain, with research added where
it exists.

The test for every element: does it help the user understand where they
are, what is happening, or what to do next? If not, remove it. Removing
one smell must not introduce its usual replacement; see smell 8.

| Smell | Look for | Fix | Evidence |
| --- | --- | --- | --- |
| 1. Eyebrow labels | Small uppercase, letter-spaced or monospace labels above headings and cards: `01 — OVERVIEW`, `// STATUS` | Delete them. The heading is enough. Use monospace only for real code or identifiers. | Uppercase text is harder to read (GOV.UK tags) |
| 2. Leaked context | Copy about the build or the prompt: "processed locally in your browser", "built with Hugo", database field names as labels, server state instead of the user's | Read every string as the user. Delete what doesn't serve their task. | — |
| 3. Fake telemetry | Pulsing dots, "Live", "Synced", "Verified", "Active" on things that are always so | Badges only for exceptional or changing states. Animate only work in progress. | Dark tags mistaken for buttons; marking only the exceptional state helps scanning (GOV.UK tags, task list) |
| 4. Purple monoculture | `#6366f1`, `#8b5cf6`, diagonal gradients, blurred colour blobs | A neutral base and one deliberate accent. Flat colour over gradients. | — |
| 5. Card inception | Every group in a bordered, rounded, shadowed box; cards inside cards; grids of identical cards | Space, rules and type for structure. A large main area, compact secondary details. | Notification banners are missed when overused (GOV.UK) |
| 6. Emoji and icon decoration | Emoji in headings, buttons, navigation; an icon on every item | No emoji in interface text. Icons only with a job and a label. | Icons are read differently by different people; GOV.UK removed its external link icon |
| 7. Marketing copy | Elevate, supercharge, unleash, seamless, empower; "not just X, it's Y"; hints that repeat the button; disabled buttons labelled with instructions | Literal, plain words about the task. | Disabled buttons confuse users (GOV.UK buttons) |
| 8. The tasteful-AI trap | The over-correction: cream backgrounds, editorial serif with a monospace pairing, terracotta or sage, `//` on headings | Choose by the domain and the project, not by what avoids the last trend. | — |

## Finding them in code

A quick scan before reading pages. Matches are leads, not verdicts.

```bash
grep -rnE 'uppercase|tracking-\[|letter-spacing: *0?\.[1-9]' --include='*.css' --include='*.html' --include='*.erb' --include='*.tsx' --include='*.jsx' --include='*.vue' --include='*.svelte' .
grep -rnE 'text-\[1[0-3]px\]|font-size: *1[0-3]px|text-xs' --include='*.css' --include='*.html' --include='*.erb' --include='*.tsx' --include='*.jsx' .
grep -rniE '#6366f1|#8b5cf6|indigo-|violet-|purple-|gradient|animate-pulse|animate-ping|shadow-(md|lg|xl)|rounded-(xl|2xl|3xl)' .
grep -rnE 'outline: *(none|0)|focus:outline-none' --include='*.css' --include='*.html' --include='*.erb' --include='*.tsx' --include='*.jsx' .
```

Exclude `node_modules`, vendored and generated directories. Count by
pattern so the report gives totals rather than every line.
