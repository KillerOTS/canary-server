---
name: killerots-server
description: Build, restart, configure and update the KillerOTS Canary server on the owner's Windows machine, edit its database safely, and keep it compatible with the 15.32 OTClient. Use for any server build, restart, config.lua change, DB edit, upstream merge or client-version question in D:\KillerOTS.
---

# KillerOTS server

Canary fork (upstream `opentibiabr/canary`), datapack `data-otservbr-global`, retro-pvp world.
Repos live side by side in `D:\KillerOTS`: `server`, `client` (OTClient Redemption), `login-server`, `map`, `website`, `assets`, `docs`. Local-only helpers and secrets live in `D:\KillerOTS\_local` (never paste their contents into chat).

## Ground rules

- Server work goes on branch `claude/project-thread-bsamtr`; never push to `main` without the owner's explicit permission. No PR unless asked.
- `config.lua` is gitignored and holds the live settings. Mirror new keys with defaults in `config.lua.dist`.
- Restarting the server or editing a character in the DB loses unsaved progress: ask the owner to log out first and wait for the confirmation.
- Never type the owner's passwords or 2FA codes; the GM account needs TOTP the owner enters himself.

## Build

- Run `D:\KillerOTS\_local\build-server.cmd` (VS 18 dev shell, vcpkg `C:\vcpkg`, preset `windows-release`, prints `BUILD_OK`) in the background, logging to `D:\KillerOTS\_local\*.log`.
- Linking fails with `LNK1104` while `canary.exe` runs. Compile first, then stop the server and re-run the script to link.
- Read `docs/building/local-validation.md` before changing build configuration (see `AGENTS.md`). New C++ files must be added to CMake and `vcproj/canary.vcxproj`.

## Run and restart

- Server: `cmd /c "cd /d D:\KillerOTS\server && D:\KillerOTS\server\canary.exe > D:\KillerOTS\_local\canary-run.log 2>&1"` as a background task. Ready when the log shows the server online. Never redirect canary through PowerShell (`.\canary.exe *> log`): the Ctrl+C from stop-server.ps1 kills that pipe and canary dies before it saves houses and the KV store. A clean stop logs "Server saved in".
- Login server (HTTP, port 8088): `Set-Location D:\KillerOTS\login-server; .\login-server.exe *> D:\KillerOTS\_local\login-server-run.log`.
- Restart = stop the server gracefully, then start the same command again. Never just kill the task: the KV store (Threat unlocks, forge options, other `player:kv()` data) is only written on the hourly global save or a clean shutdown, so a kill silently loses it. Use `powershell -NoProfile -File D:\KillerOTS\_local\stop-server.ps1` (sends Ctrl+C, waits for the save), and only if that fails stop the task by its id.
- Ports: login 7271, game 7272; legacy client profiles 11.00 on 7273, 8.60 on 7274.

## Database

- Read `mysqlUser`, `mysqlPass`, `mysqlDatabase` from `config.lua`, write them to a temporary `--defaults-extra-file` in the scratchpad, run `C:\Program Files\MariaDB*\bin\mysql.exe --defaults-extra-file=<cnf> <db> -e "..."`, then delete the cnf.
- Only edit characters that are offline (check `players_online`; a stale row may remain after a stopped server).

## Before opening the server to players

- Set `maxPlayersOnlinePerAccount` back to `1` in `config.lua` (raised to 4 for the owner's testing on 2026-12-30).

## Notable local settings

- `worldType = "retro-pvp"`, `toggleLearnSpells = false`, `maxPlayersOnlinePerAccount = 4` (testing only), `forgeMaxDust = 4600`.
- Forge fusion: `forgeBaseSuccessRate = 65`, `forgeBonusSuccessRate = 20`, `forgeTierLossBase = 50`, `forgeTierLossReduction = 15` (tier-loss chance without / with a core). The 15.32 protocol does not send these, so the client hard-codes the same numbers in `modules/game_forge/game_forge.lua` — change both together.
- Wheel points can be redistributed anywhere in a protection zone (`player_wheel.cpp getOptions`).

## Updating from upstream

- `git fetch https://github.com/opentibiabr/canary main` and merge into the work branch; resolve conflicts keeping local features (threat system, wheel PZ rule, potion vocations, monk spells, forge config). Regenerate the Lua API docs if upstream changed bindings, rebuild, then smoke-test login.

## Client compatibility (15.32)

- Server accepts modern clients only with protocol 1532 (`CLIENT_VERSION`). The OTClient branch `killerots/protocol-1532` (local) implements it, gated by `g_game.getClientVersion() >= 1532`; the client must have version 1532 selected (1525 gives "invalid packet size").
- Client assets for 1532: junction `data/things/1532` -> `data/things/assets-15.40-killerots` (official 15.40 + ours; see client `docs/assets-update.md`). KillerOTS item/outfit ids count down from 65534; never use ids just above the official maximum.
- When changing a server packet, check the matching parser in `client/src/client/protocolgameparse.cpp` / `protocolgamesend.cpp` and rebuild the client with `D:\KillerOTS\_local\build-client.cmd` (close OTClient first). Lua/HTML/CSS module changes only need a client restart.
- Known gaps: portable forge request (0xED now needs a selector byte), bestiary/charms 0xD6/0xD7, Cyclopedia, highscores, prey selector byte, weapon proficiency 0xBB.
