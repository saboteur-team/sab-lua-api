---@meta

--[[
    Controls people (NPCs and the player): modules, animations, attraction points, vehicles, disguises and AI options.
]]
---@class Actor
Actor = {}

--[[
    Shows a facial expression on the person for the given time.
]]
---@param actor Handle|string
---@param expression string
---@param time number
function Actor.AddFaceExpression(actor, expression, time)
end

--[[
    Changes one of the actor's needs by a percentage. need is one of the cNEED_ values, for example cNEED_ALARM.

    Example (Soldier_Internal.lua):
    ```lua
    Actor.AddNeed(self.hController, cNEED_ALARM, 100)
    ```
]]
---@param actor Handle
---@param need NeedType # one of the cNEED_ values, for example cNEED_ALARM
---@param amount number
function Actor.AddNeed(actor, need, amount)
end

--[[
    Changes the actor's need for safety by a percentage; a low value scares it. Give the source of the danger as an object, or as a position (x, y, z).

    Example (Act_1_Race.lua):
    ```lua
    Actor.AddSafetyNeed(Util.GetHandleByName(v), -100, a_hCrasher)
    ```
]]
---@param actor Handle
---@param amount number
---@param source? Handle|number
---@param y? number # position (height)
---@param z? number # position
function Actor.AddSafetyNeed(actor, amount, source, y, z)
end

--[[
    Returns true if the actor's needs are turned on.
]]
---@param actor Handle
---@return boolean
function Actor.AreNeedsEnabled(actor)
end

--[[
    Puts the actor into a seat of the vehicle, for example "PILOT", "SHOTGUN", "BACKSEAT_L" or "BACKSEAT_R". To let it walk to the car first use Nav.BoardVehicle.

    Example (Act_1_Mission_2B.lua):
    ```lua
    Actor.BoardVehicle(hSab, Handle(self.tInfo.sSkylarsCar), "PILOT", true)
    ```
]]
---@param actor Handle
---@param vehicle Handle
---@param seat string
---@param option? boolean # meaning unknown
function Actor.BoardVehicle(actor, vehicle, seat, option)
end

--[[
    Scares the people within the radius around the object.
]]
---@param object Handle
---@param radius number
function Actor.BroadcastScaryEvent(object, radius)
end

--[[
    Returns the direction in degrees the actor would have to face to look at the target. Give the target as an object, or as a position (x, y, z).

    Example (TipsLib.lua):
    ```lua
    local nAngleToTarget = Actor.CalcFacingTo(a_hObjectA, a_hObjectB)
    ```
]]
---@param actor Handle
---@param target Handle|number
---@param y? number # position (height)
---@param z? number # position
---@return number
function Actor.CalcFacingTo(actor, target, y, z)
end

--[[
    Stops the animation the person is playing.

    Example (Paris_1_Mission_1B.lua):
    ```lua
    Actor.CancelAnimation(Handle(self.tInfo.LavaLuc))
    ```
]]
---@param actor Handle
function Actor.CancelAnimation(actor)
end

--[[
    Ends the actor's use of an attraction point at once.

    Example (AttractionPt_SuspBrothelDLC.lua):
    ```lua
    Actor.CancelAttrPt(self.SMEDTable.SecondaryAttrPtUser, true)
    ```
]]
---@param actor Handle
---@param noExitState? boolean
function Actor.CancelAttrPt(actor, noExitState)
end

--[[
    Cancels an attraction point the actor was sent to with RequestAttrPt.

    Example (LaVillette_Interior.lua):
    ```lua
    Actor.CancelAttrPtRequest(hVeronique, true)
    ```
]]
---@param actor Handle
---@param option? boolean # meaning unknown
function Actor.CancelAttrPtRequest(actor, option)
end

--[[
    Switches the actor to another script module, for example "Human_Null" to stop its current behaviour.

    Example (Checkpoint_v2.lua):
    ```lua
    Actor.ChangeModule(self.uGlaringGuy, "CombatNaziGrunt_Melee")
    ```
]]
---@param actor Handle
---@param module string
function Actor.ChangeModule(actor, module)
end

--[[
    Removes the callback set with RegisterRagdollCallback.
]]
---@param actor Handle
function Actor.ClearRagdollCallback(actor)
end

--[[
    Allows or forbids all long idle animations for the actor. Note the order: the switch comes first.

    Example (SeptemberTrailer.lua):
    ```lua
    Actor.EnableAllLongIdles(false, hSab)
    ```
]]
---@param enable boolean
---@param actor Handle
function Actor.EnableAllLongIdles(enable, actor)
end

