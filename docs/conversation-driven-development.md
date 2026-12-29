# Conversation-Driven Development

Work with AI agents the way you work with colleagues at your desk. You lead, they bring the facts and push back, and you
decide together, one slice at a time. You talk things through instead of writing a big spec up front, which makes this a
different path from spec-driven development. See [how the two differ](#how-it-differs-from-spec-driven-development).

## Why I work this way

I want to be in the loop: close to the code, sure about what gets built, and part of the decisions that matter. When I
let something go, I choose what I let go. And I want my work to get better over time.

Working with agents, I noticed they run in ["yes, and"](https://en.wikipedia.org/wiki/Yes,_and...) mode. They agree
with whatever I say. They often work from assumptions instead of facts, and a lot of effort goes into the wrong thing. I
built these skills to fix that in my own workflow.

The picture I have in mind is a small [ensemble](https://en.wikipedia.org/wiki/Mob_programming) at one desk: me and
one or more agents, each a real co-pilot, working in harmony while I lead. It all happens through conversation, and I
stay hands-on the whole way.

In [Trust Factory](https://newsletter.kentbeck.com/p/trust-factory), Kent Beck puts it well: "We're accumulating code
faster than we are accumulating trust." Trust builds slowly and can disappear in a moment. Practices like pairing and
testing build it through many small moments, and working alone with an AI skips those moments. That's the gap I want to
close, without slowing down to review every line. I still let parts go, and I still move fast. I just stay close enough
to the code and the architecture to keep building trust and knowledge as the work happens. When I step back, I do it on
purpose, not blindly. Sometimes that means going a little slower in one place so the whole thing goes faster.

## How it differs from spec-driven development

Spec-driven development is the current trend. Here is how I see the difference.

|                       | Spec-driven                              | Conversation-driven                                        |
|-----------------------|------------------------------------------|------------------------------------------------------------|
| Where the truth lives | A detailed spec written up front         | People talking it through, captured in short handoffs      |
| Human role            | Approve the spec, then review the output | Work with the agent, decide, and review as often as needed |
| Agent role            | Execute the spec                         | Gather facts, work from evidence, push back, then propose  |
| Change                | Edit the spec, regenerate                | Welcome it: adjust the plan mid-way, one slice at a time   |

If this reminds you of the [Agile Manifesto](https://agilemanifesto.org/), that's no accident. Individuals and
interactions, working software in small steps, and responding to change are the values I bring to working with agents.

## Why it stays cheap

In one long session, you slowly bring the agent from junior to mid-level on your problem, and that gets expensive: every
new message sends the whole history to the model again, so each turn costs more than the last. This workflow gets the
agent there early. The handoffs and slices hold what it has learned, so I can hand off to a fresh conversation at any
point with clear slices to work from. And because I took part in every decision, I can explain the idea again, quickly
and clearly. So far, my sessions haven't been expensive.

## The workflow

```mermaid
flowchart LR
    start((start)) -->|build context| facts["<b>facts</b>"]
    facts -->|evidence| direction["<b>direction</b>"]
    direction -->|ask questions| facts
    direction -->|hand off a direction| slice["<b>slice</b>"]
    slice -->|incremental steps| implement["<b>implement</b>"]
    implement --> done((end))
    direction <-.->|challenge| vet["<b>vet</b>"]
    implement <-.->|challenge| vet
    classDef step fill:#88C0D0,stroke:#5E81AC,color:#2E3440
    classDef helper fill:#4C566A,stroke:#81A1C1,color:#ECEFF4
    class facts,direction,slice,implement step
    class start,done,vet helper
    linkStyle default stroke:#5E81AC
```

The loop between facts and direction is manual on purpose. I decide when there are enough facts. Direction won't hand
off while a question is still open.

| Skill                   | Use it when                                                 |
|-------------------------|-------------------------------------------------------------|
| `/ai-factory:facts`     | A decision depends on something I don't know for sure       |
| `/ai-factory:direction` | There's a decision to make and I want to talk it through    |
| `/ai-factory:slice`     | We agreed on a direction and I want small, reviewable steps |
| `/ai-factory:implement` | A slice is ready to build                                   |
| `/ai-factory:vet`       | I'm not sure a review comment or proposal is worth taking   |
| `/ai-factory:craft`     | The work feels like it's drifting or getting too heavy      |

Facts uses the source map from [`/ai-factory:setup`](skills/setup.md) to know where to look.

## Dialing review up or down

When the project or the idea is new to me, I review every slice and adjust the plan as I go. When I have enough
knowledge and confidence, I tell it to execute all slices and I review once at the end.

That's why slices exist. Before execution, I can see what each slice does and how it gets to the next point. During
execution, each one is a small change I can step into.
