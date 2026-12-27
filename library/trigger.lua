---@meta

--[[
    Trigger regions: areas in the world that notice who enters and leaves.
]]
---@class Trigger
Trigger = {}

--[[
    Calls your function when someone who fits the filter (see Filter.New) enters or leaves. eventType is one of the cTRIGGEREVENT_ values.
]]
---@param trigger Handle|string
---@param filter integer
---@param callback string # the function to call, as "Module.Function"
---@param self? table # given to your function as its first value
---@param data? table # a list; its values are given to your function at the end
---@param eventType? TriggerEventType|boolean # one of the cTRIGGEREVENT_ values
---@param persistent? boolean
function Trigger.AddFilter(trigger, filter, callback, self, data, eventType, persistent)
end

--[[
    Keeps alarm soldiers from spawning in the region.

    Example (NoEscSpawnZone.lua):
    ```lua
    Trigger.AddNoEscSpawnZone(a_hController)
    ```
]]
---@param trigger Handle
function Trigger.AddNoEscSpawnZone(trigger)
end

--[[
    Uses the region as a road block in an alarm.

    Example (RoadBlockZone.lua):
    ```lua
    Trigger.AddRoadBlock(a_hTrigger)
    ```
]]
---@param trigger Handle
function Trigger.AddRoadBlock(trigger)
end

--[[
    Removes one callback, by the number WaitFor returned.

    Example (SabTaskObjective.lua):
    ```lua
    Trigger.ClearCallback(tTriggerInfo.TriggerHandle, tTriggerInfo.TriggerID)
    ```
]]
---@param trigger Handle|string
---@param id integer
function Trigger.ClearCallback(trigger, id)
end

--[[
    Makes the region a café.

    Example (CafeRegion.lua):
    ```lua
    Trigger.CreateCafe(a_hTrigger)
    ```
]]
---@param trigger Handle
function Trigger.CreateCafe(trigger)
end

--[[
    Makes the region a zone in which objects are removed.

    Example (DeleteZone.lua):
    ```lua
    Trigger.CreateDeleteZone(a_hController)
    ```
]]
---@param trigger Handle
function Trigger.CreateDeleteZone(trigger)
end

--[[
    Makes the region a zone where people fight back.
]]
---@param trigger Handle
function Trigger.CreateFightBackZone(trigger)
end

--[[
    Makes the region a zone where the player is attacked.

    Example (HostileZone.lua):
    ```lua
    Trigger.CreateHostileZone(a_hController)
    ```
]]
---@param trigger Handle
function Trigger.CreateHostileZone(trigger)
end

--[[
    Makes the region a no-fly zone.

    Example (NoFlyZone.lua):
    ```lua
    Trigger.CreateNoFlyZone(a_hController)
    ```
]]
---@param trigger Handle
function Trigger.CreateNoFlyZone(trigger)
end

--[[
    Makes the region a red zone.

    Example (RedZone.lua):
    ```lua
    Trigger.CreateRedZone(a_hController)
    ```
]]
---@param trigger Handle
function Trigger.CreateRedZone(trigger)
end

--[[
    Makes the region a restricted area. onFoot and inVehicle: whether it counts for people on foot and in vehicles (both true by default). The meaning of value is unknown.

    Example (RestrictedAreaVeh.lua):
    ```lua
    Trigger.CreateRestrictedArea(a_hController, 0, false, true)
    ```
]]
---@param trigger Handle
---@param value? integer
---@param onFoot? boolean
---@param inVehicle? boolean
function Trigger.CreateRestrictedArea(trigger, value, onFoot, inVehicle)
end

--[[
    Makes the region a zone where the player is suspicious.

    Example (SuspicionZoneVeh.lua):
    ```lua
    Trigger.CreateSuspicionZone(a_hController, false, true)
    ```
]]
---@param trigger Handle
---@param onFoot? boolean
---@param inVehicle? boolean
function Trigger.CreateSuspicionZone(trigger, onFoot, inVehicle)
end

