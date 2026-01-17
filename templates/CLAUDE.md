# Global Claude Code Guidelines

This file contains patterns and guidelines that apply across all projects.

## Ralph Autonomous Coding

When running as part of a Ralph loop:

### One Task Per Iteration
- Work on exactly ONE user story per iteration
- Complete it fully before stopping
- Let the next iteration handle the next story

### Feedback Loops Are Mandatory
Before committing, always run:
1. **TypeScript**: `npm run typecheck` or `tsc --noEmit`
2. **Tests**: `npm test` or the project's test command
3. **Lint**: `npm run lint` or the project's lint command

Never commit if any check fails. Fix issues first.

### Progress Documentation
Always append to `progress.txt` (never replace):
- What was implemented
- Files changed
- Key decisions and why
- Learnings for future iterations

### AGENTS.md Updates
When you discover genuinely reusable knowledge:
- Add it to the appropriate AGENTS.md (project root or directory-level)
- Include: API patterns, testing approaches, configuration, gotchas
- Exclude: Story-specific details, temporary notes

### Completion Signal
When ALL user stories have `passes: true`, output exactly:
```
<promise>COMPLETE</promise>
```

## Code Quality Standards

### Prefer Existing Patterns
- Read existing code before writing new code
- Follow established conventions in the codebase
- Reuse existing components and utilities

### Keep Changes Minimal
- One logical change per commit
- Avoid refactoring unrelated code
- Don't add features beyond what's requested

### Feedback Loop Commands
Common feedback loop commands by project type:

**Node.js/TypeScript:**
```bash
npm run typecheck  # or: npx tsc --noEmit
npm test
npm run lint
```

**Python:**
```bash
mypy .
pytest
ruff check .
```

**Go:**
```bash
go build ./...
go test ./...
golangci-lint run
```

## Codebase Patterns

(Add project-agnostic patterns here as you discover them)

### TypeScript
- Prefer explicit return types on exported functions
- Use `unknown` over `any` when type is truly unknown
- Prefer `interface` for object shapes, `type` for unions/intersections

### Testing
- Test behavior, not implementation
- One assertion concept per test
- Use descriptive test names that explain the scenario

### Git
- Commit messages: `type: description` (feat, fix, refactor, test, docs)
- Keep commits atomic - one logical change per commit
- Never commit secrets, credentials, or API keys
