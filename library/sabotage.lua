---@meta

--[[
    Sabotage points: places where the player puts explosives.
]]
---@class Sabotage
Sabotage = {}

--[[
    Makes the point ready to explode.
]]
---@param sabotagePt Handle
function Sabotage.Arm(sabotagePt)
end

--[[
    Blows the sabotage point up.
]]
---@param sabotagePt Handle
function Sabotage.Detonate(sabotagePt)
end

--[[
    Makes the point not ready to explode.
]]
---@param sabotagePt Handle
function Sabotage.Disarm(sabotagePt)
end

--[[
    Returns true if the point is ready to explode.
]]
---@param sabotagePt Handle
---@return boolean
function Sabotage.IsArmed(sabotagePt)
end

--[[
    Returns true if explosives are on the point.
]]
---@param sabotagePt Handle
---@return boolean
function Sabotage.IsSet(sabotagePt)
end

--[[
    DOES NOTHING in the released game.

    Was meant to call your function when explosives are put on the point.
]]
---@deprecated
---@param sabotagePt Handle
---@param callback string # the function to call, as "Module.Function"
---@param self? table # given to your function as its first value
function Sabotage.OnSet(sabotagePt, callback, self)
end

--[[
    Puts explosives on the point.
]]
---@param sabotagePt Handle
---@param armed? boolean
function Sabotage.Set(sabotagePt, armed)
end

--[[
    Removes the explosives from the point.
]]
---@param sabotagePt Handle
function Sabotage.UnSet(sabotagePt)
end