--[[
    Makes the region a border of the world.

    Example (WorldBorder.lua):
    ```lua
    Trigger.CreateWorldBorderZone(a_hTrigger)
    ```
]]
---@param trigger Handle
function Trigger.CreateWorldBorderZone(trigger)
end

--[[
    Stops waiting for someone, set with WaitFor.

    Example (SOE_1_Mission_7.lua):
    ```lua
    Trigger.DoNotWaitFor(self.sGoodWayIn, Util.GetHandleByName("Saboteur"))
    ```
]]
---@param trigger Handle|string
---@param who Handle
function Trigger.DoNotWaitFor(trigger, who)
end

--[[
    Turns a trigger region on or off.

    Example (AmbientRubberStamp.lua):
    ```lua
    Trigger.Enable("Missions\\freeplay\\ambient\\cb\\PT_ChamCompTrig", false)
    ```
]]
---@param trigger Handle|string
---@param enable boolean
function Trigger.Enable(trigger, enable)
end

--[[
    Returns a list of all characters inside the region, or only those who fit the filter.

    Example (Bunker.lua):
    ```lua
    local tSoldiersInsideDoorTrigger = Trigger.GetAllWithin(self.hDoorTrigger, hFilter)
    ```
]]
---@param trigger Handle
---@param filter? integer
---@return table?
function Trigger.GetAllWithin(trigger, filter)
end

--[[
    Returns true if the position is inside the region.

    Example (P3FP_Hit.lua):
    ```lua
    bWithinArea = Trigger.IsPointWithin(hTrig, x, y, z)
    ```
]]
---@param trigger Handle
---@param x number # position
---@param y number # position (height)
---@param z number # position
---@return boolean
function Trigger.IsPointWithin(trigger, x, y, z)
end

--[[
    Removes a filter added with AddFilter.
]]
---@param trigger Handle|string
---@param filter integer
function Trigger.RemoveFilter(trigger, filter)
end

--[[
    Allows alarm soldiers to spawn in the region again.

    Example (NoEscSpawnZone.lua):
    ```lua
    Trigger.RemoveNoEscSpawnZone(a_hController)
    ```
]]
---@param trigger Handle
function Trigger.RemoveNoEscSpawnZone(trigger)
end

--[[
    Removes a road block.

    Example (RoadBlockZone.lua):
    ```lua
    Trigger.RemoveRoadBlock(a_hTrigger)
    ```
]]
---@param trigger Handle
function Trigger.RemoveRoadBlock(trigger)
end

--[[
    Sets whether the zone counts for people in vehicles.

    Example (SOE_Zeppelin.lua):
    ```lua
    Trigger.SetAllowInVeh(hTrigger, true)
    ```
]]
---@param trigger Handle|string
---@param enable boolean
function Trigger.SetAllowInVeh(trigger, enable)
end

--[[
    Sets whether the zone counts for people on foot.

    Example (SOE_Zeppelin.lua):
    ```lua
    Trigger.SetAllowOnFoot(hTrigger, false)
    ```
]]
---@param trigger Handle|string
---@param enable boolean
function Trigger.SetAllowOnFoot(trigger, enable)
end

--[[
    Calls your function when someone enters or leaves the region. who is a handle or a list of up to four. eventType is one of the cTRIGGEREVENT_ values, or true for entering and false for leaving; entering is the default. persistent: keep waiting after the first time. Returns a number for ClearCallback.

    Example (P1FP_Carbomb.lua):
    ```lua
    Trigger.WaitFor(self.sTrigSantos, self.hSab, "P1FP_Carbomb.HideSantos", self, {true}, cTRIGGEREVENT_ONEXIT)
    ```
]]
---@param trigger Handle|string
---@param who Handle|table # a handle or a list of up to four
---@param callback string # the function to call, as "Module.Function"
---@param self? table # given to your function as its first value
---@param data? table # a list; its values are given to your function at the end
---@param eventType? TriggerEventType|boolean # one of the cTRIGGEREVENT_ values, or true for entering and false for leaving; entering is the default
---@param persistent? boolean # keep waiting after the first time
---@return integer
function Trigger.WaitFor(trigger, who, callback, self, data, eventType, persistent)
end
