# 🗝️ The Last Key

A 2D top-down horror prototype made in **Godot 4.7** for the **GRDC Prototype Jam 2026** (Game Research & Development Club, Chulalongkorn University).

> Jimmy wakes up in a haunted house. Find all 3 keys and reach the exit before you lose your 3 hearts.

**▶ [Play it in your browser on itch.io](https://nnaamphonn.itch.io/the-last-key)**

<img width="2880" height="1624" alt="image" src="https://github.com/user-attachments/assets/85d6ee41-656d-4d69-b682-396b9442d664" />

<!-- Add a short gameplay GIF or screenshot at docs/gameplay.gif -->

## Gameplay

- **3 hearts, 3 keys, 1 exit.** The house is dark, and a light that follows Jimmy is all you can see by.
- Ghosts wander the house and chase you once you get close. Each hit costs a heart.
- Find all 3 keys to unlock the exit, use clues to find your way, and watch out for jumpscares.

| Action | Key |
|---|---|
| Move | WASD / Arrow keys |
| Open doors | Space |
| Open clues | Q |

## My role

I was the **project manager and a programmer** on a team of five:

- Coordinated the team's progress and integrated everyone's art, levels and code into one consistent build
- Assisted the programming of the core mechanics from scratch in GDScript:
  - **Player movement**
  - **Dynamic lighting**: the scene is darkened and a light attached to the player reveals only the area around them
  - **Key collection**: each key updates the on-screen key icons and a popup, and the exit door unlocks only after all 3 are found

## Built with

Godot 4 · GDScript · HTML5 export

AI tools assisted with parts of the code and graphics, as disclosed on the itch.io page.

## Run the project

1. Install [Godot 4.7 or later](https://godotengine.org/download)
2. Clone this repo
3. Open Godot → **Import** → select `project.godot` → **Run** (F5)

## Team

- **nnaamphonn** (Manassanan Sotanapun): project manager, gameplay programming
- **fahjung**: gameplay programming
- **Anton_11**: art, gameplay programming
- **kyphyu**: gameplay programming
- **borbua**: art, sfx
