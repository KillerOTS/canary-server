# Threat

Threat is a world difficulty level that each player chooses for themselves, from 0 to 10.
It changes only four numbers for every monster that player fights, bosses included: HP, damage, experience and
loot. Monster spells, AI and looks never change. Threat 0 is unmodified Tibia.

## Design

A monster is shared by every player near it, so Threat is applied when damage, experience and loot are
calculated, never stored on the monster:

- Monster HP x M: damage a player (or the player's summon) deals to a monster is divided by M.
- Monster damage x M: damage a monster deals to a player is multiplied by M.
- Experience x M: experience from a monster kill is multiplied by the receiving player's M.
- Loot: extra loot rolls of (loot multiplier - 1); the loot multiplier grows slower than M.
  Reward bosses get the same extra rolls per participant in the reward chest.

Each damage component (primary and secondary) is scaled separately, and a scaled hit never drops below 1.

In a party, the highest chosen Threat in the party is in effect for every member, for damage dealt, damage
received, experience and loot. Threat stacks with the Hazard system.

## Values

| Level | M (HP, damage, experience) | Loot multiplier |
| --- | --- | --- |
| 0 | 1.00 | 1.00 |
| 1 | 1.10 | 1.05 |
| 2 | 1.20 | 1.10 |
| 3 | 1.35 | 1.16 |
| 4 | 1.50 | 1.22 |
| 5 | 1.75 | 1.32 |
| 6 | 2.00 | 1.41 |
| 7 | 2.40 | 1.55 |
| 8 | 2.90 | 1.70 |
| 9 | 3.50 | 1.87 |
| 10 | 4.25 | 2.06 |

The tables live in `src/creatures/players/player.cpp` (`threatMultipliers`, `threatLootMultipliers`).

## Code

- Damage: `Game::applyThreatSystemDamage` in `src/game/game.cpp`, called from `Game::combatChangeHealth`
  just before the Hazard system; scaling in `Player::applyThreatToDamage`.
- Experience: `Player::addExperience`, after the Hazard bonus.
- Loot: `data/scripts/eventcallbacks/monster/ondroploot_threat.lua` and `data/scripts/systems/reward_chest.lua`.
- Lua API: `player:getThreatLevel()`, `player:setThreatLevel(level)`, `player:getEffectiveThreatLevel()`,
  `Game.getThreatMultiplier(level)`, `Game.getThreatLootMultiplier(level)`; helpers in
  `data/libs/systems/threat.lua`.

## Data

- The chosen level is player storage `STORAGEVALUE_THREAT_LEVEL` (112560), read by combat on every hit.
- The highest unlocked level is player KV `threat.unlocked`. Both default to 0.
- Players change Threat only in a protection zone, out of combat, with a 60-second cooldown.

## Commands

- `!threat` shows the chosen, unlocked and party level.
- `!threat <level>` sets the chosen level.
- `/threat <player>, <level>` (gamemaster) sets the highest unlocked level, until Threat Trials exist.

## Not covered yet

- Mana drain (`combatChangeMana`) is not scaled.
- Threat Trials (unlocking levels through progress).
