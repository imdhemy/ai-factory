# AI Factory

AI Factory is a collection of composable AI skills designed to help developers move faster with AI agents without compromising engineering quality.

## Why I built AI Factory

<img src="./assets/img/about-dhemy.png" align="right" width="180" alt="A crocodile developer holding a coffee mug">

I’m a fast developer, but not at the expense of quality. I care about clean code, maintainability, scalability, extensibility, and what makes software good in the long run.

I’ve been coding with AI since GitHub Copilot’s technical preview in 2021. Back then, autocomplete helped me move faster while keeping me in context and in control.

AI agents changed that. Working without them would slow me down, but working with them often means spending too much time babysitting AI, catching bugs, and dealing with information overload.

I want the speed of AI without lowering my engineering standards or exhausting myself in the process.

I see these as engineering problems that can be solved. AI Factory is where I turn those solutions into reusable skills that fit the way I engineer software and share them with others.

## Installation

### Claude Code

```sh
claude plugin marketplace add imdhemy/ai-factory
claude plugin install ai-factory@ai-factory
```

Start a new Claude Code session, or run `/reload-plugins` in an open session.

### Codex CLI

```sh
codex plugin marketplace add imdhemy/ai-factory
codex plugin add ai-factory@ai-factory
```

## Upgrading

Update Claude Code explicitly:

```sh
claude plugin update ai-factory@ai-factory
```

Update the Codex marketplace, then start a new session or restart the desktop app:

```sh
codex plugin marketplace upgrade ai-factory
```

## Usage

| Skill | Description |
| --- | --- |
| [hello](docs/skills/hello.md) | Outputs “Hello world”. |
| [setup-communication](docs/skills/setup-communication.md) | Installs communication rules into CLAUDE.md / AGENTS.md. |

### Communication rules

Install the [communication rules](plugins/ai-factory/skills/setup-communication/communication.md) by running the `setup-communication` skill. It writes them into `CLAUDE.md` (Claude Code) and/or `AGENTS.md` (Codex), globally or per project. Rerun it to update the rules, or ask it to remove them.
