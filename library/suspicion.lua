---@meta

--[[
    The suspicion of the Nazis and the alarm (escalation) levels 0 to 5.
]]
---@class Suspicion
Suspicion = {}

--[[
    Restores the normal speed of the suspicion meter.

    Example (Paris_1_Mission_1B.lua):
    ```lua
    Suspicion.ClearSpecialCaseFillMultiplier()
    ```
]]
function Suspicion.ClearSpecialCaseFillMultiplier()
end

--[[
    Sets whether an actor can become suspicious.

    Example (ScriptSequence.lua):
    ```lua
    Suspicion.Enable(a_EntitySelf.hController, tFlags.EnableSuspicion)
    ```
]]
---@param actor Handle
---@param enable boolean
function Suspicion.Enable(actor, enable)
end

--[[
    Sets whether there can be an alarm.

    Example (Act_3_Mission_2.lua):
    ```lua
    Suspicion.EnableEscalation(false, true)
    ```
]]
---@param enable? boolean
---@param option? boolean # meaning unknown
function Suspicion.EnableEscalation(enable, option)
end

--[[
    Sets whether vehicles join the hunt in an alarm.

    Example (RewardsManager.lua):
    ```lua
    Suspicion.EnableEscalationVehicles(SabTask._tMiscSaveTable.bEnableEscalationVehicles)
    ```
]]
---@param enable boolean
function Suspicion.EnableEscalationVehicles(enable)
end

--[[
    Sets whether bystanders help the player in areas with high will to fight. updateNow: also change an alarm that is already on (default true).

    Example (RewardsManager.lua):
    ```lua
    Suspicion.EnableEspritDeCorps(SabTask._tMiscSaveTable.bEnableEspritDeCorps)
    ```
]]
---@param enable boolean
---@param updateNow? boolean # also change an alarm that is already on (default true)
function Suspicion.EnableEspritDeCorps(enable, updateNow)
end

--[[
    Turns suspicion on or off for everyone.

    Example (Act_1_Factory.lua):
    ```lua
    Suspicion.EnableGlobal(false)
    ```
]]
---@param enable boolean
function Suspicion.EnableGlobal(enable)
end

--[[
    Sets whether the player can use hiding places.

    Example (RewardsManager.lua):
    ```lua
    Suspicion.EnableHidePts(SabTask._tMiscSaveTable.bEnableHidePts)
    ```
]]
---@param enable boolean
function Suspicion.EnableHidePts(enable)
end

--[[
    Sets whether an alarm can start again.
]]
---@param enable boolean
function Suspicion.EnableReEscalation(enable)
end

--[[
    Sets whether the Resistance helps in an alarm.

    Example (RewardsManager.lua):
    ```lua
    Suspicion.EnableResistanceEscalation(SabTask._tMiscSaveTable.bEnableResistanceEscalation)
    ```
]]
---@param enable boolean
function Suspicion.EnableResistanceEscalation(enable)
end

--[[
    Returns the alarm level, 0 to 5. 0 means no alarm.

    Example (P1FP_Entourage.lua):
    ```lua
    local nCurrentEscalation = Suspicion.GetEscalation()
    ```
]]
---@return integer
function Suspicion.GetEscalation()
end

--[[
    Returns true if the player is doing something suspicious.
]]
---@param player Handle
---@return boolean
function Suspicion.IsActingSuspiciously(player)
end

--[[
    Returns true if the actor can become suspicious.
]]
---@param actor Handle
---@return boolean?
function Suspicion.IsEnabled(actor)
end

--[[
    Returns true during an alarm.

    Example (CoDSpawner.lua):
    ```lua
    Suspicion.IsEscalated()
    ```
]]
---@return boolean
function Suspicion.IsEscalated()
end

--[[
    Returns true in the light form of an alarm.

    Example (CoDSpawner.lua):
    ```lua
    Suspicion.IsEscalatedLite()
    ```
]]
---@return boolean
function Suspicion.IsEscalatedLite()
end

--[[
    Returns true if someone is fighting the player.

    Example (ComplexConvo.lua):
    ```lua
    local bInCombat = Suspicion.IsSomeoneHostile()
    ```
]]
---@return boolean
function Suspicion.IsSomeoneHostile()
end

--[[
    Returns true if someone is fighting or hunting the player.

    Example (Act_1_GetCaught.lua):
    ```lua
    Suspicion.IsSomeoneHostileOrHunting()
    ```
]]
---@return boolean
function Suspicion.IsSomeoneHostileOrHunting()
end

--[[
    Removes an area made with SetupSuspicionRadius.

    Example (P1FP_Jailbreak.lua):
    ```lua
    Suspicion.KillSuspicionRadius(self.eSuspCircle)
    ```
]]
---@param id integer
function Suspicion.KillSuspicionRadius(id)
end

