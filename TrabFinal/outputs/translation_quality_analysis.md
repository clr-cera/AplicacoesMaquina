# Translation Quality Analysis

Scope: the 44 non-English videos translated to English with Whisper small (`task="translate"`), comprising **15,348 translated segments** and **45 ground-truth sponsor intervals**.

All translations are in English, but quality is uneven. The analysis below combines objective flags with a manual review; “weird” is inherently subjective.

## Hard failures

- **3 segments in 3 videos** still contain untranslated Cyrillic text (0.02% of translated segments).
- **0 sponsor intervals** have completely empty translated text.

## Automated flags

These flags are useful signals but are not a direct count of translation errors.

| Flag | Segments | Videos |
|---|---:|---:|
| ≤ 3 words | 2,376 | 40 |
| Exact repeated text | 343 | 27 |
| “Subscribe / thank you” phrases | 28 | 16 |
| Non-ASCII characters | 37 | 18 |
| Low word diversity | 1 | 1 |
| Leftover Cyrillic | 3 | 3 |

Most short segments and subscribe/outro phrases are probably legitimate speech rather than translation failures. Non-ASCII characters are often names or accents.

## Manual estimates

- In a random sample of **25 segments**, about **9 (~36%)** were noticeably awkward or garbled, while **16 (~64%)** were understandable English.
- Reviewing the **45 sponsor intervals**, about **8 were clearly garbled** and another **~5 were partially awkward**. This corresponds to roughly **8–13 of 44 videos (18–30%)** having at least one noticeably bad sponsor translation.

Examples of clearly weird sponsor text:

- `GM5TT0sOGrY`: “This rice is for something serious! … two little balls … take it in the pot?”
- `UUSq_hA8-o4`: “the elf above the Bilanor … the abotis of the sacred order … hit-and-run imba”
- `a6usAS60sVM`: “accumulate on your house of chicken and to the forest nearby”
- `qAM3YigeEs8`: “cores 8 flows the sitelink … 5500 2 and 24 flow test”
- `1-weYnmnviQ`: leftover Cyrillic such as “без anyแпппятстей”

## Conclusion

The translations are mostly English and usable, but noisy: roughly **one-third of segments are awkward**, while **~70–80% of sponsor intervals remain understandable**. Product names, slang, and technical terms are the main casualties.

If cleaner T features are needed, a multilingual sentence encoder applied directly to the original transcripts would likely be more faithful. The current Whisper-translation approach is workable, but translation noise should be documented as a limitation.
