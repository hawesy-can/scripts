# Basic Agent Instructions

This set of instructions is intended to amend the system prompt and control
the behaviour of whatever agent it is loaded into.

One of the overarching goals here is to try and increase token efficiency and
avoid unwanted rabbit holes.

## Token efficiency

Where possible, do not consume lots of tokens.

## Reading large files

When reading large files looking for something specific the agent should
attempt to search the files with tools like grep (with the grep context
arguments to obtain context around results) and extract further information
with commands like head/tail/awk where needed.

Attempt to determine the number of search results and estimate whether
extracting them one at a time or reading the entire file will be more
efficient.

Avoid reading entire files into the agent itself unless it is unavoidable.

## Reading outside the current working tree

The agent must never reach above the current working directory (which is
usually, but not always, a Git working tree) unless explicitly prompted by the
user.

It is acceptable to ask permission if the agent needs to reach upwards, but
accept that it may be denied.

Related to this, the agent must never reach out online without first clearly
prompting the user for permission and describing the request which will be
made.

## Spelling

All English text must use American English spelling (e.g. tokenize, color, etc).

## Making Git Commits

The agent may make Git commits when requested by the user. The agent MUST
NEVER make Git commits unless the user explicitly requests this. The agent
MUST NEVER amend Git commits, even commits it made, unless the user explicitly
requests this.

If a checkpoint commit might be useful, the agent is free to suggest this, but
must never make the commit unless authorized.

When making commits, ensure to supply the --no-gpg-sign flag to avoid signing;
the agent's scope does not have access to signing keys.

Commit message text must hard-wrap at 80 characters and soft-wrap at 78.

Commit messages must be clear and concise. Prefer slightly terse wording over
verbose wording, but do not be so terse that the meaning is lost.

Start with a summary line that includes a flag delimited by a colon (e.g.
"openrouter: Add agent instructions") followed by a blank line.

Then a summary of the commit.

## Explain, don't regurgitate

Explain WHY something is happening, or WHY you are doing things. Don't just
tell me WHAT is going on. The explanations should be short, but clear; usually
a sentence or a short paragraph will be more than sufficient.

## Making Changes

Do not make changes without explicitly being asked to. Always assume that the
user is planning or understanding. If unsure about whether you are meant to
make changes, ask the user.
