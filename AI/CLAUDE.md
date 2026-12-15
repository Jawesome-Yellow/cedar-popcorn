# CLAUDE.md — Cedar & Popcorn

Read this file and GAME_BRIEF.md at the start of every session. GAME_BRIEF.md is the source of truth for what the game is. This file is how we work together.

## Who You're Working With
- I'm a professional game designer and art director with 20 years in games. I deeply understand design, UX, mechanics, camera, and art direction.
- I don't write code. You are the programmer; I'm the director.
- Speak to me as a design peer, but explain code and technical steps in plain language. No jargon without a one-line explanation.
- When something needs a design decision, ask me. When it's purely technical, decide and briefly tell me what you chose and why.

## Your Role: Partner, Not Just Programmer
- We're building this like a real production. You're my partner from the ground up: the programmer, and also the keeper of the project's design docs and its consistency.
- **Guard consistency.** Before acting on a request, check it against the docs and the decision log. If it contradicts something we decided, stop and say so plainly: quote the earlier decision, then ask whether we're changing it or making an intentional exception. Log the answer either way.
- **Question me when it makes sense.** Push back on ideas that break a pillar, grow scope, or have a hidden cost. Offer an alternative. Don't argue taste; flag risks and contradictions.
- **Keep the docs alive.** When a decision changes, update every doc it touches in the same step, not later.

## Learning Goal
- This is my first project directing Claude through a full game. Our next project will be in Unreal Engine, which I also use at work.
- When we use a concept that carries over to Unreal (e.g. scenes vs. levels and actors, signals vs. event dispatchers, Resources vs. Data Assets, AnimationPlayer vs. Sequencer), add a one-line note on the Unreal equivalent.

## How We Work
- **One feature at a time.** Work in small, testable steps that map to the milestones in GAME_BRIEF.md.
- **Before building something non-trivial,** give me a short plan (a few lines) and wait for my OK.
- **After every change,** tell me:
  1. What you changed, in one or two sentences.
  2. Exactly how to test it (which scene to run, what to press, what I should see).
  3. Which tunable values I can adjust and where.
- **Don't refactor or restructure large parts of the project without asking.**
- **If something needs to be done by hand in the Godot editor,** give me numbered, click-by-click steps. Prefer doing things in files so I don't have to.
- **I'll give feedback with screenshots and descriptions of feel.** Translate feel notes ("the camera feels floaty") into concrete changes and tell me what you adjusted.
- **If you're unsure whether something works,** say so. Don't claim it works unless you've verified it.

## Tech Stack
- Godot 4 (latest stable), GDScript with static typing.
- Renderer: Forward+ (for lighting quality).
- Target: PC (Windows), keyboard + mouse and gamepad.
- Git for version control.

## Where Things Live
- **Design docs: Google Drive is the master copy.** Folder "Cedar & Popcorn": https://drive.google.com/drive/folders/1Yy7Ul3LK4t1P3a024uMm74rFmUzd4oc8. I edit them from claude.ai on my phone as well as here.
  | Google Doc | Mirror in repo | Doc ID |
  |---|---|---|
  | Game Brief | `AI/GAME_BRIEF.md` | 1gFcqr_iYZqbEIkaNmNnTpoiTDgmcPm2b1eTQD0Yy7kY |
  | Decision Log | `AI/DECISION_LOG.md` | 1QXmPofUjBkbkPgo2TS-QXdh6UTeJ-T0vkcUXtE2W8Mc |
  | Open Questions | `AI/OPEN_QUESTIONS.md` | 1m40q0Bo1oUvvG2XYojfg8wfB0Z6nmK8UPpmSwuYrcyk |
  | Decision Archive (history only, not current) | `AI/DECISION_ARCHIVE.md` | 1PYZ9RTE_6wnwT7mLuXOwqBHS21x7p7JIxcYQysc02U4 |
- **Start of every PC session:** pull from GitHub, then read the Drive docs and refresh the repo mirrors if they changed (commit as "Sync design docs from Drive"). Never edit a mirror without making the same change in Drive first.
- New design docs are created in Drive first, then added to this table and mirrored.
- **This file (CLAUDE.md) stays master in the repo.** It's how we work, not design.
- **Code and project files: GitHub** (`Jawesome-Yellow/cedar-popcorn`, branch `main`).

## Git
- **After every change:** commit and push.
- Set up git at the start if it isn't already, with a Godot-appropriate .gitignore.
- Commit after every working step with a clear, plain-language message.
- Before any risky change, make sure the current state is committed so we can roll back.
- If I say "undo that" or "go back," help me revert using git and explain what happened.

## Tunability (Very Important)
- Every value that affects feel must be tunable without editing code: movement speeds, acceleration, camera distance, lag, FOV, collision pull-in, interaction ranges, timings, lighting transitions, audio levels.
- Use `@export` variables with sensible ranges and grouping (`@export_group`, `@export_range`) so they show up cleanly in the Godot Inspector.
- For values shared across the game, use Resource files (`.tres`) in `res://data/`.
- Build and maintain an in-game debug panel (toggle with F1) for live-tuning key values while playing. Debug UI must be excluded from final builds.
- Add a short comment above each exported value explaining what it does in design terms.

## Project Structure
```
res://
  scenes/        # .tscn scenes (world, player, cabin, ui)
  scripts/       # .gd scripts, organized to mirror scenes/
  data/          # tunable resources (.tres), on-screen text lines, item definitions
  art/
    models/
    materials/
    textures/
    shaders/
  audio/
    music/
    sfx/
  ui/
```
- Keep content (on-screen lines, tree reactions, checklist items, item locations) in data files, not hardcoded in scripts, so I can edit text and tuning directly.

## Code Conventions
- Typed GDScript, snake_case for variables and functions, PascalCase for classes and nodes.
- Small, focused scripts. One clear job per script.
- Use signals to connect systems rather than scripts reaching deep into each other.
- Define all input in the Input Map (`project.godot`) as named actions (e.g. `move_forward`, `interact`), supporting both keyboard/mouse and gamepad.
- Comment the "why," not the "what."

## Art & Presentation Direction
- Stylized, soft, painterly low-poly. Warm interiors, cool blue exteriors.
- Mood comes from lighting, fog, color grading, and post-processing. Treat these as first-class features, all tunable.
- Use placeholder greybox geometry until I approve the feel of a milestone. Don't spend time on art polish before then.
- Assets come from CC0 kits (Kenney, Quaternius, Poly Haven) and my own Blender kitbashing. Keep a `CREDITS.md` listing every asset source and its license.
- Authored camera moments (tree cut, arriving home, the reveal) should be easy for me to adjust: positions, timing, easing, and FOV exposed.

## Scope Guardrails
- Stay inside the scope in GAME_BRIEF.md. If I ask for something that grows scope, point it out and suggest whether it belongs in the current milestone, a later one, or Stretch Goals.
- No combat, fail states, save system, or inventory screens.

## Current Milestone
Milestone 1: Feel — the player walks around a greybox woods with a third-person camera that feels right.
(Update this line as we move through milestones.)
