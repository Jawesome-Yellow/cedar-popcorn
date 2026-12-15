# Cedar & Popcorn — Decision Log

Every design decision and intentional exception, newest first. Before changing a decision, check here; if a new idea contradicts an entry, decide whether it's a change or an exception and log it.

| Date | Decision | Why | Area |
| :---- | :---- | :---- | :---- |
| 2026-12-14 | Nobody else appears at the reveal; the family is felt only through traces: the fire already lit, a coat on a hook, stockings hung (Q6). | No new characters or animation. An empty, warm room reads as memory and keeps the shot about the child and the tree. | Story / Art |
| 2026-12-14 | Final checklist: 5 pinecones, 1 mistletoe, 3 holly sprigs with berries, 5 twigs (one twig star for the top of the tree), 3 fallen cedar boughs, bittersweet vine (Q7). | Gives each landmark a job (bittersweet sends the player to the fence line), the twig star gives the reveal tree a topper, and the orange vine reads well against the blue night. | Gameplay |
| 2026-12-14 | Reveal shot is inside looking out: the child stands in front of the glowing tree, and a window behind it shows a blue winter night with falling snow. Night falls during the fade to black. | Pays off the progress-driven sunset, plays warm interior against cool blue exterior, and is cheaper than an outside shot (needs only the interior and a night backdrop, no exterior night lighting or glass). | Camera / Atm**osphere** |
| 2026-12-14 | Mistletoe has already fallen and lies on the ground at the foot of the oak (Q4). | No new tool, interaction, or animation; uses the same reticle-and-collect as every other item. Pole and low clump were considered. | Gameplay |
| 2026-12-14 | Sunset is driven by progress, not a clock: each step (cutting the tree, each item found) lowers the sun, and the walk home is at dusk. No deadline; the player can never run out of light. Cozy first is reaffirmed as the top pillar, never traded away (Q5). | "Before night falls" as a real deadline would be a timer and a fail state. Cozy first is non-negotiable; progress-driven light keeps the sunset feeling with no pressure. | Atmosphere / Vision |
| 2026-12-14 | Redesign: tree first (pick one of 5 valid trees, cut it, drag it home), then gather decorations from a checklist, then fade to black and reveal the decorated tree. Play again. Decorating gameplay and popcorn stringing cut. Answers Q3. | Simpler and clearer: two plain tasks with a clear goal at each step. Big scope cut (old Milestone 3 gone). | Gameplay / Scope |
| 2026-12-14 | Top-left checklist HUD (item names and counts). Replaces "Minimal HUD, no inventory screen" and supersedes today's open-basket decision; no basket. | Gives a clear goal and progress read. The tree is home before gathering starts, so the basket has no job. | UX |
| 2026-12-14 | Center-screen reticle with a glowing outline; one button interacts. Rejected trees show a short line saying why (too big, too small, squirrels, bird's nest). | Works the same on mouse and gamepad. The reasons teach tree choice without a tutorial. | Controls / Gameplay |
| 2026-12-14 | Memory lines on pickups dropped. The memory frame is set only by the opening line: "That was the year Daddy said the tree was my job." | Keeps the grandparent memory at almost no cost and fits the simpler game. | Story |
| 2026-12-14 | Player carries an open basket while gathering. After the tree is cut, the basket rides on the tree for the trip home (Q2). | Keeps the haul visible with no HUD, needs no new props or systems, and leaves hands free to drag the tree. Sled and closed satchel were considered and dropped as too complex. | Gameplay |
| 2026-12-14 | Clarification: player has a simple, generic face with little to no facial animation. Camera stays behind the player for all gameplay. | Clarifies "no defined face": a generic face reads better than a faceless head in stray profile shots, and it still isn't anyone specific. Keeping the camera behind protects that and keeps animation scope small. | Story / Camera |
| 2026-12-13 | Player is a child, about 9 years old. Still no name, no defined face (Q1). | Fits the hidden story (a grandparent's childhood memory). Kid's-eye scale makes the woods and cabin loom larger, which supports nostalgia. Sets camera height, walk speed, and stride for Milestone 1\. | Story |
| 2026-12-13 | Design docs live in Google Drive (folder "Cedar & Popcorn") as the master copy; the GitHub repo keeps a mirror in `AI/`. | Lets Josh work on design from claude.ai on his phone. | Workflow |
| 2026-12-13 | This project lives in Josh's work Google and Claude accounts. | It's a proof of workflow; ownership doesn't matter here. Future projects will use personal accounts. | Workflow |
| 2026-12-13 | Engine moved to Godot 4.8. | Latest stable; project opened cleanly. | Tech |
| 2026-12-06 | Code and project files live on GitHub: Jawesome-Yellow/cedar-popcorn. | Backup and history. | Workflow |
| (brief) | Title: Cedar & Popcorn (final). |  | Vision |
| (brief) | Player character left ambiguous: no name, no defined face. | Players step into the memory as their own. | Story |
| (brief) | No framing device in the first version; memory lines carry the story. Narrator framing is a stretch goal. | Scope. | Story |
| (brief) | No combat, fail states, timers, save system, inventory screens, dialogue trees, crafting. | Cozy first; scope. | Scope |

