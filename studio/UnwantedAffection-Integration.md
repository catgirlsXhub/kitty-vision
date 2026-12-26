# Unwanted Affection 1.5.0 — Studio integration

This update extends the UA client and Studio server module. The universal loader and other games are unchanged. The repository contains the Kitty Hub client, **not the Roblox place's original AmbushClient, stamina/role server, or throw controller**. Those controllers need the small integrations below for authoritative behavior. Use a test copy of the owned place. Do not replace those controllers with guessed implementations.

## Client menu

- **Assist → Auto inner circle**: independently samples the visible AmbushGame ring during outgoing grabs, incoming grabs and wrestling. Auto Wrestle also enables it.
- **Turbo inner circle**: stronger per-sample correction, smaller dead zone; turning it on enables normal ring assist. Turning normal assist off turns turbo off.
- **Infinite sprint + jump**: preserves the old SprintDrain compatibility path and zeroes explicit numeric jump cost fields if present in the shared Movement config. It restores previous values on disable/unload. Unknown or server-only jump costs require the authoritative server integration.
- **Throw aimlock**: enable the option, then hold T by default while aiming a throw. Prefers the existing locked target or a pinned person in a 26° aim cone; otherwise chooses the player closest to the crosshair. Only living, visible players within 150 studs. Does not auto-throw. Without the native throw bridge, this is camera aiming only; native launch direction is unverified.
- **Players → Person of interest highlight**: select someone on the People tab. The pin follows their respawns; its independently editable color is under Colors. It works even with normal ESP disabled (within the configured ESP distance).
- **Players → Early role reveal (dev)**: requests the actual assigned role only from the server bridge, not guessing from knives, outlines, or proximity.
- Music stays independent of game effects through the existing music-only SoundService/PlayerGui mute. A track outside the music folder/group should have an explicit `Music` tag or `IsMusic` attribute.

Defaults: Right Shift menu, M music, P People, Backspace clear pin, F6 ring, F7 turbo, F8 stamina, T hold throw aim. Change or disable these in Keybinds. The Throw Aimlock toggle and its shortcut are the first two controls in Assist. New automation starts off unless a saved profile was explicitly selected for auto-load.

## Configs

Save current settings to one of five named slots. Load restores settings, colors, keybinds, music and animations; it clears held aim/movement and resynchronizes existing native preferences. Switch off auto-load to start with defaults. Sakura, Minimal and Neon are visual presets; Restore defaults resets settings without deleting saved profiles. Export current copies a JSON configuration into the text field for copying, and Import + apply validates and applies a pasted code. Save the imported configuration if desired.

When the existing client runtime provides local file storage, the menu saves a fixed `KittyHubUA-Configs-v1.json` file. Standard Roblox Studio/LocalScript clients use a local PlayerGui session cache that survives hub reloads, with manual export/import for new sessions. No server data storage or sensitive player/session data is collected by these profiles. Auto-load requires an explicit selection of a saved slot.

## Server controller hooks

The inspected place has Remotes.Roles, a client landing controller and client combat scripts. It contains no KittyUADevSession or original landing and attack server handlers. InputBridge is unrelated to this session. A client update cannot create server-side damage logic.

In the editable Studio project place these three siblings in ServerScriptService.

| Instance | Class | Role |
|---|---|---|
| UnwantedAffectionDevServer | ModuleScript | Server policy and calculation functions |
| UnwantedAffectionSession | ModuleScript | A single shared session returned to every controller |
| UnwantedAffectionStart | Script | Starts the Studio session on Play, even before a controller loads |

Use the matching .lua sources here. Remove any duplicate initialization in the previous integration. Require the shared session from each server controller. Bind only the features actually used at the original calculation sites. Existing private testers should preserve their server-owned allowlist in the shared initializer. Default access is Studio only.

```lua
local dev = require(game.ServerScriptService.UnwantedAffectionSession)
```

At the exact point your existing round controller assigns the real stalker, call `dev.SetStalker(stalkerPlayer)`. On cleanup call `dev.EndRound()`. The bridge sends the role privately via FireClient only to authorized testers who enabled Early role reveal. It also serves a requested snapshot for late joins; it never broadcasts a hidden role.

In the actual stamina cost calculation, pass the existing computed cost through:

```lua
cost = dev.Cost(player, "Jump", cost)
-- or
cost = dev.Cost(player, "Sprint", cost)
```

