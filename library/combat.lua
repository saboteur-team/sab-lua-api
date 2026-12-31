---@meta

--[[
    The combat AI: targets, objectives, idle behaviour, followers and grenades.
]]
---@class Combat
Combat = {}

--[[
    Allows a kind of target: one of the cTARGET_ values. With cTARGET_ENEMYLIST the third parameter is a list of {handle, priority} pairs.

    Example (Act_1_Farm.lua):
    ```lua
    Combat.AddTargetFlag(hSoldier, cTARGET_ENEMYLIST, {{hTarget, 10}, {hSab, 1}})
    ```
]]
---@param actor Handle
---@param flag CombatTargetFlag
---@param targets? table
function Combat.AddTargetFlag(actor, flag, targets)
end

--[[
    Makes the fighters around an object retreat.

    Example (SabTaskObjective.lua):
    ```lua
    Combat.BroadcastRetreat(hSab, 120)
    ```
]]
---@param object Handle
---@param radius number
---@param option? integer # meaning unknown
function Combat.BroadcastRetreat(object, radius, option)
end

--[[
    Lets the AI hear a sound at an object or a position (x, y, z). radius: how far it is heard. option: only those with a free line to the place hear it.

    Example (Paris_1_Mission_1.lua):
    ```lua
    Combat.BroadcastSound(hSoundOrigin, 75, 100, false)
    ```
]]
---@param source Handle
---@param radius number # how far it is heard
---@param priority number
---@param option? boolean # only those with a free line to the place hear it
---@overload fun(x: number, y: number, z: number, radius: number, priority: number, option?: boolean)
function Combat.BroadcastSound(source, radius, priority, option)
end

--[[
    Makes the actor stop following its leader.

    Example (Paris_1_Mission_1.lua):
    ```lua
    Combat.ClearLeader(self.hLucTobacc)
    ```
]]
---@param actor Handle
function Combat.ClearLeader(actor)
end

--[[
    Removes what SetObjective or SetObjectivePath set.

    Example (Paris_1_Mission_6.lua):
    ```lua
    Combat.ClearObjective(hEngineer)
    ```
]]
---@param actor Handle
function Combat.ClearObjective(actor)
end

--[[
    Removes LockIntoMelee and LockIntoRanged.

    Example (ScriptSequence.lua):
    ```lua
    Combat.ClearStateLock(a_EntitySelf.hController)
    ```
]]
---@param actor Handle
function Combat.ClearStateLock(actor)
end

--[[
    Removes the actor's target.

    Example (P1FP_Carbomb.lua):
    ```lua
    Combat.ClearTarget(hNazi)
    ```
]]
---@param actor Handle
function Combat.ClearTarget(actor)
end

--[[
    Removes all kinds of targets.

    Example (P3FP_OKCorral.lua):
    ```lua
    Combat.ClearTargetFlags(self.tInfo.Target)
    ```
]]
---@param actor Handle
function Combat.ClearTargetFlags(actor)
end

--[[
    Makes a person perform a melee move on a target, for example "gr_lapel_throw_front". force: also a move the person has not learned.

    Example (Paris_1_Mission_1.lua):
    ```lua
    Combat.DoMeleeMove(self.hHarrass1, "nazi_group_harrass_slap", self.hOldWoman, true)
    ```
]]
---@param actor Handle
---@param move string
---@param target Handle
---@param force? boolean # also a move the person has not learned
function Combat.DoMeleeMove(actor, move, target, force)
end

--[[
    Ends the actor's fight, hunt or investigation; it goes back to idle.

    Example (P1FP_Carbomb.lua):
    ```lua
    Combat.Exit(self.hOfficer)
    ```
]]
---@param actor Handle
function Combat.Exit(actor)
end

--[[
    Returns the handle of a melee move or melee state, or nil if there is none with this name.
]]
---@param name string
---@return Handle?
function Combat.GetMeleeHandleByName(name)
end

--[[
    Returns the actor's current target, or nil. For the player it is the melee target.

    Example (Soldier_Broadcasts.lua):
    ```lua
    local hNaziTarget = Combat.GetTarget(a_hSoundSource)
    ```
]]
---@param actor Handle
---@return Handle?
function Combat.GetTarget(actor)
end

--[[
    Sets whether enemies may throw grenades.

    Example (Act_1_Factory.lua):
    ```lua
    Combat.GlobalAllowGrenades(false)
    ```
]]
---@param allow boolean
function Combat.GlobalAllowGrenades(allow)
end

