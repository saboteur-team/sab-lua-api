---@meta

--[[
    Zones: the areas that switch between occupied (black and white) and free (color).
]]
---@class Zone
Zone = {}

--[[
    Turns a zone on or off. transition is one of the cENT_ values.

    Example (CFP_DockDestroy.lua):
    ```lua
    Zone.Enable("WtF_Zones\\global\\FP_LeHavre", true, cENT_IMMEDIATE)
    ```
]]
---@param zone Handle|string
---@param enable boolean
---@param transition ZoneTransition # one of the cENT_ values
function Zone.Enable(zone, enable, transition)
end

--[[
    Changes the state of a zone. state is one of the cZONESTATE_ values, transition one of the cENT_ values. waitForTransition: show the colour change of the area (only for high will to fight).

    Example (SabTaskObjectiveEmpty.lua):
    ```lua
    Zone.SwitchState(tConfig.WTFZone, cZONESTATE_HIGHWTF, cENT_IMMEDIATE, true, "SabTaskObjectiveEmpty.CompleteEmptyTask", self, {})
    ```
]]
---@param zone Handle|string
---@param state ZoneState # one of the cZONESTATE_ values
---@param transition ZoneTransition
---@param waitForTransition? boolean # show the colour change of the area (only for high will to fight)
---@param callback? string # the function to call, as "Module.Function"
---@param self? table # given to your function as its first value
---@param data? table # a list; its values are given to your function at the end
function Zone.SwitchState(zone, state, transition, waitForTransition, callback, self, data)
end
