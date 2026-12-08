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

## Icon names
The framework strips the `.png` extension when loading icons, so the expected files are:
- `help.png`: helping a downed teammate
- `door.png`: doors
- `pistol.png`: weapons
- `ammo.png`: ammunition
- `health_small.png`: pills, needles, and similar small health items
- `health_large.png`: medkits and major health items
- `flashlight.png`: flashlights
- `grenade.png`: grenades and explosives
- `molotov.png`: molotovs
- `skull.png`: brief death notifications
- `press.png`: usable buttons

## Hint behavior
- Downed teammate, door, button, and pickup hints persist while their target remains relevant and in range.
- Death notifications use the skull icon and disappear after 3 seconds.
- Pickup markers follow their item. Downed-player and door markers follow their target.
- Maximum display ranges: 1,600 units for downed teammates, 1,000 for pickups, and 450 for doors/buttons.
- Teammate names use the Z-City appearance name when available.

Server console: `limbo_l4d2_gi_status`

## Chudmorse compatibility

Pickup detection includes Chudmorse's Z-City classes, including `ammo_base`, `ent_hg_grenade*`, `ent_hg_molotov`, `hg_flashlight`, and its `weapon_*` firearms and medicine. The medicine mapping recognizes items such as `weapon_adrenaline`, `weapon_needle`, `weapon_painkillers`, `weapon_bandage_sh`, `weapon_medkit_sh`, and `weapon_bloodbag`.

This addon has not yet been runtime-tested in Garry's Mod. The HUD addon is separate and is not modified by this addon.
