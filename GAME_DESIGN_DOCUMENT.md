# Cat POV - A Beginner's Guide & Game Design Document

Welcome to your new game project! This document is meant to be a simple, friendly guide to what we are building. If you've never made an online multiplayer game before, don't worry. We will break everything down into bite-sized pieces.

## 1. What is this Game?
**Working Title:** Cat POV (Point of View)
**What it is:** A 3D game where you play as a cat. You'll run around a neighborhood, jump on fences, catch bugs, and meet other players who are also cats.
**Vibe:** Relaxing but chaotic. Sometimes you sleep in the sun, sometimes you hiss at another cat over a cardboard box.

---

## 2. Core Gameplay (What you actually DO)

To build this game, we'll start with the simplest version of these features and slowly add to them.

### A. Moving Around (The "Platformer" Part)
- **What it is:** Walking, running, jumping, and climbing. 
- **Beginner Goal:** Get a basic block (or simple cat model) to run around a flat plane and jump over a box using Godot's built-in 3D physics.
- **Advanced Goal:** Climbing up walls and walking along thin fences perfectly.

### B. Turf Wars (The "Multiplayer" Part)
- **What it is:** Marking objects (like a scratching post) so they belong to you.
- **Beginner Goal:** Press a button near an object, and it turns your color (e.g., "Player 1 claimed the trash can").
- **Advanced Goal:** Other players (across the internet) can come and claim it back, leading to a cat fight.

### C. Hunting & RPG Stats (The "Progression" Part)
- **What it is:** Catching bugs/mice to get XP (Experience Points). Leveling up makes you jump higher or run faster.
- **Beginner Goal:** Walk into a floating cube (representing a bug), the cube disappears, and a number on your screen goes up by 1.
- **Advanced Goal:** Spending those points on a menu screen to upgrade your "Agility" or "Stealth" stats.

---

## 3. How We'll Build It in Godot (Training Wheels)

Godot is like playing with digital Legos. You build small pieces (called "Nodes") and snap them together into bigger pieces (called "Scenes").

Here are the main Lego pieces we need:

1. **The Player Scene (`Player.tscn`):**
   - This is YOU. It holds the 3D model, the camera (so you can see), and the code that listens to your keyboard/controller.

2. **The World Scene (`Main.tscn`):**
   - This is the neighborhood. It holds the ground, the houses, the trees, and the light from the sun. We'll drop our Player Scene inside this World Scene.

3. **The Game Manager (`GameManager.gd`):**
   - This is the invisible referee. It runs in the background at all times. It keeps track of who is connected, what the score is, and who owns what territory.

---

## 4. Step-by-Step Plan for Beginners

If you feel overwhelmed, stick to this order. Don't worry about step 3 until step 1 is done!

**Phase 1: Single Player Basics**
- [ ] Make a basic floor in Godot.
- [ ] Make a player character that can run and jump.
- [ ] Move the camera so it looks like you are looking through the cat's eyes (or right behind the cat).

**Phase 2: Interactions**
- [ ] Add a "Collectible" item to the world (like a treat). When the player touches it, print "Yum!" to the screen.
- [ ] Add a UI (User Interface) text label that counts how many treats you've eaten.

**Phase 3: Multiplayer (The tricky part!)**
- [ ] Tell Godot to open a simple server.
- [ ] Allow a second window of the game to connect to that server.
- [ ] See the other player's character running around on your screen.

---

**Remember:** Game development is just solving one tiny problem at a time. If something breaks, that's completely normal! We'll fix it together.