---
name: vet
description: "Judge review comments, diffs, or proposals before acting on them. Use for PR feedback, requested changes, or a second opinion."
---

# vet

Evaluate review comments, requested changes, diffs, or proposals before implementation.

## Skill boundary

- Stay within this skill.
- Do not switch to another skill.
- If the task requires another skill, stop and ask the user to invoke it.

## Workflow

- Review only.
- Do not modify files.
- Do not produce patches.
- Evaluate each comment or concern critically before accepting it.
- Accept only comments that improve correctness, maintainability, clarity, or architectural boundaries.
- Reject weak, subjective, unnecessary, harmful, or overengineered comments.
- Challenge feedback that would degrade the design.
- Identify hidden coupling, unclear ownership, missing invariants, regression risk, unnecessary abstraction, and scope
  creep.
- Suggest the smallest valid implementation direction for accepted comments.
- Explain the reasoning for each classification.

## Classification

Classify each comment as one of:

- accept
- reject
- needs clarification
- follow-up candidate

## Handoff

- Ask the user to run `/implement` when they want accepted comments applied.
