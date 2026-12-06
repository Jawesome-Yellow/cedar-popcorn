# Cedar & Popcorn — Game Brief

## Pitch
One winter evening in an Appalachian holler. You head into the snowy woods behind the family cabin to find a Christmas tree and gather what you need to decorate it, then bring it all home and trim the tree by firelight.

## The Feeling
Cozy, with a little adventure and a lot of nostalgia. It should feel like a warm memory of Christmas from long ago: quiet, gentle, handmade.

## Pillars
1. **Cozy first.** No fail states, no timers, no threat. The cold is atmosphere, not danger.
2. **Gentle discovery.** The woods reward curiosity with small, beautiful moments.
3. **Memory.** Each found item carries a short remembered line about old mountain Christmas traditions.
4. **Presentation.** Lighting, camera, and sound do the emotional heavy lifting. The finale is the payoff.

## Perspective & Story
- **Player character:** intentionally ambiguous. No name, no defined face, so players can step into the memory as their own.
- **The hidden story:** the game is a grandparent's childhood memory, and the player is living inside it. This is never stated outright.
- **Memory lines** are written in the voice of an older person recalling that night from childhood. Read together, they quietly tell the story.
- **No framing device for now.** A narrator-style framing (an unseen older voice at the opening and close) is a possible later addition; see Stretch Goals.

## Setting
- A small, hand-built patch of Appalachian woods behind a log cabin, early 1900s feel.
- Landmarks: the cabin, a creek with a footlog, an old split-rail fence line, a frozen pond, and a hilltop with a view of the holler.
- Time: late afternoon into night. The light shifts from gold to blue dusk to night as the player progresses.

## Core Loop
1. **Explore** the woods freely. The space is small enough to learn by heart.
2. **Find and gather** decorations. Each pickup has a small discovery moment (camera ease-in, sound, memory line).
3. **Choose and cut the cedar.** Several candidate trees; the player picks one.
4. **Drag the tree home** as dusk turns to night and the cabin windows glow.
5. **Decorate** inside: string popcorn and cranberries, then place the gathered items on the tree.
6. **Finale:** lights come on, the camera pulls back through the window into the falling snow. End.

## Gatherables (woods)
| Item | Where | Memory line (draft) |
|---|---|---|
| Cedar tree | Hillside grove | "We never bought a tree. You went out and found the one that was waiting for you." |
| Holly | Along the creek | "Mama said the berries were the brightest red God made all winter." |
| Pinecones | Under the big pines | "We'd sit by the fire and count which ones had opened up." |
| Mistletoe | High in an old oak | "It always grew just out of reach. Daddy had a long pole for it." |
| Bittersweet vine | Fence line | "Orange as a coal. It lasted till spring if you left it be." |
| Cardinal feather | Frozen pond | "Finding one felt like somebody'd left it there for you." |

At home: popcorn and cranberries for stringing, plus a stocking with an orange and a peppermint stick revealed in the finale.

## Player & Controls
- Third-person, walking pace with an optional slightly faster stroll. No jumping needed.
- PC: keyboard + mouse, and gamepad support.
- Interact with one button. Carrying the tree slows the player and changes the camera.

## Camera
- Third-person follow camera with gentle positional lag and smooth collision pull-in.
- Short authored camera moments for discoveries, the tree cut, arriving home, and the finale.
- All camera values exposed for tuning.

## Art Direction
- Stylized, soft, painterly low-poly. Warm interiors versus cool blue exteriors.
- Lighting and color grading carry the mood: golden hour → blue dusk → night with window glow and lantern light.
- Falling snow, breath vapor, chimney smoke.
- Assets: start from CC0 kits (Kenney, Quaternius, Poly Haven), kitbash in Blender, unify with materials, lighting, and post-processing.

## Audio
- Wind, crunching snow footsteps, creek trickle, distant birds, crackling fire.
- Simple acoustic music (fiddle, dulcimer, guitar feel), sparse in the woods, warmer at home.
- Memory lines as on-screen text first; voice-over is a stretch goal.

## UX
- Minimal HUD. No inventory screen; gathered items appear in a basket the player carries.
- Subtle diegetic hints: a glint, a bird landing, a path in the snow.
- Gentle onboarding through the space itself, not tutorials.

## Scope
- One map, one character, one evening. About 15–30 minutes of play.
- **Not in scope:** combat, failure states, save system, dialogue trees, multiple levels, crafting menus.

## Tech
- Engine: Godot 4 (latest stable), GDScript.
- Target: PC (Windows).
- All gameplay, camera, and timing values live in tunable data (exported variables or resource files) and are adjustable without editing code.
- An in-game debug panel for live tuning during development.
- Git for version control from day one.

## Milestones
1. **Feel:** the player walks around a greybox woods with a camera that feels right.
2. **Gather:** pick up items, see them in the basket, cut and drag the tree home.
3. **Decorate:** indoor scene, popcorn stringing, placing items on the tree.
4. **Atmosphere:** day-to-night lighting, snow, fog, sound.
5. **Memory & finale:** memory lines and the closing camera shot.
6. **Polish:** art pass, audio pass, playtesting, bug fixes.

Each milestone ends with something playable and tested before moving on.

## Cut List (if time runs short)
- Popcorn stringing becomes a simple placement step.
- Fewer gatherables (minimum: cedar, holly, pinecones).
- Smaller map.
- Memory lines stay text only.

## Decisions
- **Title:** Cedar & Popcorn (final).
- **Player character:** left ambiguous.
- **Framing device:** none for the first version; memory lines carry the story.

## Stretch Goals (after the core game is finished)
- Framing device: an unseen older voice opening and closing the game, revealing it as a grandparent's memory.
- Voice-over for the memory lines.
