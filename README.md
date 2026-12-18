# Exploring Wumpus World

A Java version of the classic Wumpus World puzzle. An agent explores a dark cave, avoids pits and the Wumpus, and uses logic to find the gold.

![Wumpus World demo](wumpus-demo.gif)

## The world

- The cave is a 10×10 grid. The agent starts in the bottom-left corner.
- The cave holds some **pits**, one **Wumpus** and one pile of **gold**.
- The agent can't see hazards. It can only sense its own cell:
  - **Breeze:** a pit is in a neighbouring cell.
  - **Stench:** the Wumpus is in a neighbouring cell.
- The agent can move up, down, left or right, and it has **one arrow**.

## How the agent thinks

The agent is a **knowledge-based agent**. It never guesses. It only moves into a cell it can *prove* is safe.

**1. Sense (percepts)**
On each cell, the agent reads its **percepts**: breeze, stench, both or nothing.

**2. Remember (knowledge base)**
It records each neighbouring cell in its **knowledge base** as *safe*, *unknown* or *dangerous*, once for pits and once for the Wumpus.

**3. Reason (inference)**
It applies **propositional logic** rules to what it knows:

- *No breeze here, so no neighbour has a pit.*
- *No stench here, so no neighbour has the Wumpus.*

It checks these rules with an **entailment** test, asking: "Does what I know *force* this cell to be safe?" Only a yes marks the cell safe.

It also works by **elimination**: if a breeze or stench cell has only one neighbour that isn't proven safe, the pit or Wumpus *must* be in that cell.

**4. Act**
- **Explore:** move to a neighbouring cell that is proven safe from both pits and the Wumpus and hasn't been visited yet.
- **Backtrack:** if there is no such cell, step back to the previous cell and try again from there. This works like a **depth-first search** limited to safe cells.
- **Shoot:** if the agent has proven exactly where the Wumpus is and is standing next to it, it fires its arrow. The Wumpus dies, its stench disappears, and those cells can be explored again.

**5. Stop**
The game ends when the agent reaches the gold, or when no safe move is left.

## Project layout

| File | What it does |
|---|---|
| `src/gamePackage/Main.java` | Starts the game. |
| `src/gamePackage/Game.java` | Builds the world and holds the agent's logic: knowledge base, inference and move choice. |
| `src/gamePackage/GameGraphics.java` | Runs the game loop and draws the board. |
| `src/gamePackage/GameSettings.java` | Board size, start cell, gold position and arrow count. |
| `src/gamePackage/Position.java` | A row/column cell on the grid. |
| `src/asset/` | Loads and resizes images. |
| `res/Images/` | Images for the agent, pits, Wumpus, gold, breeze and stench. |

## How to run

This is an Eclipse Java project.

1. Open the folder in Eclipse with **File → Import → Existing Projects into Workspace**.
2. Run `gamePackage.Main`. The `res` folder is already on the classpath, so the images load on their own.