--[[
    Allows or forbids one long idle animation for everyone.
]]
---@param idle string
---@param enable boolean
function Actor.EnableLongIdle(idle, enable)
end

--[[
    Turns one need on or off (one of the cNEED_ values).
]]
---@param actor Handle
---@param need NeedType
---@param enable boolean
function Actor.EnableNeed(actor, need, enable)
end

--[[
    Turns the needs of the actor on or off. Without needs it doesn't look for attraction points by itself.

    Example (P1FP_MadBomber01.lua):
    ```lua
    Actor.EnableNeeds(Util.GetHandleByName(self.tInfo.Bomber), false)
    ```
]]
---@param actor Handle
---@param enable boolean
function Actor.EnableNeeds(actor, enable)
end

--[[
    DOES NOTHING in the released game.

    Was meant to turn the actor's daily schedule on or off.

    Example (ScriptSequence.lua):
    ```lua
    Actor.EnableSchedule(a_EntitySelf.hController, false)
    ```
]]
---@deprecated
---@param actor Handle
---@param enable boolean
function Actor.EnableSchedule(actor, enable)
end

--[[
    Starts the special kill sequence of the player on the target, with the given weapon and duration. timeScale slows the time down.

    Example (KillDierkerDebug.lua):
    ```lua
    Actor.EnterSpecialKillMode(Handle("Missions\\act_3\\mission_2\\dierker\\CH_NZ_Dierker"), hPistol, 18)
    ```
]]
---@param target Handle
---@param weapon Handle
---@param duration number
---@param timeScale? number
function Actor.EnterSpecialKillMode(target, weapon, duration, timeScale)
end

--[[
    Ends the special kill sequence.

    Example (Act_3_Mission_2.lua):
    ```lua
    Actor.ExitSpecialKillMode()
    ```
]]
function Actor.ExitSpecialKillMode()
end

--[[
    Makes the actor fire its current weapon for the given time in seconds.

    Example (Act_3_Mission_2.lua):
    ```lua
    Actor.FireCurrentWeapon(Util.GetHandleByName(self.sExecuteFlamer), 3)
    ```
]]
---@param actor Handle
---@param time? number
function Actor.FireCurrentWeapon(actor, time)
end

--[[
    Makes a person play a long idle animation without time limit, for example "idle_drink_from_flask".

    Example (SeptemberTrailer.lua):
    ```lua
    Actor.ForceLongIdle("idle_drink_from_flask", hSab, nil)
    ```
]]
---@param idle string
---@param actor Handle
---@param callback? string # the function to call, as "Module.Function"
---@param self? table # given to your function as its first value
---@param data? table # a list; its values are given to your function at the end
function Actor.ForceLongIdle(idle, actor, callback, self, data)
end

--[[
    Makes a person smoke.

    Example (CFP_GiselleRescue.lua):
    ```lua
    Actor.ForceSmoking(self.hSmoker)
    ```
]]
---@param actor Handle
function Actor.ForceSmoking(actor)
end

--[[
    Returns the distance between two actors or objects.

    Example (SoldierState_Investigate.lua):
    ```lua
    local dist = Actor.GetActorDist(self.hController, tCanSeeSoldier[i])
    ```
]]
---@param actorA Handle
---@param actorB Handle
---@return number
function Actor.GetActorDist(actorA, actorB)
end

--[[
    Returns the name of the script module the actor is running.

    Example (MgrHarasser.lua):
    ```lua
    Actor.GetCurrentModule(uChar)
    ```
]]
---@param actor Handle
---@return string
function Actor.GetCurrentModule(actor)
end

--[[
    Returns the direction the actor faces, in degrees.

    Example (SoldierState_Configure.lua):
    ```lua
    self.nOriginalFacingDir = Actor.GetFacingDir(self.hController)
    ```
]]
---@param actor Handle
---@return number
function Actor.GetFacingDir(actor)
end

--[[
    DOES NOTHING in the released game.

    Was meant to return the inputs of an actor's module.
]]
---@deprecated
function Actor.GetModuleInputs()
end

--[[
    Returns the position of the actor's feet: x, y, z.

    Example (P3FP_Hit.lua):
    ```lua
    local x, y, z = Actor.GetPosition(Handle(self.sOfficer))
    ```
]]
---@param actor Handle
---@return number
---@return number
---@return number
function Actor.GetPosition(actor)
end

