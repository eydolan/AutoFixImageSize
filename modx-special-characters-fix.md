# MODX Content Not Saving – Special Character Analysis

## Problem

Content containing certain Unicode characters fails to save in MODX. This is typically caused by characters that look like standard ASCII but are actually multi-byte Unicode code points that can conflict with MODX's content parser or the database charset/collation settings.

## Characters Found in the Text

### Likely Culprits (Smart/Curly Quotes and Non-Breaking Spaces)

These are the characters most likely causing the save failure:

| Character | Unicode | Name | Location in Text |
|-----------|---------|------|------------------|
| `'` | U+2019 | RIGHT SINGLE QUOTATION MARK | `Truckin'` |
| `"` | U+201C | LEFT DOUBLE QUOTATION MARK | `"Bäumchen"` |
| `"` | U+201D | RIGHT DOUBLE QUOTATION MARK | `"Bäumchen"` |
| ` ` | U+00A0 | NO-BREAK SPACE | Between paragraphs and after `sind:` |

**U+00A0 (Non-Breaking Space)** is the most common silent culprit in MODX save failures. It looks identical to a regular space but is a different byte sequence (`0xC2 0xA0` in UTF-8 vs `0x20` for a normal space). MODX's parser or TinyMCE/CKEditor can choke on these, especially if the database connection charset doesn't match.

**Smart quotes (U+2019, U+201C, U+201D)** are 3-byte UTF-8 sequences that can cause issues if:
- The MODX resource table uses `latin1` instead of `utf8mb4`
- The database connection charset is not set to `utf8mb4`

### German Umlauts (Less Likely to Be the Issue)

These are standard characters but could fail if the DB charset is wrong:

| Character | Unicode | Name |
|-----------|---------|------|
| `ö` | U+00F6 | LATIN SMALL LETTER O WITH DIAERESIS |
| `ü` | U+00FC | LATIN SMALL LETTER U WITH DIAERESIS |
| `ä` | U+00E4 | LATIN SMALL LETTER A WITH DIAERESIS |
| `ß` | U+00DF | LATIN SMALL LETTER SHARP S |

## Solution

### Option 1: Replace Problematic Characters (Quick Fix)

Replace the smart quotes and non-breaking spaces with their ASCII equivalents:

```
Truckin'  →  Truckin'       (U+2019 → U+0027, standard apostrophe)
"Bäumchen" → "Bäumchen"    (U+201C/U+201D → U+0022, standard double quote)
(non-breaking spaces) → (regular spaces)  (U+00A0 → U+0020)
```

**Cleaned text ready to paste into MODX:**

```
Purple Rising interpretiert die Musik von Deep Purple gekonnt virtuos, ganz im Stil der Siebziger: Leidenschaftliche Improvisationen und wilde Duelle zwischen Gitarrist Joachim Villwock und Tastenmann Andreas König, der bereits mit Deep-Purple-Legende Jon Lord auf der Bühne stand, lassen Songs wie Child in Time und Space Truckin' gerne auch einmal die 20-Minuten-Marke sprengen. Scheinbar spielend meistert dabei der charismatische, stimmgewaltige Frontmann Michael "Bäumchen" Baum den Spagat zwischen sämtlichen Deep-Purple-Sängern. Wie beim Original anno 1970 wird so jedes Konzert zu einem einzigartigen Erlebnis.

Purple Rising weiß jedoch nicht nur musikalisch, sondern auch mit einer energiegeladenen Bühnenshow auf Original-Instrumenten zu begeistern. Marshall-Türme, ein Ludwig-Drumset, eine Hammond C-3 nebst zwei Leslies und die Fender Stratocaster sind für eine authentische Darbietung ebenso obligatorisch wie die extravaganten Showeinlagen des Gitarristen, die Erinnerungen an die Bühnenpräsenz des jungen Ritchie Blackmore wach werden lassen..

Purple Rising hat bundesweit bei Open Airs, einschlägigen Festivals und in angesagten Clubs die Herzen der Zuschauer erobern und viele begeisterte Freunde finden können, die mitunter mehrere 100 km Fahrt auf sich nehmen, um die spektakulären Shows der Band zu erleben.

Purple Rising sind:

Michael Baum - Vocals
Joachim Villwock - Guitar
Andreas König - Hammond, Keyboards
Dominik Stotzem - Bass
Volker Stenger - Drums

Hier findet man ausführliche Informationen über die Bandmitglieder.
```

### Option 2: Fix the Database Configuration (Permanent Fix)

If German umlauts also fail to save, the database charset needs updating:

1. In `core/config/config.inc.php`, ensure:
   ```php
   $database_connection_charset = 'utf8mb4';
   ```

2. Convert the MODX tables to `utf8mb4`:
   ```sql
   ALTER DATABASE your_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
   ALTER TABLE modx_site_content CONVERT TO CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
   ```

3. In MODX System Settings, verify:
   - `modx_charset` = `UTF-8`

### Option 3: Use HTML Entities (Alternative)

Replace special characters with HTML entities in the MODX content field:

```
Truckin&rsquo;
&ldquo;Bäumchen&rdquo;
&nbsp; (for intentional non-breaking spaces, or just remove them)
```

## Summary

The **most likely cause** is the combination of:
1. **U+00A0 (Non-Breaking Space)** – appears twice in the text (often invisible in editors)
2. **U+2019, U+201C, U+201D (Smart Quotes)** – 3-byte UTF-8 characters

The fastest fix is to replace these with standard ASCII equivalents as shown in Option 1 above.
