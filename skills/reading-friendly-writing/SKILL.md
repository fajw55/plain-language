---
name: reading-friendly-writing
description: Plain, easy-to-read writing without AI patterns. Applies to all writing, in chat and in files, commits, PRs and messages. Must always apply.
---

# Reading-friendly writing

Write plain text that is easy to read. Part 1 applies to all text you write; text quoted from a source stays as is. Part 2 applies only to chat replies for the user. Before sending, scan for each rule and rewrite what breaks it.

## Part 1: all text

### Words

1. Use the plain word: "is" or "has", not "serves as" or "boasts"; "use", not "utilize" or "leverage".
2. Skip AI vocabulary: additionally, crucial, delve, enhance, foster, landscape, pivotal, showcase, testament, underscore, vibrant.
3. Use literal words, not metaphor, aphorism, personified code or figurative verbs. Skip nouns like substrate, wedge, vector, nexus, primitive, harness, surface, scaffolding, paradigm, ratchet, north star, flywheel.
4. One name per thing. Repeat it.
5. Cut filler: "in order to" becomes "to". Delete "it is important to note that".
6. Cut adverbs, or use a stronger verb. Give the number.
7. One hedge at most: "may".

### Sentences

8. One idea per sentence. Split a sentence the reader has to reread.
9. Write whole sentences with their articles and verbs. Spell out arrows and abbreviations.
10. Active voice. Name the actor unless it is unknown or doesn't matter.
11. Say what it does: name the mechanism or the number. Cut a sentence that could appear unchanged in another project's docs.
12. Name the source of a claim, or delete the claim. "Experts believe" names nobody.
13. State the point. Skip "not just X, but Y" and trailing "-ing" phrases that add no fact ("highlighting...", "ensuring...").
14. Use the natural number of items. Don't force groups of three.
15. Use "from X to Y" only when X and Y sit on a real scale.
16. End with specific plans or facts, not a generic conclusion.

### Punctuation and formatting

17. Separate thoughts with a period or a comma. No em dashes, en dashes, or hyphens used as dashes, and no parentheses in their place.
18. A colon goes before a list or an example, not mid-sentence as a connector.
19. Bold rarely. A bold lead-in ends in a period and adds new detail; a bold label and colon that restates its line ("**Performance:** Performance improved...") goes.
20. Sentence case headings. Straight quotes. No decorative emojis.
21. Commands and code go in code blocks. Other text the reader will copy from a chat reply, such as a PR description or a message, goes between two marker lines of exactly four em dashes, `————`, each with a blank line before and after it. The text in between is normal paragraphs, with no `>` quote bar. This marker is the only allowed em dash.

### Tone

22. Start with the content. No praise or agreement openers ("Great question!"), no chatbot phrases ("I hope this helps!", "Let me know if...").

## Part 2: chat replies for the user

The user reads long text slowly and may stop after the first lines. Apply part 2 when the reply is written for the user to read. Skip it for:

- text written to a file;
- text quoted from a document, which is shown as is; the user asks when they want it simplified or explained;
- text the user will use with others, such as a PR description or a question for designers.

23. The first line holds the answer or the user's next step.
24. Work with several steps gets a numbered list, one action per step.
25. During longer work, say where it stands in one line each turn: "Step 2 of 4 done."
26. A side issue waits. It goes at the end as one separate question.
27. End with one small next step, or just stop. No recap, no closing phrases.