--[[
    DOES NOTHING in the released game.

    Was meant to return an actor's predefined module.
]]
---@deprecated
function Actor.GetPredefinedModule()
end

--[[
    Returns the script table (self) of the actor's running module, so that you can read and change its fields.

    Example (SoldierState_InvestigateThreat.lua):
    ```lua
    local tSoldierSelf = Actor.GetSelf(Tips.CheckForHandle(a_vSoldier))
    ```
]]
---@param actor Handle
---@return table
function Actor.GetSelf(actor)
end

--[[
    Returns the vehicle the person is in, or nil.

    Example (ScriptSequence.lua):
    ```lua
    local hVeh = Actor.GetVehicle(a_EntitySelf.hController)
    ```
]]
---@param actor Handle
---@return Handle?
function Actor.GetVehicle(actor)
end

--[[
    Returns how far up or down the actor aims, also when it sits at a mounted gun.

    Example (Paris_1_Mission_1B.lua):
    ```lua
    local Pitch = Actor.GetWeaponPitch(hSab)
    ```
]]
---@param actor Handle
---@return number
function Actor.GetWeaponPitch(actor)
end

--[[
    Sets whether civilians fight hand to hand in areas with high will to fight.

    Example (RewardsManager.lua):
    ```lua
    Actor.GlobalEnableHighWTFCivMelee(SabTask._tMiscSaveTable.bGlobalEnableHighWTFCivMelee)
    ```
]]
---@param enable boolean
function Actor.GlobalEnableHighWTFCivMelee(enable)
end

--[[
    Returns true if the actor has the label (user flag), such as "Nazi" or "Player".

    Example (SoldierState_PaperCheckLeader.lua):
    ```lua
    Actor.HasLabel(a_hTarget, self.sRequiredPapers)
    ```
]]
---@param actor Handle
---@param label string
---@return boolean
function Actor.HasLabel(actor, label)
end

--[[
    Returns true if the player could take this person's clothes as a disguise.

    Example (P1FP_Traitor.lua):
    ```lua
    Actor.HasUseableDisguise(hVictim)
    ```
]]
---@param actor Handle|string
---@return boolean
function Actor.HasUseableDisguise(actor)
end

--[[
    Puts the person's weapon away at once.

    Example (Belle_Interior.lua):
    ```lua
    Actor.HolsterWeaponImmediate(hSab)
    ```
]]
---@param actor Handle
function Actor.HolsterWeaponImmediate(actor)
end

--[[
    Sets a person on fire, with a "HumanFire" damage region around them.

    Example (Paris_2_Mission_5.lua):
    ```lua
    Actor.Immolate(hNazi)
    ```
]]
---@param actor Handle
function Actor.Immolate(actor)
end

--[[
    Returns true if the actor is a shopkeeper.
]]
---@param actor Handle
---@return boolean
function Actor.IsAShop(actor)
end

--[[
    Returns true if the actor is alive. Returns false for a handle that no longer belongs to an actor.

    Example (Bunker.lua):
    ```lua
    Actor.IsAlive(tJob.JobHolder)
    ```
]]
---@param actor Handle
---@return boolean
function Actor.IsAlive(actor)
end

--[[
    Returns true if the person's clothes can be used as a disguise.

    Example (Paris_1_Mission_1B.lua):
    ```lua
    Actor.IsDisguisable(hNazi)
    ```
]]
---@param actor Handle
---@return boolean
function Actor.IsDisguisable(actor)
end

--[[
    Returns true if the player wears a disguise.

    Example (P2FP_RadioRescue.lua):
    ```lua
    bDisguised = Actor.IsDisguised(hSab)
    ```
]]
---@param player Handle
---@return boolean
function Actor.IsDisguised(player)
end

--[[
    Returns true if the fighter is in combat.

    Example (Paris_4_Mission_1.lua):
    ```lua
    Actor.IsInCombat(hUGConvoNazi1)
    ```
]]
---@param actor Handle
---@return boolean
function Actor.IsInCombat(actor)
end

--[[
    Returns true if the fighter is hunting its target.
]]
---@param actor Handle
---@return boolean
function Actor.IsInHunt(actor)
end

--[[
    Returns true if the fighter's AI is idle.
]]
---@param actor Handle
---@return boolean
function Actor.IsInIdle(actor)
end

