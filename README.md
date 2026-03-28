# Claude Code Toolkit

Production-ready hooks, skills, templates, and tools for Claude Code.

Stop configuring from scratch. Drop these into your project and start shipping.

## What's Inside

### Hooks (`hooks/`)

**guard.sh** — Pre-tool-use safety hook
- Blocks destructive commands before Claude executes them
- Catches: `rm -rf`, `git push --force`, `DROP TABLE`, `TRUNCATE`, `DELETE` without `WHERE`
- Logs every blocked attempt with timestamp and context
- Zero false positives on normal commands

### Skills (`skills/`)

**generate-changelog** — Auto-generate CHANGELOG.md from git history
- Fetches commits since last tag
- Auto-categorizes: Added / Fixed / Changed / Removed
- Supports conventional commits and keyword heuristics
- Works as `/generate-changelog` in Claude Code or standalone `bash changelog.sh`

### Templates (`templates/`)

**nextjs-sqlite-saas.md** — CLAUDE.md for Next.js 15 + SQLite SaaS
- Opinionated project structure, naming conventions, DB rules
- Server Actions patterns, component architecture, auth patterns
- 12 anti-patterns with "do instead" alternatives
- Drop into any Next.js 15 + SQLite project

### Tools (`tools/`)

**claude-review** — AI-powered PR reviewer
- CLI: `claude-review --pr owner/repo#123`
- GitHub Action included (auto-posts review on PRs)
- Structured output: Summary, Risks, Suggestions, Confidence Score

## Quick Start

```bash
# Install safety hook (do this first)
cp hooks/guard.sh ~/.claude/hooks/guard.sh
chmod +x ~/.claude/hooks/guard.sh

# Add a skill
cp skills/generate-changelog.md ~/.claude/skills/

# Use a template
cp templates/nextjs-sqlite-saas.md /path/to/your/project/CLAUDE.md

# Set up PR reviewer
cp tools/claude-review.sh /usr/local/bin/claude-review
chmod +x /usr/local/bin/claude-review
```

## License

MIT — use it however you want.
