---@meta

--[[
    Attraction points are places people can use: chairs, doors, levers, ladders, valves.
]]
---@class AttractionPt
AttractionPt = {}

--[[
    Makes the actor leave the sub-points and go back to this point.
]]
---@param attractionPt Handle
---@param actor Handle
function AttractionPt.AbortTo(attractionPt, actor)
end

--[[
    Adds a sub-point to an attraction point that consists of several.
]]
---@param attractionPt Handle
---@param subPt Handle
function AttractionPt.AddSubAttrPt(attractionPt, subPt)
end

--[[
    Creates an attraction point from a blueprint, for example "Generic_Use", at a position with an angle in degrees. The callback receives the new point. anchor: the object it is fixed to.

    Example (MISSION_CFrench.lua):
    ```lua
    AttractionPt.Create("AttractionPt_Boiler", 0, 0, 0, 180, hdoodle)
    ```
]]
---@param blueprint string
---@param x number # position
---@param y number # position (height)
---@param z number # position
---@param angle number # direction in degrees
---@param actor? Handle
---@param self? table # given to your function as its first value
---@param callback? string # the function to call, as "Module.Function"
---@param anchor? Handle # the object it is fixed to
function AttractionPt.Create(blueprint, x, y, z, angle, actor, self, callback, anchor)
end

--[[
    Removes the attraction point.

    Example (SabTaskObjective.lua):
    ```lua
    AttractionPt.Delete(hUsePt)
    ```
]]
---@param attractionPt Handle
function AttractionPt.Delete(attractionPt)
end

--[[
    Turns the alternative versions of the point on or off.
]]
---@param attractionPt Handle
---@param enable boolean
function AttractionPt.EnableAlts(attractionPt, enable)
end

--[[
    Sets whether the point offers itself to people around it.

    Example (AttractionPt_Alarm.lua):
    ```lua
    AttractionPt.EnableBroadcast(self.hController, false)
    ```
]]
---@param attractionPt Handle
---@param enable boolean
function AttractionPt.EnableBroadcast(attractionPt, enable)
end

--[[
    Sets whether the player can use the point.

    Example (Paris_1_Mission_1B.lua):
    ```lua
    AttractionPt.EnableUse(Handle(self.tInfo.sCellDoorLever), bEnable)
    ```
]]
---@param attractionPt Handle
---@param enable boolean
function AttractionPt.EnableUse(attractionPt, enable)
end

--[[
    Finds an attraction point of an object by its name, for example "sit" on a chair. Returns nil if there is none.

    Example (SoldierState_PaperCheckLeader.lua):
    ```lua
    hWalkTarget = AttractionPt.FindPtInObject(hVehicle, "VehiclePaperCheck")
    ```
]]
---@param object Handle
---@param name string
---@return Handle?
function AttractionPt.FindPtInObject(object, name)
end

--[[
    Ends the actor's use of the point at once.

    Example (P1FP_Entourage.lua):
    ```lua
    AttractionPt.FinishNow(hCrochetAttrPt, hCrochet)
    ```
]]
---@param attractionPt Handle
---@param actor? Handle
function AttractionPt.FinishNow(attractionPt, actor)
end

--[[
    Returns the actor that uses the point, or nil.
]]
---@param attractionPt Handle
---@return Handle?
function AttractionPt.GetActor(attractionPt)
end

--[[
    Returns a list of the free attraction points around a position that satisfy a need (one of the cNEED_ values).
]]
---@param x number # position
---@param y number # position (height)
---@param z number # position
---@param radius number
---@param need NeedType
---@return table
function AttractionPt.GetAllByNeed(x, y, z, radius, need)
end

--[[
    Returns the object the point is fixed to, or nil.
]]
---@param attractionPt Handle
---@return Handle?
function AttractionPt.GetParent(attractionPt)
end

--[[
    Returns the attraction point this sub-point belongs to.
]]
---@param attractionPt Handle
---@return Handle
function AttractionPt.GetSuperAttrPt(attractionPt)
end

--[[
    Returns the place where a user has to stand, as a table with the fields x, y and z.
]]
---@param attractionPt Handle
---@return table
function AttractionPt.GetTargetPos(attractionPt)
end

--[[
    Returns true if the point is free. Also takes an object that has attraction points.

    Example (ScriptSequence.lua):
    ```lua
    AttractionPt.IsAvailable(ScriptSequence.CheckForHandle(tCommandParameters[1]))
    ```
]]
---@param attractionPt Handle
---@return boolean
function AttractionPt.IsAvailable(attractionPt)
end

--[[
    Returns true if this actor uses the point.
]]
---@param attractionPt Handle
---@param actor Handle
---@return boolean
function AttractionPt.IsBeingUsedBy(attractionPt, actor)
end

--[[
    Returns true if someone uses the point. Also takes an object that has attraction points.

    Example (P3FP_Hit.lua):
    ```lua
    AttractionPt.IsBeingUsedBySomeone(hMicAttrPt)
    ```
]]
---@param attractionPt Handle
---@return boolean
function AttractionPt.IsBeingUsedBySomeone(attractionPt)
end

--[[
    Returns true if the point offers itself to people around it.
]]
---@param attractionPt Handle
---@return boolean
function AttractionPt.IsBroadcastEnabled(attractionPt)
end

--[[
    Puts the point back into its first state.
]]
---@param attractionPt Handle
function AttractionPt.Restart(attractionPt)
end

--[[
    Replaces one of the point's animations. slot is one of the cATTRPT_ values, for example cATTRPT_ONOUTOFENTER.

    Example (AttractionPt_SuspKiss.lua):
    ```lua
    AttractionPt.SetAnimation(self.hController, cATTRPT_ONOUTOFENTER, "Mel_kiss_to_stop1")
    ```
]]
---@param attractionPt Handle
---@param slot AttractionPtAnimation # one of the cATTRPT_ values, for example cATTRPT_ONOUTOFENTER
---@param animation string
function AttractionPt.SetAnimation(attractionPt, slot, animation)
end

--[[
    Sets the object the point's minigame works on.
]]
---@param attractionPt Handle
---@param target Handle
function AttractionPt.SetMiniGameTarget(attractionPt, target)
end

--[[
    Fixes the point to another object.
]]
---@param attractionPt Handle
---@param parent Handle
function AttractionPt.SetParent(attractionPt, parent)
end

--[[
    Spawns a person inside a spawn closet, from where it walks out.
]]
---@param closet Handle
---@param blueprint string
---@param self? table # given to your function as its first value
---@param callback? string # the function to call, as "Module.Function"
function AttractionPt.SpawnHumanInCloset(closet, blueprint, self, callback)
end

--[[
    Like SpawnHumanInCloset, but the game's own code handles the result. A test function.
]]
---@param closet Handle
---@param blueprint string
function AttractionPt.SpawnHumanInClosetCODECALLBACK(closet, blueprint)
end

--[[
    Lets the actor use a certain sub-point. Returns true if it could be reserved.
]]
---@param attractionPt Handle
---@param leaf Handle
---@param actor Handle
---@return boolean
function AttractionPt.UseLeaf(attractionPt, leaf, actor)
end