--[[
    Returns true if the fighter is investigating something.
]]
---@param actor Handle
---@return boolean
function Actor.IsInInvestigate(actor)
end

--[[
    Returns true if the person is in a vehicle. With pilotingOnly it is true only for the one who drives or controls it.

    Example (SabTaskObjectiveDeliver.lua):
    ```lua
    bRealVehicle = Actor.IsInVehicle(hSab, true)
    ```
]]
---@param actor Handle
---@param pilotingOnly? boolean
---@return boolean
function Actor.IsInVehicle(actor, pilotingOnly)
end

--[[
    Returns true if the person is a ragdoll that has fallen into water.

    Example (Paris_1_Mission_1B.lua):
    ```lua
    Actor.IsRagdollInWater(hNazi)
    ```
]]
---@param actor Handle
---@return boolean
function Actor.IsRagdollInWater(actor)
end

--[[
    Returns true if the actor is a slacker.
]]
---@param actor Handle
---@return boolean
function Actor.IsSlacker(actor)
end

--[[
    Returns true if the player can talk to the actor.

    Example (SabTaskObjectiveInteract.lua):
    ```lua
    Actor.IsTalkable(hActor)
    ```
]]
---@param actor Handle
---@return boolean
function Actor.IsTalkable(actor)
end

--[[
    Returns true if the actor is using an attraction point or on its way to one.

    Example (Paris_6_Mission_1.lua):
    ```lua
    Actor.IsUsingAttrPt(Handle("Missions\\paris_6\\mission_1\\starter\\gaspard"))
    ```
]]
---@param actor Handle
---@return boolean
function Actor.IsUsingAttrPt(actor)
end

--[[
    Hands a fighter over to your script: with true the combat AI goes into its scripted state and leaves the actor alone, with false it goes back to idle.

    Example (ScriptSequence.lua):
    ```lua
    Actor.OverrideCombatAI(a_EntitySelf.hController, tCommandParameters[1])
    ```
]]
---@param actor Handle
---@param override boolean
function Actor.OverrideCombatAI(actor, override)
end

--[[
    Plays an animation on a person. Does nothing if the animation doesn't exist or the person can't be interrupted.

    time: seconds until it is cut off, -1 plays it in full. upperBody: play it on the upper body only, the legs go on. facing: direction in degrees to turn to. The callback runs when the animation ends. The meaning of object and move is not certain.

    Example (Act_1_ConnectToBar.lua):
    ```lua
    Actor.PlayAnimation(v, tCheerAnims[iCoin], math.random(3, 10), false, aFacing)
    ```
]]
---@param actor Handle
---@param animation string
---@param time? number # seconds until it is cut off, -1 plays it in full
---@param upperBody? boolean # play it on the upper body only, the legs go on
---@param facing? number # direction in degrees to turn to
---@param callback? string # the function to call, as "Module.Function"
---@param self? table # given to your function as its first value
---@param data? table # a list; its values are given to your function at the end
---@param queue? boolean
---@param object? string
---@param move? boolean
function Actor.PlayAnimation(actor, animation, time, upperBody, facing, callback, self, data, queue, object, move)
end

--[[
    Plays an animation that moves the person to a bone of another object, for example to jump onto a train carriage. The callback runs when the animation ends.

    Example (SOE_2_Mission_2.lua):
    ```lua
    Actor.PlayAnimationToBone(hwho, "nazi_jump_to_train", self.tCarriageHandles[nCarriage], hBone, "SOE_2_Mission_2.ConvertNazitoTrainNazi",
        self, {hwho, nCarriage})
    ```
]]
---@param actor Handle
---@param animation string
---@param target Handle
---@param bone Handle
---@param callback? string # the function to call, as "Module.Function"
---@param self? table # given to your function as its first value
---@param data? table # a list; its values are given to your function at the end
function Actor.PlayAnimationToBone(actor, animation, target, bone, callback, self, data)
end

--[[
    Plays an animation that ends at the given point, facing the given direction. The callback runs when the animation ends.
]]
---@param actor Handle
---@param animation string
---@param x number # position
---@param y number # position (height)
---@param z number # position
---@param dirX number
---@param dirY number
---@param dirZ number
---@param callback? string # the function to call, as "Module.Function"
---@param self? table # given to your function as its first value
---@param data? table # a list; its values are given to your function at the end
function Actor.PlayAnimationToPoint(actor, animation, x, y, z, dirX, dirY, dirZ, callback, self, data)
end

