# Limbo L4D2 Contextual Hints

This is a separate Garry's Mod addon. Enable or disable **Limbo L4D2 Contextual Hints** independently of the Limbo L4D2 HUD.

## Install
1. Place this entire folder in `garrysmod/addons/`.
2. Keep the Game Instructor Framework's original asset folders inside this addon:
   - `materials/gi_icons/`
   - `materials/gi_arrow/`
   - `sound/gi_sounds/`
3. Restart the game/server after enabling it.

The Lua integration is included in this folder. The original framework archive is retained in the repository root for its binary material and sound assets. The asset folders still need to be copied from that archive into this addon before the hints can display correctly.

## Hints
- HELP marker for a downed teammate, using their Z-City appearance name (`PlayerName`) and the bulb icon.
- PICK UP marker for nearby dropped weapons, preferring a gun/weapon/pistol icon when that icon exists in the framework assets.
- E TO OPEN marker for nearby unlocked, closed doors.
- Markers follow their target entities, use larger icons and text, and are spaced apart when close together.
- Maximum display ranges: 1,600 units for downed teammates, 1,000 for dropped weapons, and 450 for doors.
- Uses the framework icon named `bulb` when present, otherwise falls back to the first available icon.

Server console: `limbo_l4d2_gi_status`

This addon has not yet been runtime-tested in Garry's Mod. The HUD addon is separate and is not modified by this addon.