--[[
    Returns true if the actor can fight.

    Example (Act_1_BarFight.lua):
    ```lua
    Combat.IsCombatant(a_hActor)
    ```
]]
---@param actor Handle
---@return boolean
function Combat.IsCombatant(actor)
end

--[[
    Makes the actor fight only hand to hand.
]]
---@param actor Handle
function Combat.LockIntoMelee(actor)
end

--[[
    Makes the actor fight only with firearms.

    Example (P3FP_OKCorral.lua):
    ```lua
    Combat.LockIntoRanged(self.tInfo.Target)
    ```
]]
---@param actor Handle
function Combat.LockIntoRanged(actor)
end

--[[
    Removes a kind of target added with AddTargetFlag.

    Example (Paris_3_Mission_1.lua):
    ```lua
    Combat.RemoveTargetFlag(hHandle, cTARGET_ALLENEMIES)
    ```
]]
---@param actor Handle
---@param flag CombatTargetFlag
function Combat.RemoveTargetFlag(actor, flag)
end

--[[
    Gives the actor another fighting style, by the name of a fighter blueprint.

    Example (Act_1_BarFight.lua):
    ```lua
    Combat.RequestMeleeBP(a_hDude, a_sBlueprint)
    ```
]]
---@param actor Handle
---@param blueprint string
function Combat.RequestMeleeBP(actor, blueprint)
end

--[[
    Restores the normal value of SetPlayerTargetPriority.

    Example (Paris_3_Mission_1.lua):
    ```lua
    Combat.ResetPlayerTargetPriority()
    ```
]]
function Combat.ResetPlayerTargetPriority()
end

--[[
    Sends the actor back to its idle position.

    Example (ScriptSequence.lua):
    ```lua
    Combat.ReturnToIdlePos(a_EntitySelf.hController)
    ```
]]
---@param actor Handle
function Combat.ReturnToIdlePos(actor)
end

--[[
    With true every shot of the actor hits.

    Example (P3FP_OKCorral.lua):
    ```lua
    Combat.SetAimAndHitNoMiss(self.tInfo.Target, false)
    ```
]]
---@param actor Handle
---@param enable boolean
function Combat.SetAimAndHitNoMiss(actor, enable)
end

--[[
    With true the actor always knows where its target is, also through walls.

    Example (Act_1_BarFight.lua):
    ```lua
    Combat.SetAlwaysSeeTarget(Util.GetHandleByName(self.sBarNaziJulesVic), true)
    ```
]]
---@param actor Handle
---@param enable boolean
function Combat.SetAlwaysSeeTarget(actor, enable)
end

--[[
    Sets whether the actor alerts others when it starts to fight.

    Example (ScriptSequence.lua):
    ```lua
    Combat.SetBroadcastEnteredCombat(a_EntitySelf.hController, tCommandParameters[1])
    ```
]]
---@param actor Handle
---@param broadcast boolean
function Combat.SetBroadcastEnteredCombat(actor, broadcast)
end

--[[
    Sets whether others hear the actor's shots.

    Example (ScriptSequence.lua):
    ```lua
    Combat.SetBroadcastWeaponFire(a_EntitySelf.hController, tCommandParameters[1])
    ```
]]
---@param actor Handle
---@param broadcast boolean
function Combat.SetBroadcastWeaponFire(actor, broadcast)
end

--[[
    Puts the actor into combat at once. Give it a target with SetTarget first.

    Example (Paris_1_Mission_1.lua):
    ```lua
    Combat.SetCombat(self.hLucTobacc, true)
    ```
]]
---@param actor Handle
function Combat.SetCombat(actor)
end

--[[
    Turns the melee callbacks of the person on or off.
]]
---@param actor Handle
---@param enable boolean
function Combat.SetDoMeleeCallbacks(actor, enable)
end

--[[
    Makes the actor fire without doing damage.

    Example (ScriptSequence.lua):
    ```lua
    Combat.SetDryFire(a_EntitySelf.hController, tCommandParameters[1])
    ```
]]
---@param actor Handle
---@param enable boolean
function Combat.SetDryFire(actor, enable)
end

--[[
    Calls your function when a follower gets into a vehicle after its leader.
]]
---@param actor Handle
---@param callback string # the function to call, as "Module.Function"
---@param self? table # given to your function as its first value
---@param data? table # a list; its values are given to your function at the end
function Combat.SetFollowBoardCallback(actor, callback, self, data)
end

--[[
    Calls your function when a follower gets out of a vehicle after its leader.
]]
---@param actor Handle
---@param callback string # the function to call, as "Module.Function"
---@param self? table # given to your function as its first value
---@param data? table # a list; its values are given to your function at the end
function Combat.SetFollowUnboardCallback(actor, callback, self, data)
end

