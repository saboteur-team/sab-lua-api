---@meta

--[[
    What characters see.
]]
---@class Sensory
Sensory = {}

--[[
    Makes the actor look at an object or a position (x, y, z). time: for how long. percent: how strongly it turns the head.
]]
---@param actor Handle
---@param target Handle
---@param time? number # for how long
---@param percent? number # how strongly it turns the head
---@overload fun(actor: Handle, x: number, y: number, z: number, time?: number, percent?: number)
function Sensory.AddTrackObject(actor, target, time, percent)
end

--[[
    Returns true if the actor sees the target.

    Example (Act_1_GetCaught.lua):
    ```lua
    Sensory.CanSee(self.hDierker, Handle("Missions\\act_1\\getcaught\\main\\VittoreCar"))
    ```
]]
---@param actor Handle
---@param target Handle
---@return boolean
function Sensory.CanSee(actor, target)
end

--[[
    Makes the actor stop looking at what AddTrackObject set.
]]
---@param actor Handle
function Sensory.ClearAllTrackObjects(actor)
end

--[[
    Returns a list of all characters who see this actor.

    Example (SoldierState_Combat.lua):
    ```lua
    local tCanSeeSoldier = Sensory.GetAllCanSee(self.hController)
    ```
]]
---@param actor Handle
---@return table?
function Sensory.GetAllCanSee(actor)
end

--[[
    Returns the closest enemy the actor sees.

    Example (SoldierState_PaperCheckLeader.lua):
    ```lua
    local hClosestNazi = Sensory.GetClosestVisibleEnemy(Util.GetHandleByName("Saboteur"))
    ```
]]
---@param actor Handle
---@return Handle?
function Sensory.GetClosestVisibleEnemy(actor)
end

--[[
    Returns a list of the enemies the actor sees.

    Example (MgrHarasser.lua):
    ```lua
    local tVisibleEnemies = Sensory.GetVisibleEnemyList(self.uHarasser)
    ```
]]
---@param actor Handle
---@return table?
function Sensory.GetVisibleEnemyList(actor)
end

--[[
    Returns a list of the friends the actor sees.

    Example (MgrHarasser.lua):
    ```lua
    local tVisibleFriendlies = Sensory.GetVisibleFriendList(self.uHarasser)
    ```
]]
---@param actor Handle
---@return table?
function Sensory.GetVisibleFriendList(actor)
end

--[[
    Returns true if nothing blocks the view between two actors.

    Example (P1FP_Traitor.lua):
    ```lua
    Sensory.HaveLOS(self.hSab, self.hGeneral)
    ```
]]
---@param actorA Handle
---@param actorB Handle
---@return boolean
function Sensory.HaveLOS(actorA, actorB)
end
