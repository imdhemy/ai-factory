# AI Factory

AI Factory is a collection of composable AI skills designed to help developers move faster with AI agents without
compromising engineering quality.

## Why I built AI Factory

<img src="./assets/img/about-dhemy.png" align="right" width="180" alt="A crocodile developer holding a coffee mug">

I’m a fast developer, but not at the expense of quality. I care about clean code, maintainability, scalability,
extensibility, and what makes software good in the long run.

I’ve been coding with AI since GitHub Copilot’s technical preview in 2021. Back then, autocomplete helped me move faster
while keeping me in context and in control.

AI agents changed that. Working without them would slow me down, but working with them often means spending too much
time babysitting AI, catching bugs, and dealing with information overload.

I want the speed of AI without lowering my engineering standards or exhausting myself in the process.

I see these as engineering problems that can be solved. AI Factory is where I turn those solutions into reusable skills
that fit the way I engineer software and share them with others.

## Installation

### Claude Code CLI

```sh
claude plugin marketplace add imdhemy/ai-factory
claude plugin install ai-factory@ai-factory
```

Start a new Claude Code session, or run `/reload-plugins` in an open session.

### Claude Code Desktop

Open the Code tab, add `imdhemy/ai-factory` as a marketplace from Plugins, then install AI Factory.

### Codex CLI

```sh
codex plugin marketplace add imdhemy/ai-factory
codex plugin add ai-factory@ai-factory
```

### Codex app

After adding the marketplace, open the ChatGPT desktop app, select Codex, then install AI Factory from the Plugins
Directory.

## Upgrading

### Claude Code CLI

Update Claude Code explicitly:

```sh
claude plugin update ai-factory@ai-factory
```

### Claude Code Desktop

Update AI Factory from Plugins, then start a new Claude Code session.

### Codex CLI

Update the Codex marketplace:

```sh
codex plugin marketplace upgrade ai-factory
```

### Codex app

Restart the ChatGPT desktop app after upgrading the marketplace.

## Usage

New here? Start with the [usage guide](docs/README.md).

| Skill                                                     | Description                                                                           | Agents        |
|-----------------------------------------------------------|---------------------------------------------------------------------------------------|---------------|
| [setup-communication](docs/skills/setup-communication.md) | Makes coding-agent responses easier to read, understand, and evaluate.                | Claude, Codex |
| [setup](docs/skills/setup.md)                             | Gives your coding agent per-project rules and context it uses on its own.             | Claude, Codex |
| [Conversation-Driven Development](docs/conversation-driven-development.md) | A skill collection for working with agents like a colleague: facts, direction, slices, and small reviewed steps. | Claude, Codex |

## License

AI Factory is released under the [MIT License](LICENSE).

## Contributing

See the [contribution guide](.github/CONTRIBUTING.md).
