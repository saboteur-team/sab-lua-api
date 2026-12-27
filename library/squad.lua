---@meta

--[[
    Squads: groups that fight together. A squad is always given by its name.
]]
---@class Squad
Squad = {}

--[[
    Adds a fighter to a squad; it leaves its old squad.

    Example (Act_1_BarFight.lua):
    ```lua
    Squad.AddMember("Drivers", Util.GetHandleByName(self.tBigMechs[1]))
    ```
]]
---@param squad string
---@param actor Handle
function Squad.AddMember(squad, actor)
end

--[[
    Adds something the squad has to defend.
]]
---@param squad string
---@param object Handle
---@param priority number
function Squad.AddObjective(squad, object, priority)
end

--[[
    Ends the behaviour set with FollowLeader or DefendObjectives.

    Example (Paris_3_Mission_1.lua):
    ```lua
    Squad.ClearBehavior("GenericNazi")
    ```
]]
---@param squad string
function Squad.ClearBehavior(squad)
end

--[[
    Removes the leader.

    Example (Joe.lua):
    ```lua
    Squad.ClearLeader(sSquadName)
    ```
]]
---@param squad string
function Squad.ClearLeader(squad)
end

--[[
    Removes everything the squad has to defend.

    WARNING: the game does nothing unless a handle is given as the second value, although it does not use it.
]]
---@param squad string
---@param object Handle
function Squad.ClearObjectives(squad, object)
end

--[[
    Creates a squad, if there is none with this name yet.

    Example (Paris_1_Mission_6.lua):
    ```lua
    Squad.Create("P1M6_NaziTankSquad")
    ```
]]
---@param squad string
function Squad.Create(squad)
end

--[[
    Makes the squad defend its objectives. It needs at least one.
]]
---@param squad string
function Squad.DefendObjectives(squad)
end

--[[
    Deletes a squad.

    Example (Paris_1_Mission_6.lua):
    ```lua
    Squad.Delete("P1M6_NaziTankSquad")
    ```
]]
---@param squad string
function Squad.Delete(squad)
end

--[[
    Makes the squad follow its leader.

    Example (Act_3_Mission_5.lua):
    ```lua
    Squad.FollowLeader("Saboteur")
    ```
]]
---@param squad string
function Squad.FollowLeader(squad)
end

--[[
    Removes a fighter from a squad.

    Example (Paris_1_Mission_1_ConnectB.lua):
    ```lua
    Squad.RemoveMember("P1M1c", self.tInfo.hLucDeLuc)
    ```
]]
---@param squad string
---@param actor Handle
function Squad.RemoveMember(squad, actor)
end

--[[
    Removes something the squad has to defend.
]]
---@param squad string
---@param object Handle
function Squad.RemoveObjective(squad, object)
end

--[[
    Sets the squad this one fights against. mutual: the other one fights back as its enemy, too. nil removes the enemy.

    Example (Joe.lua):
    ```lua
    Squad.SetEnemy(sSquadName, "GenericNazi", false)
    ```
]]
---@param squad string
---@param enemy? string
---@param mutual? boolean # the other one fights back as its enemy, too
function Squad.SetEnemy(squad, enemy, mutual)
end

--[[
    Sets the leader. The actor must be a member already.

    Example (Paris_1_Mission_6.lua):
    ```lua
    Squad.SetLeader("P1M6_Nazi", hTankPilot)
    ```
]]
---@param squad string
---@param actor Handle
function Squad.SetLeader(squad, actor)
end

--[[
    Sends the leader along a scripted path. The callback runs at its end.

    Example (SabTaskObjectiveDeliver.lua):
    ```lua
    Squad.SetLeaderPath(NewSquadID, tConfig.sFollowPath)
    ```
]]
---@param squad string
---@param path? string
---@param run? boolean
---@param callback? string # the function to call, as "Module.Function"
---@param self? table # given to your function as its first value
---@param data? table # a list; its values are given to your function at the end
function Squad.SetLeaderPath(squad, path, run, callback, self, data)
end

--[[
    Sends the leader to a position.
]]
---@param squad string
---@param x number # position
---@param y number # position (height)
---@param z number # position
---@param run? boolean
function Squad.SetLeaderPt(squad, x, y, z, run)
end

--[[
    Sets whether the squad shoots to kill.

    Example (Paris_3_Mission_1.lua):
    ```lua
    Squad.SetLethal("GenericNazi", true)
    ```
]]
---@param squad string
---@param lethal? boolean
function Squad.SetLethal(squad, lethal)
end

--[[
    Makes the squad a part of another one, nil removes it from there.

    Example (Paris_1_Mission_6.lua):
    ```lua
    Squad.SetParent("P1M6_NaziTankSquad", "GenericNazi")
    ```
]]
---@param squad string
---@param parent? string
function Squad.SetParent(squad, parent)
end

--[[
    Sets how far from the leader the members may be.

    Example (Paris_1_Mission_6.lua):
    ```lua
    Squad.SetRadius("P1M6_NaziTankSquad", 10)
    ```
]]
---@param squad string
---@param radius number
function Squad.SetRadius(squad, radius)
end