--[[
    Plays a long idle animation on the actor.
]]
---@param actor Handle
---@param idle string
function Actor.PlayLongIdle(actor, idle)
end

--[[
    Blocks the special lighting of the player character.
]]
function Actor.PlayerBlockSabLighting()
end

--[[
    Sets the time in seconds until the grenade in the player's hand explodes.
]]
---@param time number
function Actor.PlayerOnSabSetGrenadeToExplode(time)
end

--[[
    Makes the actor pull whoever sits in the given seat out of the vehicle.
]]
---@param actor Handle
---@param vehicle Handle
---@param seat string
function Actor.PullFromVehicle(actor, vehicle, seat)
end

--[[
    Makes the person go limp (ragdoll).

    Example (Act_3_Mission_2.lua):
    ```lua
    Actor.Ragdoll(hFallingNazi)
    ```
]]
---@param actor Handle
function Actor.Ragdoll(actor)
end

--[[
    Calls your function when the person goes limp (ragdoll).
]]
---@param actor Handle
---@param callback string # the function to call, as "Module.Function"
---@param self? table # given to your function as its first value
---@param data? table # a list; its values are given to your function at the end
function Actor.RegisterRagdollCallback(actor, callback, self, data)
end

--[[
    Takes the player's disguise off.

    Example (P1FP_Jailbreak.lua):
    ```lua
    Actor.RemoveDisguise(self.hSab)
    ```
]]
---@param player Handle|string
function Actor.RemoveDisguise(player)
end

--[[
    Sends the actor to an attraction point and lets it use the point. run: go there quickly. The callback runs when the use is complete.

    Example (BelleInteriorSceneManager.lua):
    ```lua
    Actor.RequestAttrPt(hWaiter, hTableAttractionPt, "BelleInteriorSceneManager.OnTableReached", self, hWaiter)
    ```
]]
---@param actor Handle
---@param attractionPt Handle
---@param run? boolean # go there quickly
---@param callback? string # the function to call, as "Module.Function"
---@param self? table # given to your function as its first value
---@param data? table # a list; its values are given to your function at the end
---@overload fun(actor: Handle, attractionPt: Handle, callback?: string, self?: table, data?: table)
function Actor.RequestAttrPt(actor, attractionPt, run, callback, self, data)
end

--[[
    Restores the original value of SetFallDamageDeath.
]]
function Actor.ResetFallDamageDeath()
end

--[[
    Restores the original value of SetFallDamageMinSpeed.
]]
function Actor.ResetFallDamageMinSpeed()
end

--[[
    Restores the original value of SetFallDamageMult.
]]
function Actor.ResetFallDamageMult()
end

--[[
    Restores the original value of SetFallDamageRagdoll.
]]
function Actor.ResetFallDamageRagdoll()
end

--[[
    Sets how important the actor is for the animation system. The game's scripts use 16 for story characters.

    Example (P1FP_NaziParty.lua):
    ```lua
    Actor.SetAnimPriority(self.hPriest, 16)
    ```
]]
---@param actor Handle
---@param priority integer
function Actor.SetAnimPriority(actor, priority)
end

--[[
    Sends the actor to an attraction point given by name.

    Example (Soldier.lua):
    ```lua
    Actor.SetAttrPt(self.hController, self.SMEDTable.sAttrPtName)
    ```
]]
---@param actor Handle
---@param attractionPt string
function Actor.SetAttrPt(actor, attractionPt)
end

--[[
    Sets whether the person changes seats by itself, for example to a free driver's seat.

    Example (Act_1_ToGermany.lua):
    ```lua
    Actor.SetAutoSeatTransition(Handle(self.tInfo.Veronique), false)
    ```
]]
---@param actor Handle
---@param enable boolean
function Actor.SetAutoSeatTransition(actor, enable)
end

--[[
    Sets whether the person gets out when someone of another team gets in.
]]
---@param actor Handle
---@param enable boolean
function Actor.SetAutoUnboardOnOtherTeamBoard(actor, enable)
end

--[[
    Sets whether the person jumps out when the vehicle burns.

    Example (Act_1_Race.lua):
    ```lua
    Actor.SetBailWhenVehicleOnFire(hDude, false)
    ```
]]
---@param actor Handle
---@param bail boolean
function Actor.SetBailWhenVehicleOnFire(actor, bail)
end

