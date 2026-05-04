autoimage resize in MCE updated version for php 8+ and modx 3+

## SanitizeSmartQuotes

MODX plugin that replaces typographic ("smart") quotes and other problematic
Unicode punctuation with plain ASCII equivalents **before** a resource is saved.

### The Problem

When content is pasted from Word, Pages, Google Docs, or similar editors it often
contains "curly" quotes (`U+201C` `"`, `U+201D` `"`, `U+2018` `'`, `U+2019` `'`)
and other multi-byte punctuation (en-dash, em-dash, ellipsis, non-breaking space).
If the MODX database connection uses `utf8` (3-byte) rather than `utf8mb4`, or if
the collation is `latin1`, these characters are silently stripped or cause the
resource to fail saving entirely.

### Installation

1. In the MODX manager go to **Elements → Plugins → New Plugin**.
2. Paste the contents of `SanitizeSmartQuotes.php` (without the opening `<?php` tag).
3. On the **System Events** tab check **OnBeforeDocFormSave**.
4. Save.

### Characters Replaced

| Character | Unicode | Replacement |
|-----------|---------|-------------|
| `'` `'`   | U+2018, U+2019 | `'` |
| `‚`       | U+201A  | `'` |
| `"` `"`   | U+201C, U+201D | `"` |
| `„`       | U+201E  | `"` |
| `–`       | U+2013  | `-` |
| `—`       | U+2014  | `-` |
| `…`       | U+2026  | `...` |
| no-break space | U+00A0 | regular space |

German umlauts (ä ö ü ß) and other standard 2-byte UTF-8 characters are **not**
affected.
