# LLM Council

A decision-support system for Claude Code: five independent AI advisors analyze your question in parallel — each blind to the others — then a Chairman synthesizes their perspectives into a clear verdict with one concrete next step.

Built for the moments when "ask Claude" isn't enough — when you want structured disagreement, cross-lens analysis, and a decisive recommendation instead of a polite hedge.

## Why a council?

A single LLM response tends to converge on the middle — safe, balanced, agreeable. Real decisions benefit from structured disagreement between strong, differently-shaped perspectives.

Each advisor has one job and does it without compromise:

| Advisor | Lens | Core Question |
|---|---|---|
| 🔴 **Skeptic** | Risk & assumptions | *What will fail and why?* |
| 🟣 **Architect** | First principles & structure | *What's the real problem?* |
| 🟡 **Opportunist** | Asymmetric upside | *What's the move nobody sees?* |
| 🟢 **Operator** | Execution reality | *What happens Monday morning?* |
| 🔵 **Outsider** | Fresh eyes & convention | *Why does it work this way?* |
| ⚖️ **Chairman** | Synthesis & verdict | *Given all five, what do we actually do?* |

The advisors run **in parallel** and **cannot see each other's responses**. This is deliberate: it prevents anchoring, preserves genuine diversity of thought, and gives the Chairman five independent signals to synthesize.

## How it works

![LLM Council architecture](assets/diagram.png)

1. You invoke `/council <your question>` in Claude Code.
2. The **Orchestrator** frames the question identically for all five advisors and spawns them in parallel.
3. Each **advisor** analyzes the question through its specific lens, blind to the others, and returns a structured response (400–600 words by default).
4. The **Chairman** receives all five responses and produces a synthesis that:
   - Names **convergences** (where multiple advisors agree from different angles)
   - Maps **tensions** (where they directly contradict — usually the real decision)
   - Identifies the **gap** (what all five missed)
   - Weighs advisors by relevance to *this* question
   - Delivers a clear **verdict** with one concrete **next step**
5. You get the Chairman's verdict up front, with each advisor's full response available beneath.

## Installation

This is a Claude Code skill. Drop the agent and command files into your Claude Code config directory.

```bash
git clone https://github.com/<your-username>/llm-council.git
cd llm-council

mkdir -p ~/.claude/agents ~/.claude/commands
cp agents/*.md   ~/.claude/agents/
cp commands/*.md ~/.claude/commands/
```

Restart Claude Code (or start a new session). The command `/council` and the seven agents will be available.

### Using it in Claude Code cloud sessions (web, iPhone, iPad)

Cloud sessions don't read your personal `~/.claude/` folder, but they do load the agents and commands stored in the repository's own `.claude/agents/` and `.claude/commands/` folders. This fork keeps a copy of the files there, so `/council` is available in any cloud session started with this repository selected. If you edit a file in `agents/` or `commands/`, update its copy in `.claude/` too.

## Usage

In any Claude Code session:

```
/council Should we rewrite the auth service in Rust or fix the Node version?
```

```
/council We have $400K and 6 months. Is now the right time to expand to Europe?
```

```
/council Our hiring pipeline is too slow. What's the real bottleneck?
```

You'll get:

1. **Council Verdict** — the Chairman's synthesis (convergences, tensions, blind spot, verdict, next step).
2. **Individual Advisor Responses** — the full response from each advisor, in a collapsible section, so you can see the raw reasoning behind the synthesis.

## When to use it (and when not to)

**Good fit:**
- High-stakes decisions where you want structured disagreement before committing
- Strategy questions that span multiple domains (risk, execution, opportunity)
- Moments when you suspect you're too close to the problem to see it clearly
- Go / no-go decisions where "it depends" isn't acceptable

**Overkill:**
- Factual questions with known answers
- Mechanical tasks (refactoring, formatting, simple bug fixes)
- Decisions where you already know what you want and just need a sanity check — use plain Claude
- Questions with only one relevant lens (pure execution → just ask)

## Customization

### Shorten or lengthen responses

Each advisor targets 400–600 words by default. Edit the framing in `agents/council-orchestrator.md`, Step 2:

- Quick take: `"Be concise — aim for 200-300 words"`
- Deep analysis: `"Be thorough — aim for 600-1000 words"`

### Use a subset of the council

Not every question needs all five advisors. Suggested subsets (documented inside the orchestrator):

- **Strategy decisions** — Skeptic + Architect + Opportunist
- **Execution questions** — Operator + Skeptic + Architect
- **Innovation / disruption** — Outsider + Opportunist + Architect
- **Go / no-go** — Full council

To run a subset, modify the orchestrator to spawn only the advisors you want.

### Tune the Chairman

If the Chairman is too diplomatic, add to `agents/council-chairman.md`:

- `"You must explicitly disagree with at least one advisor."`
- `"State your confidence level as a percentage and what would change your mind."`
- `"If your synthesis could be produced by concatenating the five responses, you've failed."`

### Add a rebuttal round

For high-stakes decisions, you can insert a rebuttal step:

1. Show each advisor the Chairman's verdict (but not each other's responses).
2. Each advisor writes a 2-sentence rebuttal or concurrence.
3. The Chairman reads the rebuttals and may amend the verdict.

This adds one round trip but sharpens the final answer. See the orchestrator file for a sketch.

### Swap in your own advisors

The advisor lineup is opinionated, not sacred. If you want a **Historian**, a **Competitor**, a **Regulator**, or a domain-specific voice, write a new agent file following the pattern in `agents/council-*.md` and register it in the orchestrator.

## File layout

```
llm-council/
├── agents/
│   ├── council-orchestrator.md   # Runs the council, collects responses, calls Chairman
│   ├── council-chairman.md       # Synthesizes five responses into a verdict
│   ├── council-skeptic.md        # Risk & assumption analysis
│   ├── council-architect.md      # First principles & structure
│   ├── council-opportunist.md    # Asymmetric upside
│   ├── council-operator.md       # Execution reality
│   └── council-outsider.md       # Fresh eyes & convention challenge
├── commands/
│   └── council.md                # The /council slash command
├── assets/
│   ├── diagram.svg               # Editable source for the architecture diagram
│   └── diagram.png               # Rendered from diagram.svg (used in this README)
├── scripts/
│   └── render-diagram.sh         # Regenerates diagram.png from diagram.svg
└── README.md
```

### Editing the diagram

`assets/diagram.svg` is the source of truth — it's plain XML text. All labels, descriptions, colors, and positions are easy to find and edit. After editing:

```bash
./scripts/render-diagram.sh
```

This regenerates `assets/diagram.png` (via Inkscape, `rsvg-convert`, or ImageMagick — whichever is installed).

Each advisor file is self-contained: identity, mission, rules, output format, and grounding quotes. Read them as standalone prompts — they describe fully-formed analytical voices.

## Design principles

1. **Blind parallelism.** Advisors never see each other. Anchoring kills diversity; blindness preserves it.
2. **Lens-first, not topic-first.** Each advisor has a *way of thinking*, not a *domain*. This is why the same five work for a hiring decision, a product launch, and a compliance question.
3. **Synthesis, not summary.** The Chairman's job is to reveal what emerges from the *combination* of responses — not to restate them.
4. **Decisiveness.** Every response ends with a verdict. "It depends" is a failure mode.
5. **Surface the gap.** The most valuable output is often what *all five* missed. The Chairman is explicitly charged with finding it.

## License

MIT. Take it, modify it, build something better with it.

## Credits

Inspired by the practice of deliberate red-teaming, board-level advisory structures, and the observation that the most useful LLM outputs come from structured disagreement, not averaged consensus.