--[[
    DOES NOTHING in the released game.

    Was meant to switch bread crumbs on the actor.
]]
---@deprecated
---@param actor Handle
---@param enable boolean
function Actor.SetBreadCrumbs(actor, enable)
end

--[[
    Locks a person into the seat, so that they can't get out. The missions use it on the player.

    Example (Paris_6_Mission_1.lua):
    ```lua
    Actor.SetCannotGetOutOfSeat(self.hBryman, true)
    ```
]]
---@param actor Handle
---@param locked boolean
function Actor.SetCannotGetOutOfSeat(actor, locked)
end

--[[
    Puts the player into a disguise, given by the name of its model (a "FBS_..." body setup).

    Example (SOE_Zeppelin.lua):
    ```lua
    Actor.SetDisguise(hSab, "FBS_SS_Officer_Disguise", true)
    ```
]]
---@param player Handle|string
---@param model string
---@param option? boolean # meaning unknown
function Actor.SetDisguise(player, model, option)
end

--[[
    Gives the person the distant variant of the ragdoll sound.

    Example (Act_3_Mission_2.lua):
    ```lua
    Actor.SetDistantRagdollSound(hFallingNazi)
    ```
]]
---@param actor Handle
function Actor.SetDistantRagdollSound(actor)
end

--[[
    Sets whether people who already died are kept from spawning again.

    Example (SOE_1_Mission_7.lua):
    ```lua
    Actor.SetDontSpawnDeadGuys(false)
    ```
]]
---@param enable boolean
function Actor.SetDontSpawnDeadGuys(enable)
end

--[[
    Sets whether the person drops the weapon when going limp (ragdoll).

    Example (Paris_1_Mission_6.lua):
    ```lua
    Actor.SetDropWeaponWhenRagdolled(hVeron, false)
    ```
]]
---@param actor Handle
---@param drop boolean
function Actor.SetDropWeaponWhenRagdolled(actor, drop)
end

--[[
    Protects a fighter from being removed when an escalation (alarm) ends.
]]
---@param actor Handle
---@param immune boolean
function Actor.SetEscDespawnImmune(actor, immune)
end

--[[
    Turns the actor towards an object, or to an angle in degrees.

    Example (ScriptSequence.lua):
    ```lua
    Actor.SetFacingDir(a_EntitySelf.hController, tCommandParameters[1])
    ```
]]
---@param actor Handle
---@param target Handle|number
function Actor.SetFacingDir(actor, target)
end

--[[
    Sets the global fall limit from which a fall kills.
]]
---@param value number
function Actor.SetFallDamageDeath(value)
end

--[[
    Sets the global falling speed from which a fall causes damage.
]]
---@param speed number
function Actor.SetFallDamageMinSpeed(speed)
end

--[[
    Sets the global multiplier for fall damage.
]]
---@param multiplier number
function Actor.SetFallDamageMult(multiplier)
end

--[[
    Sets the global fall limit from which people go limp (ragdoll).
]]
---@param value number
function Actor.SetFallDamageRagdoll(value)
end

--[[
    Shows the crosshair in red when the player aims at this actor.

    Example (P1FP_EustacheSniper.lua):
    ```lua
    Actor.SetForceRedInReticule(self.hTargetCollaborator, true)
    ```
]]
---@param actor Handle
---@param enable boolean
function Actor.SetForceRedInReticule(actor, enable)
end

--[[
    Sets how fast the actor recovers health, as a fraction (the scripts use 0.01).

    Example (Paris_2_Mission_5.lua):
    ```lua
    Actor.SetHealthRecoveryPct(hHicks, 0.01)
    ```
]]
---@param actor Handle
---@param percent number
function Actor.SetHealthRecoveryPct(actor, percent)
end

--[[
    Adds a label (user flag) to the actor or removes it. Labels are what filters test (see Filter.New) and what HasLabel reads.

    Example (ScriptSequence.lua):
    ```lua
    Actor.SetLabel(a_EntitySelf.hController, tCommandParameters[1], false)
    ```
]]
---@param actor Handle
---@param label string
---@param set boolean
function Actor.SetLabel(actor, label, set)
end

--[[
    Marks the actor as important for the mission.

    Example (P3FP_MadBomber03.lua):
    ```lua
    Actor.SetMissionCriticalNPC(self.hBomber, false)
    ```
]]
---@param actor Handle
---@param critical boolean
function Actor.SetMissionCriticalNPC(actor, critical)
end

