---
description: Convene the LLM Council — five parallel advisors (Skeptic, Architect, Opportunist, Operator, Outsider) synthesized by the Chairman
argument-hint: <question or decision to analyze>
---

Use the Agent tool to spawn the Council Orchestrator agent (`subagent_type: "Council Orchestrator"`) with the following question:

$ARGUMENTS

The orchestrator will spawn all five advisors in parallel, collect blind responses, pass them to the Chairman for synthesis, and return the verdict plus individual advisor responses. Present the full output verbatim to the user.
