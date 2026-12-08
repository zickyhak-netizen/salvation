-- Standalone Game Instructor Framework loader for Limbo contextual hints.
GIIcons = GIIcons or {}
GISounds = GISounds or {}

if SERVER then
    AddCSLuaFile("gameinstructor/gameinstructor_icons.lua")
    AddCSLuaFile("gameinstructor/gameinstructor_sounds.lua")
    AddCSLuaFile("gameinstructor/gameinstructor_client.lua")
    include("gameinstructor/gameinstructor_server.lua")
    include("gameinstructor/gameinstructor_icons.lua")
    include("gameinstructor/gameinstructor_sounds.lua")
    -- The server must load the icon table too, otherwise server-side hint creation
    -- rejects every icon even though clients can display the materials.
    if AddGIIcons then AddGIIcons() end
    if AddGISounds then AddGISounds() end
else
    include("gameinstructor/gameinstructor_client.lua")
    include("gameinstructor/gameinstructor_icons.lua")
    include("gameinstructor/gameinstructor_sounds.lua")
end
