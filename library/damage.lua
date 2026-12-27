---@meta

--[[
    Damage states of destructible objects.
]]
---@class Damage
Damage = {}

--[[
    Returns the damage state of one part group of an object.
]]
---@param object Handle
---@param group string
---@return integer
function Damage.GetDamageState(object, group)
end

--[[
    Sets the damage state of one part group of an object, for example 1 for damaged.

    Example (Act_1_Farm.lua):
    ```lua
    Damage.SetDamageState(hProp, "Canal_Scaffold_Med", 1)
    ```
]]
---@param object Handle
---@param group string
---@param state number
function Damage.SetDamageState(object, group, state)
end