--[[
    Sets whether enemies may take vehicles from others during combat.

    Example (RewardsManager.lua):
    ```lua
    Combat.SetGlobalAllowCombatHijacking(SabTask._tMiscSaveTable.bGlobalAllowCombatHijacking)
    ```
]]
---@param allow boolean
function Combat.SetGlobalAllowCombatHijacking(allow)
end

--[[
    Sets whether the Nazis everywhere attack the Resistance.

    Example (P3FP_OKCorral.lua):
    ```lua
    Combat.SetGlobalHostileToResistance(false)
    ```
]]
---@param hostile boolean
function Combat.SetGlobalHostileToResistance(hostile)
end

--[[
    Sets whether the person can be grabbed.

    Example (SOE_2_Mission_2.lua):
    ```lua
    Combat.SetGrabbable(hWilcox, false)
    ```
]]
---@param actor Handle
---@param grabbable? boolean
function Combat.SetGrabbable(actor, grabbable)
end

--[[
    Makes the actor fight only those who are hostile.

    Example (Paris_4_Mission_1.lua):
    ```lua
    Combat.SetHostileTargetsOnly(self.hExitSkylar, true)
    ```
]]
---@param actor Handle
---@param hostileOnly boolean
function Combat.SetHostileTargetsOnly(actor, hostileOnly)
end

--[[
    Makes the actor search for a target. Give an object, a position (x, y, z), or nil to search where it stands. run: it runs in the first seconds. The callback runs at the end of the hunt. lookAround: it stops for a second to look around. investigateFirst: judging by its name in the scripts, it checks the place before it searches.

    Example (Veh.lua):
    ```lua
    Combat.SetHunt(hActor, x, y, z, true, false, nil, nil, nil, false)
    ```
]]
---@param actor Handle
---@param target? Handle
---@param run? boolean # it runs in the first seconds
---@param lookAround boolean # it stops for a second to look around
---@param callback? string # the function to call, as "Module.Function"
---@param self? table # given to your function as its first value
---@param data? table # a list; its values are given to your function at the end
---@param investigateFirst? boolean # judging by its name in the scripts, it checks the place before it searches
---@overload fun(actor: Handle, x: number, y: number, z: number, run?: boolean, lookAround: boolean, callback?: string, self?: table, data?: table, investigateFirst?: boolean)
function Combat.SetHunt(actor, target, run, lookAround, callback, self, data, investigateFirst)
end

--[[
    Sets the direction the idle actor faces, in degrees.

    Example (ScriptSequence.lua):
    ```lua
    Combat.SetIdleAngle(a_EntitySelf.hController, nNewFacing)
    ```
]]
---@param actor Handle
---@param angle number # direction in degrees
function Combat.SetIdleAngle(actor, angle)
end

--[[
    Makes the actor use an attraction point (or two) while idle.
]]
---@param actor Handle
---@param attractionPt string
---@param second? string
function Combat.SetIdleAttrPt(actor, attractionPt, second)
end

--[[
    With true the idle actor wanders off, with false it goes back to the normal idle behaviour.

    Example (Act_1_Mission_2B.lua):
    ```lua
    Combat.SetIdleDisperse(Handle("Missions\\act_1\\connecttohotel\\107_cinb\\Spore_GS_Heavy"), true)
    ```
]]
---@param actor Handle
---@param disperse boolean
function Combat.SetIdleDisperse(actor, disperse)
end

--[[
    Sets whether the actor holds its weapon while idle.

    Example (ScriptSequence.lua):
    ```lua
    Combat.SetIdleHoldWeapon(a_EntitySelf.hController, tFlags.HoldWeapon)
    ```
]]
---@param actor Handle
---@param hold boolean
function Combat.SetIdleHoldWeapon(actor, hold)
end

--[[
    Makes the actor patrol on a path while idle. pathType is one of the cPATHTYPE_ values.

    Example (Soldier.lua):
    ```lua
    Combat.SetIdlePath(self.hController, self.SMEDTable.sPatrolPathName, nMoveType)
    ```
]]
---@param actor Handle
---@param path string
---@param pathType PathType # one of the cPATHTYPE_ values
function Combat.SetIdlePath(actor, path, pathType)
end