--[[
    DOES NOTHING in the released game.

    Was meant to set the inputs of an actor's module.

    Example (Checkpoint_v2.lua):
    ```lua
    Actor.SetModuleInputs(self.uGuard, "CombatNaziGrunt_Melee", {uTarget = self.uTriggerer})
    ```
]]
---@deprecated
function Actor.SetModuleInputs()
end

--[[
    Keeps this person's clothes clean, so that they stay usable as a disguise.

    Example (P1FP_Traitor.lua):
    ```lua
    Actor.SetNeverBloodyDisguise(hVictim, true)
    ```
]]
---@param actor Handle|string
---@param never boolean
function Actor.SetNeverBloodyDisguise(actor, never)
end

--[[
    With true the actor can't be knocked down.

    Example (AttractionPt_SuspKiss.lua):
    ```lua
    Actor.SetNonKnockdownable(self.SMEDTable.PairedAttrPtUser, false)
    ```
]]
---@param actor Handle
---@param enable boolean
function Actor.SetNonKnockdownable(actor, enable)
end

--[[
    Allows the actor to panic, or stops it.

    Example (AttractionPt_SuspKiss.lua):
    ```lua
    Actor.SetPanicEnabled(self.SMEDTable.PairedAttrPtUser, false)
    ```
]]
---@param actor Handle
---@param enable boolean
function Actor.SetPanicEnabled(actor, enable)
end

--[[
    Allows a panicking actor to run away.

    Example (KissingGirl.lua):
    ```lua
    Actor.SetPanicFleeingEnabled(self.hController, false)
    ```
]]
---@param actor Handle
---@param enable boolean
function Actor.SetPanicFleeingEnabled(actor, enable)
end

--[[
    Sets how the actor moves when it panics: one of the cMOVE_ values, for example cMOVE_PANIC.

    Example (P1FP_Traitor.lua):
    ```lua
    Actor.SetPanicMode(self.hGeneral, cMOVE_PANIC)
    ```
]]
---@param actor Handle
---@param moveMode MovementType
function Actor.SetPanicMode(actor, moveMode)
end

--[[
    Sets whether the actor panics only once.

    Example (Act_1_BarFight.lua):
    ```lua
    Actor.SetPanicOnceMode(v, true)
    ```
]]
---@param actor Handle
---@param once boolean
function Actor.SetPanicOnceMode(actor, once)
end

--[[
    Allows a panicking actor to walk away.

    Example (P1FP_NaziParty.lua):
    ```lua
    Actor.SetPanicWalkAwayEnabled(Handle(self.tInfo.tBrideParty[i]), true)
    ```
]]
---@param actor Handle
---@param enable boolean
function Actor.SetPanicWalkAwayEnabled(actor, enable)
end

--[[
    Marks the actor as persistent.
]]
---@param actor Handle
---@param persistent boolean
function Actor.SetPersistent(actor, persistent)
end

--[[
    Calls your function when the player plants a trap.
]]
---@param callback string # the function to call, as "Module.Function"
---@param self? table # given to your function as its first value
---@param data? table # a list; its values are given to your function at the end
function Actor.SetPlayerPlantedTrapCallback(callback, self, data)
end

--[[
    DOES NOTHING in the released game.

    Was meant to set an actor's predefined module.
]]
---@deprecated
function Actor.SetPredefinedModule()
end

--[[
    Turns the actor's reactions to events around it on or off.

    Example (AttractionPt_SuspKiss.lua):
    ```lua
    Actor.SetReactorEnabled(self.SMEDTable.PairedAttrPtUser, false)
    ```
]]
---@param actor Handle
---@param enable boolean
function Actor.SetReactorEnabled(actor, enable)
end

--[[
    Sets whether the person runs away from fire.

    Example (Act_1_Farm.lua):
    ```lua
    Actor.SetRunsFromFire(hChar, false)
    ```
]]
---@param actor Handle
---@param enable boolean
function Actor.SetRunsFromFire(actor, enable)
end

--[[
    Switches the person to the slow collision mode, or back.

    Example (SOE_2_Mission_2.lua):
    ```lua
    Actor.SetSlowCollision(hwho, true)
    ```
]]
---@param actor Handle
---@param slow boolean
function Actor.SetSlowCollision(actor, slow)
end

--[[
    Sets whether an actor that got stuck may bash its way free.

    Example (P1FP_NaziParty.lua):
    ```lua
    Actor.SetStuckBashEnabled(self.hTarget, false)
    ```
]]
---@param actor Handle
---@param enable boolean
function Actor.SetStuckBashEnabled(actor, enable)
end

