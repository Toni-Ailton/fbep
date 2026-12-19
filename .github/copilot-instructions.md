# Project instructions

## LÖVE runtime checks

- On this Windows setup, LÖVE is installed at `D:\Programme\Love2D\love.exe`. The local `../.vscode/launch.json` uses this path, but `.vscode/` is gitignored and may not exist in another checkout.
- For a runtime check, inspect `runtimeExecutable` in the launch configuration when available and invoke that executable directly. The fact that `love` is not on `PATH` alone does not mean LÖVE is unavailable.
- If the executable cannot be found or launched, report that specific failure. Distinguish executable discovery from limitations running or interacting with the graphical application.

## Agreed design decisions

These are decisions from the available project chats (November 2026). Check the current code before changing or assuming an implementation still follows them.

- Use **Club** for a team and **Player** for an individual footballer. Static player attributes live in `../src/game/playerdata.lua`, keyed by strength; each club stores mutable counts in `playersByStrength`, not individual player objects.
- The game starts with four club slots. The menu supplies setup through a callback; it does not mutate `GameState` directly. `controller` (`human` or `ai`) is the only setup choice currently needed. The game flow is `move` then `action`, then the next club's turn. The `GameManager` owns phase transitions; a phase signals when it is complete.
- Board data and board behavior are separate under `../src/game/board/`. Board positions use Lua's one-based array indices, with the start at position 1, and movement wraps around the board. Board squares refer to match/event catalog entries by ID rather than duplicating their data.
- The match catalog has 18 league matches, plus separate DFB Cup and Euro Cup groups. Match IDs are unique across groups. League matches have opponent, stadium, strength, and income; DFB Cup matches have opponent, `homeaway`, strength, and income; Euro Cup matches have opponent, strength, and income.
- Confirmed match rules: a league match is away when movement passes its square and home when movement lands on it. The team with higher strength wins; a league win awards 2 points and a draw awards 1. Home league matches pay full income on a win, half on a draw, and none on a loss; away matches pay no income.
- A club's team strength is the sum of the strengths of all its players, using its `playersByStrength` counts. A held card's strength modifier applies once, only when its trigger fires for a match; include it in that match's strength calculation before decrementing `remainingResolutions` and discarding the card if it reaches zero. The modifier is not persistent and does not change the club's players or base strength. `temporaryRemovePlayer` uses `matches` for the configured duration; league matches subtract that player strength and consume one remaining match without changing `playersByStrength`. Separate opponent-strength modifiers are not needed for now; represent relevant effects as a temporary modifier to the current club's match strength.
- Cup opponents are drawn from the corresponding card deck. Losing a DFB or Euro Cup match permanently sets that club's respective cup flag to `false`; qualifying pays that match's income. In the DFB Cup, a draw advances the club at home and eliminates it away. In the Euro Cup, a draw provisionally advances the club; a tie-breaker is still to be designed.
- For Euro Cup draws, use the champion match when no other club has more league points than the current club; otherwise use the UEFA match. This means a points tie for first also selects the champion match. Held-card triggers resolve automatically during match resolution, before calculating the outcome.
- Event definitions are data-driven: `money`, `playerWages`, `removePlayer`, `temporaryRemovePlayer`, `strength`, `buyPlayerOption`, `addFreePlayer`, `addIncomeIfEuroCup`, or `empty`. `buyPlayerOption` is an optional purchase resolved through `GameManager:buyPlayer`; `addFreePlayer` adds a configured player without payment; `addIncomeIfEuroCup` adds income only while the club remains in the Euro Cup. `empty` performs no state change. Match-related event types include `league_home`, `league_away`, and `league_any`; money events are usually immediate but may also be match-triggered.
- Match-triggered money effects may use `applyWhen = "incomeEarned"` to apply only when the match awards positive income. Their effect is deferred until the match outcome and income are known.
- Card `resolution` and `trigger` belong to an option. Cards may resolve immediately or be held for a trigger, optionally. Held-card state tracks `remainingResolutions`. A good-event response to a bad event targets its kind (`yellow` or `red`), not an individual event ID; `respondsToBadEvent` means the bad event is neutralized. Present the bad event before offering that response.
- Card trigger values currently use `league_home`, `league_away`, and `league_any` for league matches, plus the match-group name `euroCup`. When an event definition has `matchType`, it further restricts the match contexts where its effect can resolve.
- All card triggers and related player choices are handled during the `MovePhase`. Held-card match triggers resolve automatically and synchronously as part of `GameManager:resolveMatch`, before calculating the match outcome; matches never require player input. The only input waits are for the optional action on the designated good event and for offering neutralization of yellow/red events, after first presenting the bad event. The `ActionPhase` is exclusively for buying and selling players.

## Current development values and open points

- Current values in `../src/game/playerdata.lua` are strengths 1–5, buy values 100–500 in increments of 100, and sell values 50–250 in increments of 50. `../src/game/gamestate.lua` currently starts a club with 1,000,000 money, position 1, cup flags set to true, and player counts `{ [1]=1, [2]=4, [3]=3, [4]=2, [5]=1 }`.
- The board and match records still contain dummy catalog data; for example, `../src/game/board/boarddata.lua` has only eight squares and match income is zero. Those values are implementation defaults, while the match behavior listed above is confirmed.
- A historical square-type list used `goodevent`, while current board data uses `blueball`. Verify the intended name/meaning before extending this behavior.
- Historical notes used other card-trigger names; the current contract is the values stored in each option's `trigger` field.
- Special-event resolution, card presentation/interrupt handling, and automatic phase progression remain incomplete. Do not treat these gaps as defects to fix unless the user asks to continue that implementation.

## Working style

- The user values incremental changes they can understand. Keep changes reviewable, but group tightly related edits into a small end-to-end slice rather than splitting every mechanical step. Give a brief plan and explain important decisions; pause for user input on consequential or ambiguous design choices. Verify the behavior introduced by each slice.
- When a durable, explicitly agreed design decision, parameter, or workflow preference arises, update this file if it will help future work. Keep it concise, distinguish confirmed decisions from defaults/open points, and omit tentative ideas or temporary task details.
- When relevant code conflicts with a documented decision, explicitly flag the discrepancy and distinguish an apparent bug, unfinished placeholder, or unresolved design question. Do not silently change gameplay behavior to make code match the document.
