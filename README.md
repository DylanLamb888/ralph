# Ralph for Claude Code

Autonomous AI coding loops for [Claude Code](https://docs.anthropic.com/en/docs/claude-code). Define what needs to be done, let Claude figure out how—and keep going until it's finished.

Ralph runs the same prompt repeatedly. Each iteration, Claude picks a task from your PRD, implements it, commits, and continues. You come back later to working code.

## Installation

```bash
git clone https://github.com/DylanLamb888/ralph.git
cd ralph
./install.sh
```

This installs Ralph globally for Claude Code at `~/.claude/ralph/`.

### Prerequisites

- [Claude Code](https://docs.anthropic.com/en/docs/claude-code) installed and authenticated
- [Docker Desktop](https://docs.docker.com/desktop/) 4.50+ (for AFK mode)
- `jq` (optional, for branch management)

## Quick Start

### 1. Create a PRD

```bash
cd your-project
claude
# Type: /prd
```

The `/prd` command walks you through creating a structured Product Requirements Document.

### 2. Convert to JSON

```bash
# In Claude Code, type:
/ralph
```

Converts your markdown PRD to `prd.json` format.

### 3. Run Ralph

**HITL (human-in-the-loop)** — watch and intervene:
```bash
~/.claude/ralph/ralph-once.sh
```

**AFK (away-from-keyboard)** — unattended with Docker sandbox:
```bash
~/.claude/ralph/afk-ralph.sh 50
```

## How It Works

Each iteration:
1. Reads `prd.json` and `progress.txt`
2. Finds the highest-priority incomplete user story
3. Implements it
4. Runs feedback loops (typecheck, test, lint)
5. Commits on success
6. Sets `passes: true` in the PRD
7. Appends learnings to `progress.txt`
8. Repeats until all stories pass or max iterations reached

When complete, outputs `<promise>COMPLETE</promise>` and exits.

## Scripts

| Script | Mode | Description |
|--------|------|-------------|
| `ralph-once.sh` | HITL | Single iteration with native Claude Code |
| `afk-ralph.sh` | AFK | Loop with Docker sandbox, max iterations |

### ralph-once.sh

```bash
~/.claude/ralph/ralph-once.sh [prd-file]
```

- Uses `--permission-mode acceptEdits`
- Auto-creates/switches to branch from PRD's `branchName`
- Best for learning and prompt refinement

### afk-ralph.sh

```bash
~/.claude/ralph/afk-ralph.sh <iterations> [prd-file]
```

- Runs in isolated Docker container
- Archives previous runs when branch changes
- Terminal notification when done
- Requires Docker Desktop 4.50+

## Commands

After installation, these slash commands are available in Claude Code:

| Command | Description |
|---------|-------------|
| `/prd` | Interactive PRD generation |
| `/ralph` | Convert markdown PRD to JSON |

## PRD Format

### Markdown (input)

```markdown
# Feature Name

## Overview
Description of the feature.

## Branch
`ralph/feature-name`

## User Stories

### US-001: Story Title
**Priority:** 1
**Description:** As a user, I want...

**Acceptance Criteria:**
- [ ] Specific criterion
- [ ] Typecheck passes
- [ ] Tests pass
```

### JSON (output)

```json
{
  "project": "Feature Name",
  "branchName": "ralph/feature-name",
  "description": "Description of the feature.",
  "userStories": [
    {
      "id": "US-001",
      "title": "Story Title",
      "description": "As a user, I want...",
      "acceptanceCriteria": [
        "Specific criterion",
        "Typecheck passes",
        "Tests pass"
      ],
      "priority": 1,
      "passes": false,
      "notes": ""
    }
  ]
}
```

## Tips

1. **Start with HITL** — Refine your prompt before going AFK
2. **Keep stories small** — One context window max
3. **Prioritize risky work first** — Architectural decisions, integrations
4. **Define explicit stop conditions** — Vague PRDs lead to endless loops
5. **Use feedback loops** — Typecheck, test, lint before every commit
6. **Track progress** — `progress.txt` helps future iterations skip exploration

## File Structure

```
~/.claude/
├── CLAUDE.md                    # Global guidelines for Ralph
├── commands/
│   ├── prd.md                   # /prd command
│   └── ralph.md                 # /ralph command
└── ralph/
    ├── ralph-once.sh            # HITL script
    ├── afk-ralph.sh             # AFK script
    ├── prompt.md                # Agent instructions
    ├── prd.json.example         # Example JSON PRD
    └── prd.md.example           # Example markdown PRD
```

## Add to PATH (optional)

```bash
echo 'export PATH="$HOME/.claude/ralph:$PATH"' >> ~/.zshrc
source ~/.zshrc
```

Then run from anywhere:
```bash
ralph-once.sh
afk-ralph.sh 50
```

## References

- [Ralph Wiggum](https://ghuntley.com/ralph/) — Original technique by Geoffrey Huntley
- [11 Tips for AI Coding with Ralph](https://www.aihero.dev/tips-for-ai-coding-with-ralph-wiggum) — Matt Pocock
- [Claude Code Documentation](https://docs.anthropic.com/en/docs/claude-code)
- [Docker Sandboxes](https://docs.docker.com/ai/sandboxes/)

## License

MIT