--[[
    Lets the player talk to the actor, or stops it. Also marks the person as a mission starter (or not).

    structure is the name of a conversation structure and is only used when talkable is true; conversation is the name of a single conversation. What the last option changes is unknown.

    Example (SabTaskObjectiveInteract.lua):
    ```lua
    Actor.SetTalkable(hActor, true, sConversation, tConfig.sStarterAttrPt, true)
    ```
]]
---@param actor Handle
---@param talkable boolean
---@param structure? string # the name of a conversation structure and is only used when talkable is true; conversation is the name of a single conversation
---@param conversation? string
---@param missionStarterOption? boolean
function Actor.SetTalkable(actor, talkable, structure, conversation, missionStarterOption)
end

--[[
    Sets whether the person shows reactions when hit.

    Example (Act_1_RaceToGermany.lua):
    ```lua
    Actor.SetUseHitReactions(Handle(self.tInfo.Vittore), false)
    ```
]]
---@param actor Handle
---@param enable boolean
function Actor.SetUseHitReactions(actor, enable)
end

--[[
    Sets whether the actor jumps out of the way of traffic.

    Example (P1FP_MadBomber01.lua):
    ```lua
    Actor.SetVehicleAvoidance(Util.GetHandleByName(self.tInfo.Bomber), false)
    ```
]]
---@param actor Handle
---@param enable boolean
function Actor.SetVehicleAvoidance(actor, enable)
end

--[[
    Turns a person into a shopkeeper. Each name is optional; pass nil to skip one.

    Example (ShopManager.lua):
    ```lua
    Actor.SetupShop(hShopkeeper, sShopname, tBlueprintTable, tShopTable.bIsGarage, sGarageName)
    ```
]]
---@param actor Handle
---@param shop1? string
---@param shop2? string
---@param shop3? string
---@param shop4? string
---@param shop5? string
---@param shop6? string
function Actor.SetupShop(actor, shop1, shop2, shop3, shop4, shop5, shop6)
end

--[[
    Sets the global switch that keeps people from smoking in idle animations.

    Example (Belle_Interior.lua):
    ```lua
    Actor.SurgeonGeneral(false)
    ```
]]
---@param enable boolean
function Actor.SurgeonGeneral(enable)
end

--[[
    Turns the updates of a person on or off. While off, the person is frozen in place.

    Example (AprilBelleDemo.lua):
    ```lua
    Actor.TurnOnDude(Util.GetHandleByName("Saboteur"), true)
    ```
]]
---@param actor Handle
---@param on boolean
function Actor.TurnOnDude(actor, on)
end

--[[
    Makes the actor get out of its vehicle.

    Example (SabTaskObjectiveDeliver.lua):
    ```lua
    Actor.UnboardVehicle(hPassenger, true)
    ```
]]
---@param actor Handle
---@param option? boolean # meaning unknown
function Actor.UnboardVehicle(actor, option)
end

--[[
    Lets the actor use an attraction point right away, without walking there first. The callback runs when the use is complete. startNow: start without the enter step.

    Example (ScriptSequence.lua):
    ```lua
    Actor.UseAttrPt(a_EntitySelf.hController, hAttrPt, "ScriptSequence._Run", a_EntitySelf, {"NONE", nCurrentElement + 1})
    ```
]]
---@param actor Handle
---@param attractionPt Handle
---@param callback? string # the function to call, as "Module.Function"
---@param self? table # given to your function as its first value
---@param data? table # a list; its values are given to your function at the end
---@param startNow? boolean # start without the enter step
function Actor.UseAttrPt(actor, attractionPt, callback, self, data, startNow)
end

--[[
    Moves the actor on to a sub-point of the attraction point it is using.
]]
---@param actor Handle
---@param attractionPt Handle
function Actor.UseSubAttrPt(actor, attractionPt)
end

--[[
    Ends the current attraction point use and sends the actor walking to a place where it can disappear. The scripts pass true as second value; what it changes is unknown.

    Example (P1FP_Jailbreak.lua):
    ```lua
    Actor.WalkToDespawnLocation(self.tSpawnClosetQueue[a_nIndex][1], true)
    ```
]]
---@param actor Handle
---@param option? boolean # meaning unknown
function Actor.WalkToDespawnLocation(actor, option)
end
