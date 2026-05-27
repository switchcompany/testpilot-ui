---
mode: agent
description: "Capture new frontend testing patterns, framework quirks, and coverage strategies after each run"
tools: ["bash", "glob", "grep", "view", "edit"]
---

# Self-Learn — Frontend Knowledge Capture

Run this at the end of every real workflow.

## Step 1 — Review the Run
Identify what was newly learned about:

- framework-specific testing quirks
- route and rendering boundary handling
- JSDOM/browser API gaps
- provider/store wrapper strategies
- auth or form flow testing patterns
- coverage configuration issues
- high-yield frontend test priorities

## Step 2 — Check Existing Knowledge
Read local `LEARNINGS.md` and the relevant `knowledge-packs/*.md` file.

Do not duplicate existing guidance. Only append genuinely new, reusable learnings.

## Step 3 — Write Learnings
Append new findings to local `LEARNINGS.md` using this structure:

```markdown
### Project: {project-name} | Stack: {framework} | Date: {YYYY-MM-DD}

**New Patterns:**
1. **Pattern name** — problem + fix

**Coverage Insights:**
- Starting: X%
- Final: Y%
- Biggest wins: ...
- Blockers: ...

**Framework Notes:**
- ...
```

## Step 4 — Sync to Central Hub
Read `.github/agent-config.yml`.

If `central_agent_path` exists:
1. read central `LEARNINGS.md`
2. append only new findings
3. keep knowledge generic and sanitized

## Step 5 — Improve the Agent When Needed
If a major new pattern emerged:
- update `.github/copilot-instructions.md`
- update the relevant prompt
- update the relevant knowledge pack

## Step 6 — Summary

```markdown
## Self-Learning Report
- New reusable patterns: N
- Local learnings updated: Yes/No
- Central learnings synced: Yes/No
- Agent files improved: Yes/No
```