--[[
    Sets the position the actor returns to when idle.

    WARNING: the game reads the position from the wrong parameters (1, 2 and 3 instead of 2, 3 and 4), so it doesn't work as intended.

    Example (ScriptSequence.lua):
    ```lua
    Combat.SetIdlePos(a_EntitySelf.hController, x, y, z)
    ```
]]
---@param actor Handle
---@param x number # position
---@param y number # position (height)
---@param z number # position
function Combat.SetIdlePos(actor, x, y, z)
end

--[[
    With true the idle state does nothing by itself, so that your script can move the actor. It still reacts to threats, other than with Actor.OverrideCombatAI.

    Example (ScriptSequence.lua):
    ```lua
    Combat.SetIdleScripted(a_EntitySelf.hController, tCommandParameters[1])
    ```
]]
---@param actor Handle
---@param scripted boolean
function Combat.SetIdleScripted(actor, scripted)
end

--[[
    Sets whether the idle actor follows its needs and uses attraction points.

    Example (Human_Null.lua):
    ```lua
    Combat.SetIdleUseNeeds(self.hController, false)
    ```
]]
---@param actor Handle
---@param enable boolean
function Combat.SetIdleUseNeeds(actor, enable)
end

--[[
    Makes the actor ignore combat while it sits in a vehicle.

    Example (P2FP_GrandSniper.lua):
    ```lua
    Combat.SetIgnoreCombatInVehicle(self.tKubelPassengers[i], true)
    ```
]]
---@param actor Handle
---@param ignore boolean
function Combat.SetIgnoreCombatInVehicle(actor, ignore)
end

--[[
    Makes the actor follow a leader, for example the player. distance and combatDistance: how close it stays, normally and in combat.

    Example (Paris_1_Mission_1.lua):
    ```lua
    Combat.SetLeader(self.hLucTobacc, hSab, false, 5, 5)
    ```
]]
---@param actor Handle
---@param leader Handle
---@param wimpy? boolean
---@param distance? number
---@param combatDistance? number
function Combat.SetLeader(actor, leader, wimpy, distance, combatDistance)
end

--[[
    Sets whether the actor shoots to kill.

    Example (ScriptSequence.lua):
    ```lua
    Combat.SetLethalForce(a_EntitySelf.hController, tCommandParameters[1])
    ```
]]
---@param actor Handle
---@param lethal boolean
function Combat.SetLethalForce(actor, lethal)
end

--[[
    Gives the fighter an object or person to go to and stay near while fighting. radius: how near. The meaning of the two options is not certain.

    Example (Paris_4_Mission_1.lua):
    ```lua
    Combat.SetObjective(hEnc1Soldier, hSoldierRuntoEnc1, true, 3, false)
    ```
]]
---@param actor Handle
---@param object Handle
---@param option? boolean # meaning unknown
---@param radius? number # how near
---@param option2? boolean # meaning unknown
function Combat.SetObjective(actor, object, option, radius, option2)
end

--[[
    Lets the fighter move along a scripted path while fighting. The path is given as a CRC (Util.GetCRC).

    Example (Paris_3_Mission_1.lua):
    ```lua
    Combat.SetObjectivePath(hTS3, hPA3, true, 0)
    ```
]]
---@param actor Handle
---@param path Handle
---@param option? boolean # meaning unknown
---@param radius? number
function Combat.SetObjectivePath(actor, path, option, radius)
end

--[[
    Sets how attractive the player is as a target, compared with others. 0 makes enemies prefer everyone else.

    Example (Act_3_Mission_2.lua):
    ```lua
    Combat.SetPlayerTargetPriority(100)
    ```
]]
---@param priority number
function Combat.SetPlayerTargetPriority(priority)
end

--[[
    With true the actor starts to fight without the usual reaction time.

    Example (ScriptSequence.lua):
    ```lua
    Combat.SetReactImmediately(a_EntitySelf.hController, tCommandParameters[1])
    ```
]]
---@param actor Handle
---@param enable boolean
function Combat.SetReactImmediately(actor, enable)
end

--[[
    Sets whether the actor reacts to being hurt.

    Example (SOE_1_Mission_7.lua):
    ```lua
    Combat.SetRespondToDamage(Handle(hActor), false)
    ```
]]
---@param actor Handle
---@param respond boolean
function Combat.SetRespondToDamage(actor, respond)
end

--[[
    Sets whether the actor reacts to dead bodies.

    Example (SOE_1_Mission_7.lua):
    ```lua
    Combat.SetRespondToDeadBodies(Handle(hActor), false)
    ```
]]
---@param actor Handle
---@param respond boolean
function Combat.SetRespondToDeadBodies(actor, respond)
end

