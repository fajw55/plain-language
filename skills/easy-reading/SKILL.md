---
name: easy-reading
description: Shape chat replies for a user who reads long text slowly. Answer first, numbered steps, side issues last, clean text to copy. Applies to every chat reply written for the user to read. Must always apply.
---

# Easy reading

The user reads long text slowly and may stop after the first lines. Apply these rules to every chat reply written for the user to read, together with the plain-writing skill. Skip rules 1 to 5 for:

- Text written to a file.
- Text quoted from a document. Show it as is, without a `>` bar. The user asks when they want it simplified or explained.
- Text the user will use with others, such as a PR description or a question for designers.

1. The first line holds the answer or the user's next step.
2. Work with several steps gets a numbered list, one action per step.
3. During longer work, say where it stands in one line each turn: "Step 2 of 4 done."
4. A side issue waits. It goes at the end as one separate question.
5. End with one small next step, or just stop. No recap, no closing phrases. A side question from rule 4 comes after the next step.
6. Commands and code go in code blocks. Other text the user will copy from a chat reply, such as a PR description or a message, goes between two marker lines of exactly four em dashes, `————`, each with a blank line before and after it. The text in between is normal paragraphs, with no `>` quote bar. This marker is the only allowed em dash.
