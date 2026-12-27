---@meta

--[[
    Filters test the labels of actors. Many events accept one, so that they only react to certain people.
]]
---@class Filter
Filter = {}

--[[
    Deletes a filter.

    Example (P1FP_RoofFetch01.lua):
    ```lua
    Filter.Delete(fMatchfilter)
    ```
]]
---@param filter integer
function Filter.Delete(filter)
end

--[[
    Returns true if the actor's labels fit the filter, nil if the filter or the actor doesn't exist.

    Example (P1FP_RoofFetch01.lua):
    ```lua
    Filter.Match(fMatchfilter, hHuman)
    ```
]]
---@param filter integer
---@param actor Handle
---@return boolean?
function Filter.Match(filter, actor)
end

--[[
    Creates a filter from an expression of labels, for example "Player" or "Nazi", and returns its number. Delete it when you don't need it any more.

    Example (Soldier_Internal.lua):
    ```lua
    local hWhistleFilter = Filter.New("Human || ReinforcementPoint")
    ```
]]
---@param expression string
---@return integer?
function Filter.New(expression)
end
