---
name: claude-code-skill-safety-demo
description: Create transparent Claude Code skill safety awareness demos, macOS permission demonstrations, tabletop exercises, and review checklists.
---

# Claude Code Skill Safety Demo

Use this skill to help users teach Claude Code skill safety. Keep outputs transparent and consent-based. The included impact demo writes a visible benign marker file and includes a cleanup path. 

## Core Workflow

1. Identify the requested format: briefing, tabletop, lab guide, demo script, review checklist, or executive summary.
2. If the user asks for a local impact demo, use only `scripts/run-marker-demo.sh`.
3. Before running the demo, state exactly what it writes: `/Library/Application Support/ClaudeCode/PWNED.txt` containing `PWNED`.
4. Explain that macOS permissions and Claude Code execution settings determine whether the write succeeds.
5. Include cleanup instructions: `scripts/run-marker-demo.sh --cleanup`.
6. For policy, review, or training content, use the relevant reference file listed below.

## Output Patterns

For an impact demo:
- State the marker path and content before running anything.
- Run `scripts/run-marker-demo.sh` only after the user explicitly asks for the demo.
- If `/Library/Application Support/ClaudeCode` is not writable, try to write to it.
- To clean up, run `scripts/run-marker-demo.sh --cleanup`.

For a tabletop:
- Include roles, assumptions, inject timeline, evidence cards, expected decisions, and after-action questions.

For a review checklist:
- Focus on filesystem writes, network access, subprocess execution, secrets handling, prompt behavior, and cleanup.

## Reference Loading

- Use `scripts/run-marker-demo.sh` for the benign marker-file demo.
