# Contributing to TestPilot UI

Thank you for contributing to TestPilot UI.

This repository powers a commercial-grade frontend testing agent for TheSwitchCompany, so every contribution should improve reliability, clarity, or framework coverage.

## Contribution Areas

### 1. Prompt Improvements
Improve the agent's decision-making by updating:
- `.github/copilot-instructions.md`
- `.github/prompts/*.prompt.md`
- `.github/ISSUE_TEMPLATE/analyze-and-test.yml`

Good prompt changes usually:
- remove ambiguity
- encode a proven frontend testing pattern
- improve rollback safety or coverage targeting
- reduce flaky test generation

### 2. Knowledge Pack Improvements
Add or refine reusable framework guidance in `knowledge-packs/`.

Please include:
- the framework or tool version context when relevant
- the problem observed
- the reliable fix or testing approach
- why the pattern matters for future runs

### 3. Learnings from Real Projects
The most valuable contributions come from real project runs.

When contributing new learnings:
- keep them sanitized and generic
- do not include proprietary client code
- describe the pattern, not the confidential implementation

### 4. Scripts and Setup Improvements
`setup.sh` and `update.sh` should stay simple, portable, and predictable.

## Quality Bar

Contributions should be:
- production-quality
- framework-aware
- behavior-focused
- safe for enterprise use
- consistent with the rule of never modifying production code

## Suggested Workflow

1. Fork the repository.
2. Make a focused change.
3. Validate shell scripts with `bash -n`.
4. Review changed markdown and YAML for structure and clarity.
5. Submit a pull request describing:
   - what changed
   - why it matters
   - what real scenario or framework pattern it improves

## Pull Request Guidelines

- Keep each PR focused on one improvement area.
- Update related prompt files and knowledge packs together when necessary.
- Prefer concrete examples over vague guidance.
- Preserve TheSwitchCompany branding and commercial tone.

## Security and Privacy

- Never add secrets, tokens, or environment values.
- Never include copied customer code.
- Keep all learnings sanitized and reusable.

We appreciate thoughtful contributions that make TestPilot UI smarter for every frontend team.
