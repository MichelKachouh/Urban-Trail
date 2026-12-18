# Urban Trail: EchoRun

A 3D third-person parkour platformer built in **Godot 4** with **GDScript**: jump across floating platforms, dodge static NPCs, and clear three modular levels with a lives system and game-over flow.

![Screenshot placeholder](docs/screenshot-placeholder.txt)

> Screenshot or GIF coming soon. Run the project once in Godot to capture one.

## Features

- Player movement with jump and sprint, plus gravity and a respawn when falling off the platforms
- Lives system (3 lives) with an on-screen counter and a game-over scene
- Three levels that chain together through an autoloaded `EventBus` (signal-based scene flow)
- Main menu, rules screen, and game-over screen with replay and quit
- Scene-based architecture: reusable platforms, NPC, spawn block, and level-end trigger

## Controls

| Action | Input |
| --- | --- |
| Move | `W` `A` `S` `D` (world axes) |
| Sprint | `Shift` + `W` |
| Jump | `Space` |

Movement is relative to the world, not the camera.

## Requirements

- Godot Engine **4.4** or newer (the project is tagged `4.4` and uses the Forward+ renderer)

## Run it

1. Clone this repo.
2. Open Godot and click **Import**.
3. Select `Project3 incugame dev/urban-trail-echorun/project.godot`.
4. Press **F5**. The game starts at the main menu.

The Godot editor creates `.godot/` on first open. It is git-ignored.

## Project structure

The Godot project lives in `Project3 incugame dev/urban-trail-echorun/`.

```txt
urban-trail-echorun/
├── Scenes/      # Levels (level_1..3), player, NPC, platforms, spawn block, level-end trigger
├── Scripts/     # EventBus (autoload), Player, NPC, NextLevel
├── UI/          # Main menu, rules, game over, and their button scripts
│   └── Images/  # Menu background
├── export_presets.cfg
└── project.godot
```

The game design document is `Project3 incugame dev/Urban-trail-echorun.docx`.

## Credits and licenses

- **Code, scenes, and in-engine meshes:** MIT, see [LICENSE](LICENSE). Platforms and characters use Godot's built-in primitive meshes.
- **Menu background (`UI/Images/WelcomePageBG.jpg`):** third-party illustration. Its artist and license are not recorded in this repo, and it is **not** covered by the MIT license. Please replace it with your own art or add the source and license before reuse.
- **Engine:** [Godot Engine](https://godotengine.org/), MIT.
