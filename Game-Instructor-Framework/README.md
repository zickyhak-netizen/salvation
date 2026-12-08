# Game Instructor Framework

Extracted Lua source for the Game Instructor Framework archive stored at the repository root.

## Install layout

Copy the contents of this folder into the Garry's Mod addon root, preserving:
- `lua/autorun/gameinstructor_loader.lua`
- `lua/gameinstructor/gameinstructor_client.lua`
- `lua/gameinstructor/gameinstructor_server.lua`
- `lua/gameinstructor/gameinstructor_icons.lua`
- `lua/gameinstructor/gameinstructor_sounds.lua`

The original archive also contains the framework's icon and sound assets. Keep its `materials/gi_icons/`, `materials/gi_arrow/`, and `sound/gi_sounds/` folders alongside this Lua tree when installing.

The framework API used by Limbo is:
- `CreateGIHint(icon, text, entity, sound)`
- `CreateGIVectorHint(icon, text, vector, sound, uniqueid)`
- `RemoveGIHint(entity)`
- `RemoveGIVectorHint(uniqueid)`

This copy retains the framework's HUD behavior and API, with nil checks and stale-hint cleanup added.
