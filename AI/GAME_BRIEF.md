# Cedar & Popcorn — Game Brief

## Pitch

One winter afternoon in an Appalachian holler. This year, cutting the Christmas tree is your job. Head into the snowy woods, find the right tree and drag it home, then gather decorations from the forest before the reveal.

## The Feeling

Cozy, with a little adventure and a lot of nostalgia. A small, simple game of exploring, choosing, and collecting that feels like a warm memory of Christmas from long ago.

## Pillars

1. **Cozy first.** The top pillar, never traded away. No fail states, no timers, no deadlines, no threat. The cold is atmosphere, not danger.  
2. **Simple and clear.** Two tasks: get the tree, gather the decorations. The player always knows what to do next.  
3. **Gentle discovery.** The woods reward looking around.  
4. **Presentation.** Lighting, camera, and sound carry the mood. The reveal is the payoff.

## Perspective & Story

* **Player character:** a child, about 9 years old. No name; a simple, generic face with little to no facial animation.  
* **Memory frame:** the game is a grandparent's childhood memory. It is bookended by two lines in the grandparent's voice. Opening text: "That was the year Daddy said the tree was my job." Closing text, after the reveal (draft): "It was truly a magical year, and a tradition and moment I still carry in my heart to this day." Until that closing line it is never stated outright, and there are no memory lines on pickups. Two voices on purpose: the opening and closing lines are the grandparent looking back; everything in between (tree reactions, the head-home prompt) is the child in the moment. Start with a memory, live it as the child, then close back in the memory.  
* **No narrator voice for now; the frame is on-screen text. See Stretch Goals.**

## Setting

* A small, hand-built patch of Appalachian woods behind a log cabin, early 1900s feel.  
* Landmarks: the cabin, a creek with a footlog, an old split-rail fence line, a frozen pond, a hilltop with a view of the holler, and the cedar stand, a fair walk from the cabin.  
* Time: late afternoon toward sunset, driven by progress, not a clock. Each step (cutting the tree, each item found) lowers the sun, and the walk home is at dusk. Night falls during the fade to the reveal. No deadline; the player can never run out of light.

## Game Flow

1. **Opening:** the player starts outside the cabin. On-screen text: "That was the year Daddy said the tree was my job."  
2. **Find the tree:** walk out to the cedar stand. Most trees won't work; interacting with one shows a short line saying why (see Tree Reactions).  
3. **Choose and cut:** five trees work. Interacting with one of them cuts it.  
4. **Drag it home:** dragging slows the player. The tree is left at the cabin.  
5. **Gather decorations:** a checklist appears top-left. Find the items along the trail and in the forest; each one checks off when collected.  
6. **Head home:** when the list is complete, text tells the player to head back and decorate.  
7. **Reveal:** at the cabin, fade to black (night falls during the fade), then fade up inside the cabin: the player stands in front of the glowing decorated tree (the gathered items plus popcorn garland and dried orange slices), and a window behind it shows a blue winter night with falling snow. No one else appears; the family is felt only through traces (the fire already lit, a coat on a hook, stockings hung). Then the closing text in the grandparent's voice, then the end screen: Play again?

## Tree Reactions (draft)

* Too big: "That's too big. I'd never get it home."  
* Too small: "That's too small. It won't be big enough for all the presents and decorations."  
* Squirrels: "We can't take that one. There's a family of squirrels living in it."  
* Bird's nest: "There's a bird's nest in that one. We'll leave it be."

## Decoration Checklist

* 5 pinecones  
* 1 piece of mistletoe (already fallen, on the ground at the foot of the oak; no tools)  
* 3 sprigs of holly with 2 red berries  
* 5 twigs (for one twig star on top of the tree)  
* 3 fallen cedar boughs  
* Bittersweet vine (along the fence line)

The gathered items appear on the tree in the reveal, alongside family-made decorations the player didn't gather: popcorn garland, dried orange slices, and similar handmade things.

Placement (PLACEHOLDER, to review in world design): cedar boughs at the cedar stand; holly along the creek near the footlog; pinecones under the pines ringing the frozen pond; mistletoe under a lone old oak on the hilltop; bittersweet on the fence line; twigs scattered along the trails between landmarks.

## Player & Controls

* Third-person, child-scale (about 9 years old), walking pace with an optional slightly faster stroll. No jumping needed.  
* PC: keyboard \+ mouse, and gamepad support.  
* Center-screen reticle. Whatever is under it gets a glowing outline; one button interacts (collect, check a tree, cut). Works the same on mouse and gamepad.  
* Dragging the tree slows the player and changes the camera.

## Camera

* Third-person follow camera, always behind the player during gameplay, with gentle positional lag and smooth collision pull-in.  
* Short authored camera moments for the tree cut and arriving home stay behind the player. Only the reveal shot is free of this rule.  
* All camera values exposed for tuning.

## Art Direction

* Stylized, soft, painterly low-poly. Warm interiors versus cool blue exteriors.  
* Lighting and color grading carry the mood: golden afternoon sinking toward sunset, with the cabin windows glowing. The reveal is warm tree glow inside against blue winter night in the window.  
* Falling snow, breath vapor, chimney smoke.  
* Animals in the rejected trees: squirrels and a bird's nest, simple and lightly animated at most.  
* Assets: start from CC0 kits (Kenney, Quaternius, Poly Haven), kitbash in Blender, unify with materials, lighting, and post-processing.

## Audio

* Wind, crunching snow footsteps, creek trickle, distant birds, crackling fire.  
* Simple acoustic music (fiddle, dulcimer, guitar feel), sparse in the woods, warmer at home.  
* All lines are on-screen text; voice-over is a stretch goal.

## UX

* Checklist in the top-left: item names and counts, checked off as found. No other HUD.  
* Center reticle with a glowing outline on interactable objects.  
* Short on-screen text for the opening, tree reactions, the head-home prompt, and the closing line.  
* Gentle onboarding through the space and these lines, not tutorials.

## Scope

* One map, one character, one afternoon. About 15–30 minutes of play.  
* **Not in scope:** combat, failure states, save system, dialogue trees, multiple levels, crafting menus, indoor decorating gameplay.

## Tech

* Engine: Godot 4.8, GDScript.  
* Target: PC (Windows).  
* All gameplay, camera, and timing values live in tunable data (exported variables or resource files) and are adjustable without editing code.  
* An in-game debug panel for live tuning during development.  
* Git for version control from day one.

## Milestones

1. **Feel:** the player walks around a greybox woods with a camera that feels right.  
2. **Tree:** the cedar stand, tree reactions, cutting, and dragging the tree home.  
3. **Gather:** reticle and outline, checklist HUD, collecting every item.  
4. **Atmosphere:** afternoon-to-sunset lighting, snow, fog, sound.  
5. **Reveal:** opening text, head-home prompt, fade and reveal shot, closing text, play again.  
6. **Polish:** art pass, audio pass, playtesting, bug fixes.

Each milestone ends with something playable and tested before moving on.

## Cut List (if time runs short)

* Fewer checklist items.  
* Rejected trees use text only, with no animal models.  
* Smaller map.

## Decisions

* **Title:** Cedar & Popcorn (final).  
* **Structure:** tree first, then decorations from a checklist, then the reveal. No decorating gameplay.  
* **Player character:** a child, about 9; no name; simple generic face, little to no facial animation. Camera stays behind the player for all gameplay.  
* **Memory frame:** carried by the opening and closing lines in the grandparent's voice; no memory lines on pickups.

## Stretch Goals (after the core game is finished)

* Voice the opening and closing lines with an older narrator's voice (they already exist as on-screen text).  
* Voice-over for the on-screen lines.