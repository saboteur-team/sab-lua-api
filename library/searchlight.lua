---@meta

--[[
    Searchlights on towers and vehicles.
]]
---@class Searchlight
Searchlight = {}

--[[
    Turns the light of a searchlight on or off.

    Example (DestructionSequence.lua):
    ```lua
    Searchlight.EnableLights(Handle(tCommandParameters[1]), tCommandParameters[2], tCommandParameters[3])
    ```
]]
---@param searchlight Handle
---@param seat string
---@param enable boolean
function Searchlight.EnableLights(searchlight, seat, enable)
end

--[[
    Makes the searchlight in a seat (for example "PILOT") follow a target. nil lets it go.

    Example (Checkpoint.lua):
    ```lua
    Searchlight.SetTarget(hLight, "PILOT", a_hTarget)
    ```
]]
---@param searchlight Handle
---@param seat string
---@param target? Handle
function Searchlight.SetTarget(searchlight, seat, target)
end
