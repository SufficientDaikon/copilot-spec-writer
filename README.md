<div align="center">

<img src="https://img.shields.io/badge/VS%20Code%20Copilot%20Agent-Specification%20Architect-A177FE?style=for-the-badge&logo=github-copilot&logoColor=white" />

# copilot-spec-writer

*Transforms vague plans into precise, comprehensive, implementable specifications.*

[![Part of SDD Agent Suite](https://img.shields.io/badge/Part%20of-SDD%20Agent%20Suite-A177FE?style=flat-square)](https://github.com/SufficientDaikon/sdd-vscode-agents)

</div>

---

## What It Does

The **Spec Writer** agent is your specification architect. Give it a rough idea, a feature description, or a product brief, and it will produce a comprehensive, unambiguous specification that any developer can implement without guesswork.

It excels at requirements engineering — breaking down complex features into user stories with clear acceptance criteria, defining data models, API contracts, error handling strategies, and edge cases. Every specification it produces is structured for direct handoff to the Implementer agent.

Whether you're starting a new project or adding a feature to an existing one, the Spec Writer ensures nothing falls through the cracks. It asks the right questions, considers edge cases you haven't thought of, and produces specs that dramatically reduce back-and-forth during implementation.

## Features

- ✅ Requirements engineering from rough plans or feature descriptions
- ✅ User story creation with detailed acceptance criteria
- ✅ Architecture decision documentation
- ✅ API contract and data model specification

## Installation

1. Install the [SDD VS Code Agents](https://github.com/SufficientDaikon/sdd-vscode-agents) extension
2. Open VS Code Copilot Chat
3. Use `@spec-writer` to invoke this agent

## Usage

```
@spec-writer Write a spec for a user authentication system with OAuth2 support
```

## Part of the SDD Agent Suite

This agent is one of 13 specialized Copilot Chat participants in the [SDD VS Code Agents](https://github.com/SufficientDaikon/sdd-vscode-agents) ecosystem.

| Agent | Role |
|---|---|
| **spec-writer** | Specification Architect |
| **implementer** | Implementation Engineer |
| **reviewer** | Compliance Reviewer |
| **packager** | Package Engineer |
| **ui-lifecycle-master** | UI Lifecycle Orchestrator |
| **ux-research** | UX Researcher |
| **info-arch** | Information Architect |
| **wireframe** | Wireframe Designer |
| **ui-design** | Visual Designer |
| **ux-design** | UX Designer |
| **frontend-impl** | Frontend Engineer |
| **design-reviewer** | Design Reviewer |
| **ux-testing** | UX Tester |

## License

MIT
