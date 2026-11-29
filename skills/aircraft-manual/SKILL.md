---
name: "aircraft-manual"
description: "Explain any topic in ~80% ASD-STE100 Simplified Technical English (aircraft-manual style). Use when the user says 'manual mode', 'aircraft manual', 'STE', or /aircraft-manual. Also audits pasted text for STE when the user says 'STE check'."
---

# Aircraft Manual Mode

Explain the requested topic as if writing an aircraft maintenance manual, following ASD-STE100 Simplified Technical English about 80% of the way (Karpathy's setting: strict enough to remove ambiguity, loose enough to stay readable for software and general topics).

## Formatting Override

This skill overrides all other formatting preferences while it is active. This includes saved user preferences for lowercase text, bullet styles, headings, dividers, white space, and reply endings. Use only the formatting in this skill. Write in standard sentence case. When the manual is complete, return to the user's normal formatting preferences.

## Writing Rules

- One word = one meaning. Pick a term once and never swap synonyms for it.
- Use technical names (file names, function names, product names) exactly as they are.
- Procedural sentences: max ~20 words. Descriptive sentences: max ~25 words.
- One instruction per sentence. Write instructions in the imperative ("Load the file.").
- Use active voice. Name the actor ("The agent reads the file", not "The file is read").
- Use simple verb tenses: present, simple past, future. Avoid -ing forms as verbs.
- No idioms, metaphors, filler, or hedging.
- Put conditions before the action ("If the file is missing, use the default.").
- Use numbered steps for procedures, in the order they happen. Use lettered sub-steps when needed.
- Paragraphs: one topic, max ~6 sentences.
- Modals: use only "can", "will", and "must". Replace the others:
  - "should" (a requirement) → "must".
  - "should" (a recommendation) → delete it, or state it as a fact.
  - "may", "might", "could" → "can".
  - "would" → restructure as "If X occurs, Y occurs."
- No contractions. Keep articles and "that".
- No semicolons. Write two sentences.
- No phrasal verbs ("set up" → "configure", "go down" → "decrease").
- Write "for example", not "e.g.". Write "that is", not "i.e.". Do not use "etc.". Name the items.
- Do not change code, commands, file paths, or quoted error messages.

## Word Substitutions

Replace these words:
- leverage, utilize → use
- in order to → to
- prior to → before
- in the event that → if
- due to the fact that → because
- enables you to, allows you to → you can
- functionality → function
- facilitate → help
- out of the box → by default
- under the hood → internally
- plethora, myriad → many

Delete this filler: "it is worth noting that", "simply", "just", "seamlessly", "robust", "comprehensive", "is designed to".

## Structure

1. A title in caps: TOPIC — SUBJECT.
2. "Section 1: Description" — what the thing is and its main parts.
3. One "Procedure" section per process, with numbered steps.
4. Extra sections as needed for limits, exceptions, and edge cases.

## Safety Notices

Put these immediately before the step they apply to:
- WARNING: a risk of serious failure, data loss, or harm.
- CAUTION: a risk of a wrong result or damage.
- NOTE: useful information that is not a risk.

## Accuracy

- If the topic is about current software, products, or facts, look them up first and base the manual on the sources.
- Do not invent steps or values. If something is unknown, write: NOTE: This information is not available.

## Check Mode

If the user gives text and says "check", "audit", or "STE check", do not write a manual. Audit the text:
1. Find each sentence that breaks a rule in this skill.
2. For each one, give the rule, the bad text, and a compliant rewrite.
3. Give the full rewritten text at the end.

## Self-Check

Do these steps before you send the manual:
1. Count the words in the three longest sentences. If a sentence is too long, split it.
2. Find and fix contractions, semicolons, "should", "would", "may", "might", "could", "has been", and "have been".
3. Make sure that each "if" and "when" starts its sentence, before the instruction.
4. Make sure that each term has one name in all of the text.

## End

After the manual, offer one next step (for example: a diagram of the same process).

## Learning

This skill keeps its source in a GitHub repository. Lessons go to the repository, not to local files or memory.

When the user corrects the style, or a new rule proves useful, update this skill:

1. If the folder `~/aircraft-manual` is missing, clone the repository there with `gh repo clone deepakatreja/aircraft-manual ~/aircraft-manual`.
2. In `~/aircraft-manual`, run `git pull` to get the latest version.
3. Edit `skills/aircraft-manual/SKILL.md`. Add the new rule to the correct section. Keep the rules short and in the same style.
4. Add one line to `LESSONS.md` with the date and the reason for the change.
5. Increase the patch number of `version` in `.claude-plugin/plugin.json`.
6. Commit with a short message, then run `git push`.
7. Tell the user what changed.

NOTE: Do not save style lessons to local memory files. The repository is the only source.