Do this **before** the native affordability check and deduction, in both the sprint drain calculation and jump action. Preserve other stamina costs, conditions, cooldowns, and server checks. If the game also predicts jump costs on the client, it should use the existing authoritative replicated correction or an explicit compatible Movement config value; don't refill stamina every frame.

## Client controller hooks

Install `UnwantedAffectionNativeClient.lua` as a ModuleScript accessible to the real client controllers. Construct it once with a non-yielding callback that adds the relative input to the original AmbushClient's cursor delta accumulator **before CursorSpeed is applied**. Do not replace the ring scoring or shake animation.

```lua
local assist = require(path.UnwantedAffectionNativeClient)(function(delta)
    -- Use your existing cursor delta accumulator here.
end)
```

Call `assist.SetRingActive(true)` when the original controller starts any ring, including grabbing and being grabbed; call false on every exit/cancel. If the original controller supports a custom virtual cursor, consume deltas in that native path rather than synthesizing OS input. The updated hub can also use its existing input compatibility path if the native bridge is absent and the existing ring locks the mouse.

Call `assist.SetThrowActive(true)` when the original throw controller starts aiming; set it false on launch, cancellation, death, and unequip. At the point the controller calculates its launch aim direction:

```lua
direction = assist.AimDirection(launchOrigin, direction)
```

This returns the original direction unless the hold-key selected target is valid, visible, in range and within a forward cone. The original launch code and server-side checks remain responsible for projectile speed, trajectory, hits, damage, cooldowns and ownership. Call `assist.Destroy()` when tearing down that controller.

## Validation

The profile suite checks schema validation, disabled/duplicate shortcuts, bounded values, atomic rejection of invalid imports, state cleanup, native sync, device/session persistence paths and visual presets. Live Studio testing must also verify profile UI, copy/paste, save/load/reload and persistence on the actual client.

Headless syntax check: `texluac -p unwanted_affection.lua` and each of the two new ModuleScripts. Run `texlua tests/unwanted_affection_spec.lua` (or Lua 5.3+) from the repository root. The harness simulates the ring in all three roles, normal/turbo convergence, inactive/focus guards, stamina restoration, private server role snapshots, authorized stamina costs and native aim direction.

Actual Roblox Studio two-client testing is still required:

1. Start a round, enable ring and initiate a grab; test the other client being grabbed and wrestling. Verify release/round-end, focus loss, UI scaling, and turbo behavior.
2. Test sprint, standing jumps, sprint-jumps, rolls/dodges, disable, respawn and unload; verify actual server stamina values.
3. Assign a stalker but perform no action yet; verify only authorized opt-in tester receives the role, and it clears on round end or departure. Ordinary players must not receive the snapshot.
4. Pin a player; verify the bright outline, labels, respawn, clear, and departure; verify through-wall setting and normal ESP off.
5. Enable throw aim, hold/release the bound key, check target switch, obstructed target, throw cancel, death, and actual projectile path.
6. Verify mute/unmute does not affect sound effects. Verify menu, theme, animation, keybind capture/rebind/reset, unload and reload across resolutions.

No Roblox place was published or live-tested by this repository change.

## 1.5.0 • Server connection and ESP

Assist → Server connection → Retry rediscovers the session and resends current preferences. No bridge means the server has not published the RemoteEvent. No reply means the event exists but has not acknowledged preferences. Restricted means access was denied. Unwired means the matching calculation has not registered. ON confirms server acknowledgement, not a live damage test.

In the landing controller, bind once at initialization and use the function only for the validated landing damage amount.

```lua
local adjustFall = dev.BindFallDamage()
-- Inside the existing landing handler, before applying damage
amount = adjustFall(player, amount)
```

Keep existing fall validation and other damage sources intact. Skip damage reactions for a zero amount. For a server attack box facing along local Z, bind once, then calculate from the original immutable size per attack.

```lua
local adjustBox = dev.BindHitbox()
-- Inside the existing overlap query
local querySize = adjustBox(attacker, baseSize)
```

Use querySize consistently in the box query and matching validation. Preserve depth, distance, cooldown, eligibility and sight checks. Do not resize player body parts. Verify landing vs ordinary damage, an edge target, an out-of-range target and a target behind a wall.

The client follows the Roles event under Remotes. Confirmed roles survive replacement characters until loss or round cleanup. An outline alone is ambiguous. Test fake and real knives together, remove and recreate Roles, remove the visuals folder, destroy a single nameplate, die and respawn. Verify that only one label survives per player. Player ESP off, Only confirmed Stalker, range limits and dead targets intentionally affect visibility. The new update loop respects those choices.
