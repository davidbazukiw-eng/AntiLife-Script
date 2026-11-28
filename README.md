# AntHaxx — Script Analysis

> **Status:** Leaked third-party executor script (not authored or endorsed here).
> Target: Roblox *Ant Life*, PlaceId `2628115891`.
> Factual description of what the code does.

---

## Overview

A client-side cheat menu injected via a Roblox script executor. It hooks game
remotes and manipulates the local character to gain unfair advantages in a
live multiplayer game.

**Execution model:** client-side only. Relies on executor APIs
(`getrawmetatable`, `newcclosure`, `fireproximityprompt`, `CoreGui` injection,
`setreadonly`) to run outside Roblox's sandbox.

---

## Loader Behavior

- Blocks until `game:IsLoaded()`
- Validates `PlaceId` and a whitelist of `PlaceVersion` values (kicks on mismatch)
- Requires a Y/N confirmation; halts until the player is in the spawn menu
- Spawns an on-screen touch control layer on mobile devices (Z/X/C/V + WASD)

---

## Feature Breakdown

### Combat
- **KillAura** — scans for nearby characters (optionally hitbox-only in
  "legit mode"), auto-bites with selectable light / heavy / charge-heavy modes
- **Always Heavy Bite** — hooks `__namecall` to rewrite the bite-type argument
  before it reaches the server
- **Hitbox Expander** — inflates the local bite hitbox
- **BurryAura** — fires the `Dig` remote under nearby larvae
- **StareAura** — snaps character rotation toward a target

### Movement / Exploits
- Speed changer, Fly (`BodyVelocity` + `BodyGyro`), freecam
- C + click teleport, infinite jump, fly-jump, jump-as-queen
- Noclip, water noclip
- "Jesus" — raycast-based water-surface walking
- Anti-void platform, infinite camera zoom

### Farming / Automation
- **Autofarm** — targets beetle larvae or players, with per-colony ignore
  filters (carp / fire / YCA / spiders / brood mothers / queens / ants / larvae)
- **Infinite hunger/thirst** — auto-bites corpse larvae when stats drop
- Auto-eat, auto-drink, auto-trophallaxis
- **Instant troph eat** — sets `ProximityPrompt.HoldDuration = 0` on other
  players' carriers, then fires them
- Auto-spawn, including "spawn if no queen" colony checks

### Visual
- **ESP** — `BoxHandleAdornment` boxes + name billboards for colonies, spiders,
  brood mothers, and beetle larvae
- Corpse removal, highlight suppression, username hiding
- Chat color-coding by colony; optional enemy bubble chats

---

## Anticheat Interactions

| Technique | Implementation |
|---|---|
| Remote neutralization | Destroys `RbxCharacterS0unds`, `SprInt`, `Rest`, and the `HandIer` spawn remote |
| Ban-trigger avoidance | Raycasts below the player; suppresses biting for 0.2s while "underground" and shows a warning overlay |
| Spawn-lock removal | Clones the spawn pad and deletes its control script |
| Anti-AFK | `VirtualUser:ClickButton2` on `Idled` |
| Mod detection | Kicks the user if a group member with rank > 100 joins (`LeaveOnModJoin`) |

---

## Risk Notes

- The script's own header states that using it will result in a ban regardless.
- **It is leaked code.**
