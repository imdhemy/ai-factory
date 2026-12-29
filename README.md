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

## Installation

Claude Code:

```sh
claude plugin marketplace add imdhemy/ai-factory
claude plugin install ai-factory@ai-factory
```

Codex:

```sh
codex plugin marketplace add imdhemy/ai-factory
codex plugin add ai-factory@ai-factory
```

Then start a new session.

Codex updates on its own. Claude Code doesn't: in a terminal session, run `/plugin`, open Marketplaces, select `ai-factory`, and enable auto-update. Or update by hand:

```sh
claude plugin marketplace update ai-factory
claude plugin update ai-factory@ai-factory
```

## Getting started

Once you install the plugin, set up the [communication style](docs/skills/setup-communication.md) with `/ai-factory:setup-communication`, so your agent's replies are easier to read and judge. It applies to all your projects.

Then run [`/ai-factory:setup`](docs/skills/setup.md) in each project. Your agent learns your rules and where to find tickets, docs, and logs.

Run both again after you upgrade AI Factory.

After that, [Conversation-Driven Development](docs/conversation-driven-development.md) is your day-to-day work. You lead, the agent brings facts and pushes back, and you build in small steps you can review. The [usage guide](docs/README.md) has the details.

## Usage

| Skill                                                                      | Description                                                                                                      | Claude | Codex |
|----------------------------------------------------------------------------|------------------------------------------------------------------------------------------------------------------|:------:|:-----:|
| [setup-communication](docs/skills/setup-communication.md)                  | Makes coding-agent responses easier to read, understand, and evaluate.                                           |  Yes   |  Yes  |
| [setup](docs/skills/setup.md)                                              | Gives your coding agent per-project rules and context it uses on its own.                                        |  Yes   |  No   |
| [Conversation-Driven Development](docs/conversation-driven-development.md) | A skill collection for working with agents like a colleague: facts, direction, slices, and small reviewed steps. |  Yes   |  No   |

## License

AI Factory is released under the [MIT License](LICENSE).

## Contributing

See the [contribution guide](.github/CONTRIBUTING.md).
