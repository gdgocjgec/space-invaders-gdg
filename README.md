# Space Invaders - GDG Game Development Workshop

A four-phase workshop for building a classic 2D arcade shooter in **Godot 4**. You will start with player movement and lasers, add an alien formation, introduce alien attacks, and finish with collisions, scoring, lives, and sound effects.

## What you will build

- A player-controlled spaceship
- Left and right movement with screen boundaries
- Player and alien lasers
- Three rows of alien sprites moving as a formation
- Alien laser attacks
- Collision detection
- A score counter and three-life health system
- Background music, laser sounds, and explosion sounds

## Workshop phases

| Phase | Folder | Topics |
| --- | --- | --- |
| 1 | [`phase-1/`](./phase-1) | Create the player, move it horizontally, and fire player lasers |
| 2 | [`phase-2/`](./phase-2) | Build the alien formation and move it across the screen |
| 3 | [`phase-3/`](./phase-3) | Give aliens the ability to fire laser attacks |
| 4 | [`phase-4/`](./phase-4) | Add collisions, scoring, lives, and sound effects |

Each phase folder contains the Godot scripts and scene-tree reference images for that stage of the game. The scripts are intended to be used alongside the workshop as the project is built in Godot.

### Phase 1: Player movement and shooting

The player moves along the bottom of the screen and can fire lasers at the aliens.

Key concepts:

- `_process(delta)` for frame-based movement
- `Input.get_axis()`
- Clamping values to keep the player onscreen
- Instantiating and adding a laser scene
- Cooldown timing

### Phase 2: Alien formation

The alien container creates 90 aliens in a 5-row, 18-column grid. The formation moves horizontally and descends when it reaches an edge.

Key concepts:

- Scene instantiation
- Loops and grid positioning
- Reusing and reparenting nodes
- Scene textures
- Shared movement state

### Phase 3: Alien attacks

Random alien firing is added by tracking a cooldown for each alien.

Key concepts:

- Random values with `randf_range()`
- Per-node timers
- Spawning scene instances
- Moving objects in `_process()`

### Phase 4: Gameplay and polish

The final stage adds score and life tracking, collision handling, and game audio.

Key concepts:

- Area2D collision signals
- Queuing nodes for deletion
- Updating UI labels
- Preloading and playing audio streams
- Reparenting temporary sound nodes
- Pausing the game when the player runs out of lives

## Prerequisites

- [Godot 4](https://godotengine.org/download/)


## Repository contents

```text
.
|-- README.md
|-- "Space Invaders assets"/
|   |-- Font/
|   |-- Graphics/
|   `-- Sounds/
|-- phase-1/
|-- phase-2/
|-- phase-3/
`-- phase-4/
```

The `Space Invaders assets` folder contains the fonts, alien and player sprites, and audio files used by the workshop.

## Using this repository during the workshop

1. Start with a new Godot 4 2D project.
2. Copy the `Space Invaders assets` folder into the root of the project.
3. Build the scenes and node hierarchy shown in the `*_tree.png` reference images inside the relevant phase.
4. Use the matching `.gd` files from that phase as a guide or attach them to the corresponding nodes.
5. Complete the phases in order, or open a later phase if you want to catch up from a specific stage.

The scripts expect a project structure with `res://Scenes/` for the scenes and `res://Space Invaders assets/` for the shared assets. The `.gd` files are stage-specific references, not standalone Godot projects.

## Controls

| Action | Control |
| --- | --- |
| Move left | Left arrow |
| Move right | Right arrow |
| Fire | Space or Enter |

The scripts use Godot's default UI input actions (`ui_left`, `ui_right`, and `ui_accept`), so these controls remain valid unless the input map is changed.

## Scene references

Images named `*_tree.png` show the Godot scene hierarchy for that stage. Use them to check:

- Node names
- Node types
- Parent and child relationships
- Where scripts and UI nodes should be attached

For example, the final phase includes a `Game Manager`, `Player`, `Alien Container`, `Lives` label, `Score` label, and audio player nodes.

## Assets

The assets are organized by type:

- `Graphics/` - spaceship, alien, and mystery ship sprites
- `Sounds/` - background music, laser, and explosion audio
- `Font/` - `monogram.ttf`

## Workshop goals

By the end of the workshop, participants should understand how to:

1. Organize scenes and scripts in Godot.
2. Create and update game objects every frame.
3. Spawn scenes dynamically.
4. Move groups of objects with shared state.
5. Detect collisions between Area2D nodes.
6. Build a small game loop with UI and audio feedback.

## Contributing

Suggestions and fixes for the workshop material are welcome. Please keep changes phase-specific and update the matching scene-tree image when a node hierarchy changes.