--[[
    Like EnableEscalationVehicles, but wins over the game's own setting.
]]
---@param enable boolean
function Suspicion.OverrideEnableEscalationVehicles(enable)
end

--[[
    Makes an actor forget its suspicion.
]]
---@param actor Handle
function Suspicion.Reset(actor)
end

--[[
    Ends the alarm.

    Example (Belle_Interior.lua):
    ```lua
    Suspicion.ResetEscalation(false)
    ```
]]
function Suspicion.ResetEscalation()
end

--[[
    Goes back to the normal soldiers and vehicles.

    Example (RewardsManager.lua):
    ```lua
    Suspicion.ResetEscalationBPSet()
    ```
]]
function Suspicion.ResetEscalationBPSet()
end

--[[
    Empties the suspicion meter.

    Example (RedOx_Interior.lua):
    ```lua
    Suspicion.ResetMeter()
    ```
]]
function Suspicion.ResetMeter()
end

--[[
    Starts an alarm.

    Example (Act_1_Mission_2B.lua):
    ```lua
    Suspicion.SetEscalated()
    ```
]]
function Suspicion.SetEscalated()
end

--[[
    Starts an alarm, blown on the whistle by this soldier.

    Example (P1FP_Carbomb.lua):
    ```lua
    Suspicion.SetEscalatedWithWhistle()
    ```
]]
---@param soldier? Handle
function Suspicion.SetEscalatedWithWhistle(soldier)
end

--[[
    Sets which soldiers and vehicles come in an alarm, by the name of the set.

    Example (RewardsManager.lua):
    ```lua
    Suspicion.SetEscalationBPSet(SabTask._tMiscSaveTable.EscalationBPSet)
    ```
]]
---@param name string
function Suspicion.SetEscalationBPSet(name)
end

--[[
    Sets the highest level an alarm can reach. -1 removes the limit.

    Example (RewardsManager.lua):
    ```lua
    Suspicion.SetEscalationCap(SabTask._tMiscSaveTable.MAXEscalation)
    ```
]]
---@param level integer
function Suspicion.SetEscalationCap(level)
end

--[[
    Starts an alarm of this level and keeps the level. 0 ends it.

    Example (Act_1_GetCaught.lua):
    ```lua
    Suspicion.SetEscalationLevel(0)
    ```
]]
---@param level integer
function Suspicion.SetEscalationLevel(level)
end

--[[
    Keeps the light alarm on without an end.

    Example (Paris_1_Mission_1.lua):
    ```lua
    Suspicion.SetEscalationLiteInfinitely(false)
    ```
]]
---@param enable boolean
function Suspicion.SetEscalationLiteInfinitely(enable)
end

--[[
    Fixes the level the next alarm will have, without starting one. 0 removes it.

    Example (Act_3_Mission_2.lua):
    ```lua
    Suspicion.SetFixedEscalationLevel(-1)
    ```
]]
---@param level integer
function Suspicion.SetFixedEscalationLevel(level)
end

--[[
    With true the player can't escape the alarm.

    Example (Paris_4_Mission_1.lua):
    ```lua
    Suspicion.SetInescapableEscalation(false)
    ```
]]
---@param enable boolean
function Suspicion.SetInescapableEscalation(enable)
end

--[[
    With true the soldier doesn't follow the player when suspicious.

    Example (P1FP_RoofFetch01.lua):
    ```lua
    Suspicion.SetNoTail(Handle(self.sStreetGuard2), true)
    ```
]]
---@param soldier Handle
---@param enable boolean
function Suspicion.SetNoTail(soldier, enable)
end

--[[
    Changes how fast the suspicion meter fills. The scripts use 0.25.

    Example (Paris_1_Mission_1B.lua):
    ```lua
    Suspicion.SetSpecialCaseFillMultiplier(0.25)
    ```
]]
---@param multiplier number
function Suspicion.SetSpecialCaseFillMultiplier(multiplier)
end

--[[
    Sets whether this soldier can start an alarm with the whistle.

    Example (Paris_1_Mission_1.lua):
    ```lua
    Suspicion.SetWhistleEscalationEnabled(self.hDynoGuard1, false)
    ```
]]
---@param soldier Handle
---@param enable boolean
function Suspicion.SetWhistleEscalationEnabled(soldier, enable)
end

--[[
    Makes the area around an object suspicious and returns its number for KillSuspicionRadius. height: how far above or below the object it still counts (default 5).

    Example (P1FP_Jailbreak.lua):
    ```lua
    self.eSuspCircle = Suspicion.SetupSuspicionRadius(Handle(self.tAttrPt[1]), 10)
    ```
]]
---@param object Handle
---@param radius number
---@param height? number # how far above or below the object it still counts (default 5)
---@return integer
function Suspicion.SetupSuspicionRadius(object, radius, height)
end
