---
name: "aircraft-manual"
description: "Explain any topic in ~80% ASD-STE100 Simplified Technical English (aircraft-manual style). Use when the user says 'manual mode', 'aircraft manual', 'STE', or /aircraft-manual."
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
