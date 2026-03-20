# 🐾 Cat POV (Point of View) - Beginner's Guide

Welcome to your Godot game project! This document will help you understand how everything is organized and how to get started. If you get stuck, refer back to this guide or the `GAME_DESIGN_DOCUMENT.md`.

---

## 📂 Project Structure (Where is Everything?)
In game development, keeping things organized is key to not going crazy later on. Here's how our folders work:

- **`assets/`** - Think of this as your "Toy Box." It's where we put 3D models (like a tree or a house), pictures (textures), and sound effects (like a "Meow").
- **`autoload/`** - This is for scripts that **run constantly in the background**. The main one here is `GameManager.gd` which acts as our invisible referee tracking score, players, and game state.
- **`resources/`** - A special folder for creating custom data. Think of it like a recipe box. If we want a "Fish Treat" or a "Level 3 Tabby Cat", we store their stats here.
- **`scenes/`** - Your "Levels" or "Lego Sets." This is where the actual game takes place, like `Main.tscn` (The Neighborhood Level) or `Player.tscn` (The Player Character).
- **`scripts/`** - The "Brains" of the game. These are the code files that tell the scenes what to do. (e.g., `Player.gd` tells `Player.tscn` how to jump).
- **`ui/`** - The "Heads Up Display." This folder holds menus, buttons, health bars, and text that overlays on top of the screen.

---

## 🚀 How to Set Things Up in Godot

Godot needs a little bit of help knowing what to load when the game starts. Here's what we need to do first:

### Step 1: Open the Project
Open Godot 4.x and import this folder so you can see all your files in the bottom left FileSystem tab.

### Step 2: Set the "Game Manager" to run constantly
Remember that invisible referee we talked about in `autoload/`? We need to tell Godot to turn it on:
1. At the very top of Godot, click on **Project**, then click **Project Settings...**
2. In the window that pops up, look at the top tabs and click on **Autoload** (it has a little robot icon).
3. Where it says "Path", click the little folder icon and find `res://autoload/GameManager.gd`
4. The "Node Name" should automatically say `GameManager`.
5. Click the **Add** button.
*(Now, `GameManager` will always be running in the background!)*

---

## 📖 Where to go next?
Open up `GAME_DESIGN_DOCUMENT.md` and read the **Step-by-Step Plan for Beginners**. We will take this one tiny step at a time!