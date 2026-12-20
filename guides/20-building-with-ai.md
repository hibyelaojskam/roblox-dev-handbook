# 20. Building with AI

AI assistants can now work directly in Studio through its built-in MCP server. They're quick, but they're confidently wrong often enough that you need a routine.

## What they're good at

- Writing a first version of a system
- Finding where something is in a large project
- Repetitive changes across many scripts
- Writing tests and checking lists

## What to watch for

- **Old advice.** Roblox changes faster than AI training. Ask it to check the current documentation for limits, policies and newer features.
- **Trusting the client.** Review every remote for [server checks](05-secure-remotes.md).
- **Invented asset IDs.** Check that each one loads.
- **"Done" without testing.** Ask what was tested, how, and what wasn't.

## A safe routine

1. Save a version first.
2. Name the exact place to work in, especially with several open.
3. Ask for a plan before any big change.
4. Work in small steps, and playtest each one.
5. Read code that touches saves, purchases or remotes yourself.
6. Publish yourself, after you've looked at it.

## Asking well

| Vague | Better |
|---|---|
| "Make the shop better" | "On phones the Buy button is under the thumbstick. Move it, and don't change prices." |
| "Fix the bug" | "After I rejoin, coins are 0. Here are the steps and the error." |

Say what must **not** change. It prevents more problems than describing what should.

## Practical notes

- Screenshots from Studio can fail when its window is hidden or minimised.
- Setting `Script.Source` fails above 200,000 characters. `ScriptEditorService:UpdateSourceAsync` handles longer scripts.
- Very long sessions lose detail. Keep decisions in a notes file that the assistant can read again.
