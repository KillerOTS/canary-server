# Threat

Threat is a world difficulty level that each player chooses for themselves, from 0 to 10.
It changes only four numbers for every monster that player fights: HP, damage, experience and loot.
Monster spells, AI and looks never change. Threat 0 is unmodified Tibia.

## Design

A monster is shared by every player near it, so Threat is applied when damage, experience and loot are
calculated, never stored on the monster:

- Monster HP x M: damage a player deals to a monster is divided by M.
- Monster damage x M: damage a monster deals to a player is multiplied by that player's M.
- Experience x M: experience for a kill is multiplied by the receiving player's M.
- Loot x M: extra loot rolls for the corpse owner's M (x1.75 = one full extra roll plus a 75% chance of another).

In a party, the lowest Threat in the party is used for damage dealt, experience and loot, as the Hazard
system does, so a high-Threat player cannot raise rewards for the whole party.

## Data

- Multipliers: `Threat.multipliers` in `data/libs/systems/threat.lua`.
- Player state is kept in the player KV scope `threat`: `current` (chosen level) and `unlocked` (highest level
  the player may choose). Both default to 0.
- Players change Threat only in a protection zone, out of combat, with a 60-second cooldown.

## Commands

- `!threat` shows the current and highest unlocked level.
- `!threat <level>` sets the current level.
- `/threat <player>, <level>` (gamemaster) sets the highest unlocked level, until Threat Trials exist.

## Status

Stage 1 (levels, commands, login message) is implemented. Damage, HP, experience, loot and party rules are the
next stages; until then the chosen level has no gameplay effect.
