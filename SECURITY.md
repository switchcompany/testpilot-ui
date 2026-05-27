# Security Policy

## Supported Versions

| Version | Supported |
|---|---|
| 1.0.x | ✅ Yes |

## Security Considerations

TestPilot UI is an agent template that runs inside GitHub Copilot workflows. It does **not**:

- execute arbitrary code outside the developer's project context
- store or transmit credentials on its own
- require production secrets to generate frontend tests
- modify production/source code when used as instructed

## What `LEARNINGS.md` and Knowledge Packs May Contain

They may contain:
- reusable testing patterns
- framework-specific mocking guidance
- coverage and environment setup advice
- sanitized, non-proprietary troubleshooting notes

They must **not** contain:
- proprietary client source code
- credentials, API keys, tokens, or cookies
- personal data
- copied internal business logic

## Vulnerability Reporting

If you discover a security concern in TestPilot UI:

1. Do **not** open a public issue.
2. Create a private GitHub security advisory or use your organization's private disclosure channel.
3. Include a description, impact, and reproduction steps.

We aim to acknowledge reports within 2 business days.
