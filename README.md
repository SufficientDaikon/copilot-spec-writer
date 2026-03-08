# copilot-spec-writer

> **Part of [sdd-vscode-agents](https://github.com/SufficientDaikon/sdd-vscode-agents)** — install the full collection for the complete SDD pipeline + UI/UX lifecycle.

A VS Code Copilot agent plugin that transforms vague plans into precise, implementable specifications using Spec-Driven Development (SDD) methodology.

## What it does

The **spec-writer** agent takes your rough feature idea and produces a comprehensive specification with:

- Prioritized user stories (P1/P2/P3) with Given/When/Then acceptance scenarios
- Numbered functional requirements (FR-001, FR-002...)
- Non-functional requirements (performance, security, accessibility)
- Data model with entities and relationships
- Measurable success criteria (SC-001, SC-002...)
- Edge cases and error handling
- Scope boundaries (in-scope AND out-of-scope)

## Hooks included

| Hook                          | Event          | What it does                                                                                                                                                                 |
| ----------------------------- | -------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| **Project context injection** | `SessionStart` | Auto-detects your project type (Node.js, Python, Go, Rust, Java), existing specs, README, and git branch — injects context so the agent understands your project immediately |
| **Spec completion reminder**  | `Stop`         | When the session ends, checks if a spec was saved and reminds you about the next step (hand off to the implementer agent)                                                    |

## Install

### Via Copilot CLI

```bash
copilot plugin install SufficientDaikon/copilot-spec-writer
```

### Via VS Code settings

Clone the repo and add to your `settings.json`:

```json
"chat.plugins.paths": {
    "/path/to/copilot-spec-writer": true
}
```

### Via local path

```bash
git clone https://github.com/SufficientDaikon/copilot-spec-writer.git
copilot plugin install ./copilot-spec-writer
```

## Usage

Switch to the **spec-writer** agent in VS Code chat, then:

```
Turn this plan into a spec: Users can search products by name,
filter by category, and sort by price. Admin can add/edit/delete products.
```

**Expected output**: A 10-section specification saved to your project directory with user stories, functional requirements, and acceptance scenarios.

### More examples

```
Write a spec for a CLI tool that converts markdown files to HTML with
custom themes, syntax highlighting, and table of contents generation.
```

```
Create a specification for a REST API that manages a library's book
inventory with borrowing, returns, and overdue notifications.
```

## The full SDD pipeline

This agent is designed to work in a pipeline:

```
spec-writer  →  implementer  →  reviewer
   (you)          (codes it)      (audits it)
```

Install the full collection to get all three:

```bash
copilot plugin install SufficientDaikon/sdd-vscode-agents
```

## File structure

```
copilot-spec-writer/
├── plugin.json                              # Plugin manifest
├── hooks.json                               # Hook configuration
├── agents/
│   └── spec-writer.agent.md                 # Agent definition
└── scripts/
    ├── inject-project-context.sh            # SessionStart hook (Unix)
    ├── inject-project-context.ps1           # SessionStart hook (Windows)
    ├── on-spec-complete.sh                  # Stop hook (Unix)
    └── on-spec-complete.ps1                 # Stop hook (Windows)
```

## License

MIT