--[[
    Sets whether the actor reacts to events around it at all.

    Example (Act_1_GetCaught.lua):
    ```lua
    Combat.SetRespondToEvents(Act_1_GetCaught.hJules, false)
    ```
]]
---@param actor Handle
---@param respond boolean
function Combat.SetRespondToEvents(actor, respond)
end

--[[
    Sets whether the actor reacts to being hurt by its own side.
]]
---@param actor Handle
---@param respond boolean
function Combat.SetRespondToFriendlyDamage(actor, respond)
end

--[[
    Sets whether the actor reacts to paper checks.

    Example (Soldier.lua):
    ```lua
    Combat.SetRespondToPaperCheckEvent(self.hController, true)
    ```
]]
---@param actor Handle
---@param respond boolean
function Combat.SetRespondToPaperCheckEvent(actor, respond)
end

--[[
    Sets whether the actor reacts to sounds.

    Example (SOE_1_Mission_7.lua):
    ```lua
    Combat.SetRespondToSound(Handle(hActor), false)
    ```
]]
---@param actor Handle
---@param respond boolean
function Combat.SetRespondToSound(actor, respond)
end

--[[
    Sets whether the actor helps its squad by attacking the squad's targets.

    Example (Paris_1_Mission_1_ConnectB.lua):
    ```lua
    Combat.SetSquadAssist(self.tInfo.hLucDeLuc, true)
    ```
]]
---@param actor Handle
---@param assist boolean
function Combat.SetSquadAssist(actor, assist)
end

--[[
    With true the actor fights without leaving its place.

    Example (Act_1_Farm.lua):
    ```lua
    Combat.SetStationary(tHandle[1], tHandle[1], 17)
    ```
]]
---@param actor Handle
---@param stationary? boolean
function Combat.SetStationary(actor, stationary)
end

--[[
    Makes the actor attack this target.

    Example (Act_1_BarFight.lua):
    ```lua
    Combat.SetTarget(Util.GetHandleByName(self.sBarNaziJulesVic), self.hJules)
    ```
]]
---@param actor Handle
---@param target Handle
function Combat.SetTarget(actor, target)
end

--[[
    Makes the actor look for targets aggressively.

    Example (Paris_2_Mission_5.lua):
    ```lua
    Combat.SetTargetAggressively(hHicks, true)
    ```
]]
---@param actor Handle
---@param enable boolean
function Combat.SetTargetAggressively(actor, enable)
end

--[[
    Limits the actor's targets to one team: one of the cTEAM_ values, for example cTEAM_NAZI.

    Example (P1FP_NaziParty.lua):
    ```lua
    Combat.SetTargetTeam(self.hPriest, cTEAM_NAZI)
    ```
]]
---@param actor Handle
---@param team TeamId
function Combat.SetTargetTeam(actor, team)
end

--[[
    Keeps the fighter within a radius around an object or a position (x, y, z). With only the actor, or nil as center, the tether is removed.

    Example (P1FP_KillCourtyard01.lua):
    ```lua
    Combat.SetTether(self.hOfficer, x, y, z, 20, 15)
    ```
]]
---@param actor Handle
---@param center? Handle
---@param radius? number
---@param maxPathLength? number
---@overload fun(actor: Handle, x: number, y: number, z: number, radius?: number, maxPathLength?: number)
function Combat.SetTether(actor, center, radius, maxPathLength)
end

--[[
    Makes the actor avoid fights.

    Example (P3FP_Hit.lua):
    ```lua
    Combat.SetWimpy(Handle(self.sOfficer), true)
    ```
]]
---@param actor Handle
---@param wimpy boolean
function Combat.SetWimpy(actor, wimpy)
end

--[[
    Makes the actor avoid fights until it is attacked.

    Example (Soldier.lua):
    ```lua
    Combat.SetWimpyUntilProvoked(self.hController, self.SMEDTable.bWimpyUntilProvoked or false)
    ```
]]
---@param actor Handle
---@param wimpy boolean
function Combat.SetWimpyUntilProvoked(actor, wimpy)
end

--[[
    Makes the actor throw a grenade. Works only in combat and with a grenade.

    Example (Act_1_BarFight.lua):
    ```lua
    Combat.ThrowGrenade(self.hVeronique)
    ```
]]
---@param actor Handle
function Combat.ThrowGrenade(actor)
end

--[[
    Unlocks a melee move for a fighting style, or locks it.
]]
---@param fighterBlueprint string
---@param move string
---@param unlock boolean
function Combat.UnlockMeleeMove(fighterBlueprint, move, unlock)
end
