---@meta

--[[
    Everything else: handles, events, loading parts of the world, time, tutorials, interiors, planes, shops and more.
]]
---@class Util
Util = {}

--[[
    Turns an ambush on or off. The two values are -1 and 45 by default, their meaning is unknown.
]]
---@param ambush string
---@param activate boolean
---@param value1? number
---@param value2? number
function Util.ActivateAmbush(ambush, activate, value1, value2)
end

--[[
    Adds an interior. The table has the fields sName, sScript, sIntTeleLoc and sExtTeleLoc (locators inside and outside), bUnlocked, bHQ and sWTFBP (the look inside).

    Example (SabTaskGameMaster.lua):
    ```lua
    Util.AddInterior(v)
    ```
]]
---@param interior table
function Util.AddInterior(interior)
end

--[[
    Calls your function when an interior is loaded.

    Example (Paris_1_Mission_1B.lua):
    ```lua
    Util.AddInteriorLoadCallback("BelleDLC", "Paris_1_Mission_1B.CancelTalkToLuc", self, {}, true)
    ```
]]
---@param interior string
---@param callback string # the function to call, as "Module.Function"
---@param self? table # given to your function as its first value
---@param data? table # a list; its values are given to your function at the end
---@param persistent? boolean
function Util.AddInteriorLoadCallback(interior, callback, self, data, persistent)
end

--[[
    DOES NOTHING in the released game.

    Was meant to add a folder to the debug menu's mission list.

    Example (GlobalMissionFile.lua):
    ```lua
    Util.AddMissionFolder(key, ParentName)
    ```
]]
---@deprecated
---@param name string
---@param parent? string
function Util.AddMissionFolder(name, parent)
end

--[[
    Sends a messenger to the player with a new mission. messageType is one of the cMESSAGETYPE_ values, priority one of the cMESSAGEPRIORITY_ values.

    Example (SabTaskObjectiveInteract.lua):
    ```lua
    Util.AddMissionMessage(self:GetMyMissionName(), sConvName, sMessage, MsgType, priority, DelayTimer, tConfig.sBlockingSpore,
        "SabTaskObjectiveInteract.OnAttemptMessage", "SabTaskObjectiveInteract.OnDeliveredMessage", "SabTaskObjectiveInteract.OnReadMessage", self, {self:GetName()})
    ```
]]
---@param mission string
---@param conversation string
---@param textId string
---@param messageType MissionMessageType # one of the cMESSAGETYPE_ values
---@param priority MissionMessagePriority
---@param delay? number
---@param spawner? string
---@param callback1? string
---@param callbackDelivered? string
---@param callbackRead? string
---@param self? table # given to your function as its first value
---@param data? table # a list; its values are given to your function at the end
function Util.AddMissionMessage(mission, conversation, textId, messageType, priority, delay, spawner, callback1, callbackDelivered, callbackRead, self, data)
end

--[[
    DOES NOTHING in the released game.

    Was meant to add a mission to the debug menu's mission list.

    Example (GlobalMissionFile.lua):
    ```lua
    Util.AddMissionToFolder(value, ParentName)
    ```
]]
---@deprecated
---@param name string
---@param folder string
function Util.AddMissionToFolder(name, folder)
end

--[[
    DEBUG FUNCTION: sends a plane along the road.
]]
---@param option boolean # meaning unknown
function Util.AddPlane(option)
end

--[[
    Sends a plane along a spline to attack a position.

    Example (Act_3_Mission_2.lua):
    ```lua
    Util.AddSplinePlaneAttackLocation("Missions\\act_3\\mission_2\\main\\spline_plane3", 100, false, x, y, z)
    ```
]]
---@param spline string
---@param speed number
---@param option1 boolean # meaning unknown
---@param x number # position
---@param y number # position (height)
---@param z number # position
---@param option2? boolean # meaning unknown
---@param value? number
---@param callback? string # the function to call, as "Module.Function"
---@param self? table # given to your function as its first value
---@param data? table # a list; its values are given to your function at the end
---@param planeType? string
function Util.AddSplinePlaneAttackLocation(spline, speed, option1, x, y, z, option2, value, callback, self, data, planeType)
end

--[[
    Sends a plane along a spline to attack an object.

    Example (Act_3_Mission_3.lua):
    ```lua
    Util.AddSplinePlaneAttackObject("Missions\\act_3\\mission_3\\missionobjectiverelated\\planeharass1", 130, false, hSab, false, 1)
    ```
]]
---@param spline string
---@param speed number
---@param option1 boolean # meaning unknown
---@param target Handle
---@param option2? boolean # meaning unknown
---@param value? number
---@param callback? string # the function to call, as "Module.Function"
---@param self? table # given to your function as its first value
---@param data? table # a list; its values are given to your function at the end
---@param planeType? string
function Util.AddSplinePlaneAttackObject(spline, speed, option1, target, option2, value, callback, self, data, planeType)
end

--[[
    DOES NOTHING in the released game.

    Was meant to report an error if the condition is false.

    Example (SOE_Zeppelin.lua):
    ```lua
    Util.Assert(false, "Failed to get handle to teleport loc, uh oh , bad times")
    ```
]]
---@deprecated
---@param condition boolean
---@param message string
function Util.Assert(condition, message)
end

--[[
    Changes the time of day slowly to an hour, in the given time.

    Example (Act_1_GetCaught.lua):
    ```lua
    Util.BlendTimeOfDay(12, 150)
    ```
]]
---@param hour number
---@param time number
function Util.BlendTimeOfDay(hour, time)
end

--[[
    A helper of the Lua debugger.
]]
---@return any
function Util.BreakpointIndex()
end

--[[
    Calls a function by name in the script modules of characters. Three forms:

    (actor, function, data) for one actor;

    (object, radius, function, data, filter) for all around an object;

    (x, y, z, radius, function, data, filter) for all around a position.

    Example (MoveToObjectAction.lua):
    ```lua
    Util.BroadcastFunction(hMover, "MoveToObject", {hMoverTarget, self.nRadius, self.bUrgent, self.bOverrideAll})
    ```
]]
---@param objectOrX Handle|number
---@param radiusOrFunctionOrY? number|string
---@param functionOrZ? string|number|table
---@param ... any
function Util.BroadcastFunction(objectOrX, radiusOrFunctionOrY, functionOrZ, ...)
end

--[[
    Tells the people around that this person is being harassed.

    Example (Paris_1_Mission_1.lua):
    ```lua
    Util.BroadcastHarassmentEventAtActor(self.hOldWoman)
    ```
]]
---@param victim Handle
function Util.BroadcastHarassmentEventAtActor(victim)
end

--[[
    Changes a need (one of the cNEED_ values) of everyone within the radius by a percentage. label: only those who have it.
]]
---@param object Handle
---@param radius number
---@param need NeedType
---@param amount number
---@param label? string # only those who have it
function Util.BroadcastNeed(object, radius, need, amount, label)
end

--[[
    Stops an execution.
]]
---@param shooter Handle
function Util.CancelExecutionScene(shooter)
end

--[[
    Removes the callback of AddInteriorLoadCallback. With all also the lasting ones.

    Example (Paris_1_Mission_1B.lua):
    ```lua
    Util.CancelInteriorLoadCallback("BelleDLC", true)
    ```
]]
---@param interior string
---@param all? boolean
function Util.CancelInteriorLoadCallback(interior, all)
end

--[[
    Removes the load callbacks of all interiors.

    Example (SabTask.lua):
    ```lua
    Util.ClearAllInteriorLoadCallbacks()
    ```
]]
function Util.ClearAllInteriorLoadCallbacks()
end

--[[
    Removes all tutorials that wait to be shown.

    Example (Act_1_BarFight.lua):
    ```lua
    Util.ClearAllPendingTutorials()
    ```
]]
function Util.ClearAllPendingTutorials()
end

--[[
    Removes the last vehicle the player used.
]]
function Util.ClearAndDeleteLastKnownPlayerVehicle()
end

--[[
    Removes the callback of SetDisguiseCallback.

    Example (Paris_1_Mission_1B.lua):
    ```lua
    Util.ClearDisguiseCallback()
    ```
]]
function Util.ClearDisguiseCallback()
end

--[[
    Removes the callback of SetDisguiseCompleteCallback.
]]
function Util.ClearDisguiseCompleteCallback()
end

--[[
    Removes the callback of SetDisguiseStartedCallback.

    Example (P1FP_Traitor.lua):
    ```lua
    Util.ClearDisguiseStartedCallback()
    ```
]]
function Util.ClearDisguiseStartedCallback()
end

--[[
    Removes the callback of SetLostDisguiseCallback.

    Example (P1FP_Traitor.lua):
    ```lua
    Util.ClearLostDisguiseCallback()
    ```
]]
function Util.ClearLostDisguiseCallback()
end

--[[
    Lets the small zeppelin fly freely again.

    Example (Paris_2_Mission_5.lua):
    ```lua
    Util.ClearMiniZepSpline()
    ```
]]
function Util.ClearMiniZepSpline()
end

--[[
    Waits for something to happen and then calls your function. event is a table with the field EventType and more fields that depend on the type; see docs/events.md for all of them. persistent: keep waiting after the first time. Returns a number for KillEvent.

    Example (CFP_GiselleRescue.lua):
    ```lua
    Util.CreateEvent(tCombatExit, "CFP_GiselleRescue.SmokerDoPath", self, {true, x, y, z})
    ```
]]
---@param event ScriptEvent # a table with the field EventType and more fields that depend on the type; see docs/events.md for all of them
---@param callback string # the function to call, as "Module.Function"
---@param self? table # given to your function as its first value
---@param data? table # a list; its values are given to your function at the end
---@param persistent? boolean # keep waiting after the first time
---@return integer
function Util.CreateEvent(event, callback, self, data, persistent)
end

--[[
    Starts an execution: the shooter kills the victims (a list of handles). executionType is one of the cEXECUTION_ values. The callback runs at the end.

    Example (Paris_3_Mission_1.lua):
    ```lua
    Util.CreateExecutionScene(hExeNazi, {hRSVic, hRSVic2}, cEXECUTION_ONEBYONE_STANDING, "Paris_3_Mission_1.ExecutionEnd", self,
        {hExeNazi, hRSVic, hRSVic2})
    ```
]]
---@param shooter Handle
---@param victims table
---@param executionType ExecutionType # one of the cEXECUTION_ values
---@param callback? string # the function to call, as "Module.Function"
---@param self? table # given to your function as its first value
---@param data? table # a list; its values are given to your function at the end
function Util.CreateExecutionScene(shooter, victims, executionType, callback, self, data)
end

--[[
    Creates an explosion at a position, for example "Explosion_Large".

    Example (Paris_5_Mission_3.lua):
    ```lua
    Util.CreateExplosion("Explosion_SAB_DynamiteFuse", -1365, 69, 335)
    ```
]]
---@param blueprint string
---@param x number # position
---@param y number # position (height)
---@param z number # position
function Util.CreateExplosion(blueprint, x, y, z)
end

--[[
    DEBUG FUNCTION of the streaming system.
]]
function Util.DEBUGClearStreamblockChangeListTree()
end

--[[
    Stops the player from putting on disguises, or allows it.

    Example (RewardsManager.lua):
    ```lua
    Util.DisableDisguising(SabTask._tMiscSaveTable.bDisableDisguising)
    ```
]]
---@param disable boolean
function Util.DisableDisguising(disable)
end

--[[
    Hides the icon of a shopkeeper on the minimap, or shows it again.

    Example (Act_3_Mission_2.lua):
    ```lua
    Util.DisableShopKeeperBlip("PARIS\\area03\\catacombs\\hq\\Spore_RS_Shopkeeper", true)
    ```
]]
---@param shopkeeper string
---@param disable boolean
function Util.DisableShopKeeperBlip(shopkeeper, disable)
end

--[[
    Shows a letter to the player. messageType is one of the cMESSAGETYPE_ values. The callback runs when they close it.

    Example (P1FP_Traitor.lua):
    ```lua
    Util.DisplayMissionMessage("P1FP_Traitor_Text.NoteSnitch", cMESSAGETYPE_PAPER, "Note_Snitch_1", "P1FP_Traitor.EnableNewObjective", self)
    ```
]]
---@param title string
---@param messageType MissionMessageType # one of the cMESSAGETYPE_ values
---@param textId string
---@param callback? string # the function to call, as "Module.Function"
---@param self? table # given to your function as its first value
---@param data? table # a list; its values are given to your function at the end
function Util.DisplayMissionMessage(title, messageType, textId, callback, self, data)
end

--[[
    DOES NOTHING in the released game.

    Was meant to print all events.
]]
---@deprecated
function Util.DumpEvents()
end

--[[
    Turns the small events in the streets on or off.

    Example (Paris_1_Mission_6.lua):
    ```lua
    Util.EnableAmbientEvents(false)
    ```
]]
---@param enable boolean
function Util.EnableAmbientEvents(enable)
end

--[[
    Turns the birds on or off.

    Example (Act_3_Mission_5.lua):
    ```lua
    Util.EnableBirds(false)
    ```
]]
---@param enable boolean
function Util.EnableBirds(enable)
end

--[[
    Turns the "bridge killers" on or off.
]]
---@param enable boolean
function Util.EnableBridgeKillers(enable)
end

--[[
    Turns the tutorials that come by themselves on or off.
]]
---@param enable boolean
function Util.EnableDynamicTutorialSystem(enable)
end

--[[
    Turns the marching soldiers on or off.

    Example (Act_3_Mission_1.lua):
    ```lua
    Util.EnableGooseSteppers(false)
    ```
]]
---@param enable boolean
function Util.EnableGooseSteppers(enable)
end

--[[
    Turns the small zeppelin on or off.

    Example (Act_1_BarFight.lua):
    ```lua
    Util.EnableMiniZep(false)
    ```
]]
---@param enable boolean
function Util.EnableMiniZep(enable)
end

--[[
    Sets whether the small zeppelin shoots.

    Example (Act_3_Mission_2.lua):
    ```lua
    Util.EnableMiniZepShooting(false)
    ```
]]
---@param enable boolean
function Util.EnableMiniZepShooting(enable)
end

--[[
    Turns the roads in a region on or off.

    Example (P1FP_MadBomber01.lua):
    ```lua
    Util.EnableRoadsInRegion(true, "Missions\\freeplay\\p1\\mis_lava_east\\main\\PT_Traffic")
    ```
]]
---@param enable boolean
---@param trigger Handle|string
function Util.EnableRoadsInRegion(enable, trigger)
end

--[[
    Turns the sidewalks in a region on or off.

    Example (Paris_1_Mission_1.lua):
    ```lua
    Util.EnableSidewalksInRegion(true, "Missions\\paris_1\\mission_1\\dynodepot\\PT_CivsOff")
    ```
]]
---@param enable boolean
---@param trigger string
function Util.EnableSidewalksInRegion(enable, trigger)
end

--[[
    Turns the spawn points of pedestrians in a region on or off.
]]
---@param enable boolean
---@param trigger string
function Util.EnableSporesInRegion(enable, trigger)
end

--[[
    Turns the pedestrians the game spawns by itself on or off.

    Example (InteriorManager.lua):
    ```lua
    Util.EnableSuperSpores(not bDisableSuperSpores)
    ```
]]
---@param enable boolean
function Util.EnableSuperSpores(enable)
end

--[[
    Turns a tutorial on or off, by its text ID, for example "TutorialTip_Text.Weapon_Grenade", or its number (0 to 48).

    Example (Paris_1_Mission_1.lua):
    ```lua
    Util.EnableTutorial("TutorialTip_Text.Clambering_Drop", true, -1, true)
    ```
]]
---@param tutorial string|integer
---@param enable? boolean
function Util.EnableTutorial(tutorial, enable)
end

--[[
    Turns street vendors on or off.
]]
---@param enable boolean
function Util.EnableVendors(enable)
end

--[[
    Brings the player into an interior. door: the locator through which they leave later. The third value is a callback, or a bool with which the scripts leave out the fade at the end.

    Example (Belle_Interior_Destroyed.lua):
    ```lua
    Util.EnterInterior("Belle_Destroyed", sLocator, bDisableFadeIn)
    ```
]]
---@param interior string
---@param door? string # the locator through which they leave later
---@param callbackOrOption? string|boolean
---@param selfOrOption? table|boolean
---@param data? table # a list; its values are given to your function at the end
function Util.EnterInterior(interior, door, callbackOrOption, selfOrOption, data)
end

--[[
    Brings the player out of an interior, to the locator door.

    Example (RedOx_Interior.lua):
    ```lua
    Util.ExitInterior("RedOx", sLocator, bDisableFadeIn, bDisableFadeOut)
    ```
]]
---@param interior string
---@param door? string
---@param option1? boolean # meaning unknown
---@param option2? boolean # meaning unknown
function Util.ExitInterior(interior, door, option1, option2)
end

--[[
    Finds a place near a position where someone can spawn: x, y, z, or nil if there is none. minDistance can be at most 5.

    Example (Formation.lua):
    ```lua
    local nSpawnX, nSpawnY, nSpawnZ = Util.FindSafeSpawnPoint(nLeaderX, nLeaderY, nLeaderZ, 2, 10)
    ```
]]
---@param x number # position
---@param y number # position (height)
---@param z number # position
---@param minDistance number
---@param maxDistance number
---@return number?
---@return number?
---@return number?
function Util.FindSafeSpawnPoint(x, y, z, minDistance, maxDistance)
end

--[[
    Finds a locator of the list that the player doesn't see. The answer comes to your callback.
]]
---@param locators table
---@param callback string # the function to call, as "Module.Function"
---@param self? table # given to your function as its first value
---@param data? table # a list; its values are given to your function at the end
function Util.FindUnseenPtFromList(locators, callback, self, data)
end

--[[
    Makes the small zeppelin always aim at the player.
]]
---@param enable boolean
function Util.ForceMiniZepTargetPlayer(enable)
end

--[[
    Stops the small zeppelin in its place, or lets it go on.

    Example (Act_3_Mission_2.lua):
    ```lua
    Util.FreezeMiniZep(false)
    ```
]]
---@param freeze boolean
function Util.FreezeMiniZep(freeze)
end

--[[
    Returns the handle for a name without checking whether something has this name.

    Example (AmbientRubberStamp.lua):
    ```lua
    local hSupDropCatTag = Util.GetCRC("fp_amb_p3_supplydrop_46")
    ```
]]
---@param text string
---@return Handle
function Util.GetCRC(text)
end

--[[
    Returns true if a control is disabled.
]]
---@param control string
---@return boolean
function Util.GetDisableControls(control)
end

--[[
    Returns a list of everything in an edit node.

    Example (Act_1_Farm.lua):
    ```lua
    tNodeContents = Util.GetEditNodeContents(sNode)
    ```
]]
---@param node string
---@return table
function Util.GetEditNodeContents(node)
end

--[[
    Returns the time of the game in seconds.

    Example (Checkpoint.lua):
    ```lua
    self.nLastNPCConfrontTime = Util.GetGameTime()
    ```
]]
---@return number
function Util.GetGameTime()
end

--[[
    Returns the handle of an object, person, trigger region, zone or melee move with this name, or nil if it isn't loaded. "Saboteur" is the player.

    Example (Act_1_BarFight.lua):
    ```lua
    Util.GetHandleByName("Missions\\act_1\\barfight\\main\\LOC_SeanStart")
    ```
]]
---@param name string
---@return Handle?
function Util.GetHandleByName(name)
end

--[[
    Returns the number behind a handle.

    Example (TipsLib.lua):
    ```lua
    local data = Util.GetIntFromHandle(a_hObject)
    ```
]]
---@param object Handle
---@return integer
function Util.GetIntFromHandle(object)
end

--[[
    Returns the name of the interior with this script, or nil.

    Example (DoorTeleporter.lua):
    ```lua
    local interiorname = Util.GetInteriorNameByScript(self.SMEDTable.SetupScript)
    ```
]]
---@param script string
---@return string?
function Util.GetInteriorNameByScript(script)
end

--[[
    Returns the script of an interior, or nil.

    Example (InteriorManager.lua):
    ```lua
    local sScript = Util.GetInteriorScriptByName(sInterior)
    ```
]]
---@param interior string
---@return string?
function Util.GetInteriorScriptByName(interior)
end

--[[
    DOES NOTHING in the released game.

    Was meant to return the name of an object. Always returns nil.

    Example (TriggerWatcher.lua):
    ```lua
    Util.GetNameFromHandle(self.hActorToWatchFor)
    ```
]]
---@deprecated
---@param object Handle
---@return nil
function Util.GetNameFromHandle(object)
end

--[[
    Returns the name of the interior the player is in, or nil.

    Example (InteriorManager.lua):
    ```lua
    local sCodePlayersInterior = Util.GetPlayersInterior()
    ```
]]
---@return string?
function Util.GetPlayersInterior()
end

--[[
    Returns the point of a road the player looks at: x, y, z.
]]
---@return number
---@return number
---@return number
function Util.GetPointInViewOnRoad()
end

--[[
    Returns the difficulty for races.

    Example (FP_Paris_Qualifier.lua):
    ```lua
    local iDifficulty = Util.GetRaceDifficulty()
    ```
]]
---@return integer
function Util.GetRaceDifficulty()
end

--[[
    Returns the script number the game was started with.
]]
---@return number
function Util.GetScriptArgNum()
end

--[[
    Returns the time of day as a table with the fields Day, Hour, Minute and Second.

    Example (AAManager.lua):
    ```lua
    local tCurrentTime = Util.GetTime()
    ```
]]
---@return table
function Util.GetTime()
end

--[[
    Returns true if a headquarters is unlocked.
]]
---@param hq string
---@return boolean
function Util.HQIsUnlocked(hq)
end

--[[
    Allows a headquarters in any case.

    Example (SOE_Zeppelin.lua):
    ```lua
    Util.HQSetAllowedOverride(_cHQ_CHURCH, true)
    ```
]]
---@param hq string
---@param allowed boolean
function Util.HQSetAllowedOverride(hq, allowed)
end

--[[
    Shows or hides a headquarters on the minimap.

    Example (RewardsManager.lua):
    ```lua
    Util.HQSetOnMiniMap(tUnlocked.HQBlip, tUnlocked.Unlocked)
    ```
]]
---@param hq string
---@param show boolean
function Util.HQSetOnMiniMap(hq, show)
end

--[[
    Unlocks or locks a headquarters.

    Example (RewardsManager.lua):
    ```lua
    Util.HQSetUnlocked(HQ, tUnlocked.Unlocked)
    ```
]]
---@param hq string
---@param unlocked boolean
function Util.HQSetUnlocked(hq, unlocked)
end

--[[
    Hides a building in the far distance.
]]
---@param mesh string
function Util.HideVeryFarSceneMesh(mesh)
end

--[[
    DOES NOTHING in the released game.

    Was meant to start the mission list of the debug menu.
]]
---@deprecated
function Util.InitMissionList()
end

--[[
    Changes whether the player is teleported when an interior is loaded.

    Example (InteriorManager.lua):
    ```lua
    Util.InteriorLoadSetDisableTeleport()
    ```
]]
function Util.InteriorLoadSetDisableTeleport()
end

--[[
    Returns true if an achievement is unlocked.
]]
---@param name string
---@param achievement integer
---@param value? integer
---@return boolean
function Util.IsAchievementGranted(name, achievement, value)
end

--[[
    Returns true if an edit node is loaded.

    Example (Act_3_Mission_2.lua):
    ```lua
    Util.IsBlockLoaded("FranceEditNodesMissionsAct_3Mission_2level_1.wsd")
    ```
]]
---@param node string
---@return boolean
function Util.IsBlockLoaded(node)
end

--[[
    Returns true if the edit nodes with a tag are loaded.

    Example (P1FP_KillCourtyard01.lua):
    ```lua
    Util.IsCustomTagLoaded("P1FP_KillCourtyard01_fx")
    ```
]]
---@param tag string
---@return boolean
function Util.IsCustomTagLoaded(tag)
end

--[[
    Returns true during the day.
]]
---@return boolean
function Util.IsDaytime()
end

--[[
    Returns true if the handle belongs to something that exists. Works for all kinds of handles.

    Example (Paris_3_Mission_1.lua):
    ```lua
    Util.IsHandleValid(Handle("PARIS\\area03\\catacombs\\inteior\\room_3\\Catacomb_Planks(1)"))
    ```
]]
---@param handle Handle
---@return boolean
function Util.IsHandleValid(handle)
end

--[[
    Returns true if the interior can be used.

    Example (DoorTeleporter.lua):
    ```lua
    Util.IsInteriorEnabled(interiorname)
    ```
]]
---@param interior string
---@return boolean
function Util.IsInteriorEnabled(interior)
end

--[[
    Returns true while the world is loading.

    Example (Main_Saboteur_Game.lua):
    ```lua
    Util.IsLoadingFrance()
    ```
]]
---@return boolean
function Util.IsLoadingFrance()
end

--[[
    Returns true if the handle belongs to an object that exists.

    Example (Act_1_GetCaught.lua):
    ```lua
    Util.IsObjectHandleValid(self.hDierker)
    ```
]]
---@param handle Handle
---@return boolean
function Util.IsObjectHandleValid(handle)
end

--[[
    Returns true if the player is in an interior.

    Example (InteriorManager.lua):
    ```lua
    Util.IsPlayerInInterior()
    ```
]]
---@return boolean
function Util.IsPlayerInInterior()
end

--[[
    Stops all "On..." events of an object.

    Example (AmbientTankPatrol.lua):
    ```lua
    Util.KillAllEvents(hPilot)
    ```
]]
---@param object Handle
function Util.KillAllEvents(object)
end

--[[
    Stops an event, by the number CreateEvent returned or by its EventName.

    Example (InteriorManager.lua):
    ```lua
    Util.KillEvent(InteriorManager._eGlobalEscalationFreeEvent)
    ```
]]
---@param event integer|string
function Util.KillEvent(event)
end

--[[
    Destroys the small zeppelin.

    Example (Act_3_Mission_2.lua):
    ```lua
    Util.KillMiniZep()
    ```
]]
function Util.KillMiniZep()
end

--[[
    Ends a mission started with NewMission.
]]
---@param mission Handle
function Util.KillMission(mission)
end

--[[
    Shoots the last plane down that was added.
]]
function Util.KillPlane()
end

--[[
    Loads a group of animations, for example "belle".

    Example (LaVillette_Interior.lua):
    ```lua
    Util.LoadAnimGroup("la_villette")
    ```
]]
---@param group string
function Util.LoadAnimGroup(group)
end

--[[
    Loads a dynamic node, for example "end_credits". The callback runs when it is there.

    Example (Act_1_Race.lua):
    ```lua
    Util.LoadDynamicNode("end_credits", "Act_1_Race.TASK_Credits", self)
    ```
]]
---@param node string
---@param callback? string # the function to call, as "Module.Function"
---@param self? table # given to your function as its first value
---@param data? table # a list; its values are given to your function at the end
function Util.LoadDynamicNode(node, callback, self, data)
end

--[[
    Loads all edit nodes with a tag, for example "A1M1_RACE_PIT".

    Example (P1FP_NaziParty.lua):
    ```lua
    Util.LoadStaticENTag("p1fp_naziwedding_hidebenches", true)
    ```
]]
---@param tag string
---@param option? boolean # meaning unknown
function Util.LoadStaticENTag(tag, option)
end

--[[
    Locks or unlocks the doors of an interior.
]]
---@param interior string
---@param lock boolean
function Util.LockInteriorDoors(interior, lock)
end

--[[
    The game's own loader for require. Not meant to be called.
]]
---@param module string
---@return string
function Util.LuaHook_Require(module)
end

--[[
    Calls your function at once if there is an alarm.

    Example (WRAPPER_Event.lua):
    ```lua
    Util.MakeEscalationCallback(a_sCallbackFunction, self, a_tUserTable)
    ```
]]
---@param callback string # the function to call, as "Module.Function"
---@param self? table # given to your function as its first value
---@param data? table # a list; its values are given to your function at the end
function Util.MakeEscalationCallback(callback, self, data)
end

--[[
    Tells the game that the mission is complete.

    Example (SabTaskMission.lua):
    ```lua
    Util.MissionComplete()
    ```
]]
function Util.MissionComplete()
end

--[[
    Lets the mission fail, with the text of the reason.

    Example (SabTask.lua):
    ```lua
    Util.MissionFail(sFailMessage)
    ```
]]
---@param textId? string
function Util.MissionFail(textId)
end

--[[
    Starts a script module as a mission and returns its handle.

    Example (Saboteur.lua):
    ```lua
    self.hDemoManager = Util.NewMission("AprilDemo", "AprilDemo")
    ```
]]
---@param name string
---@param script string
---@return Handle?
function Util.NewMission(name, script)
end

--[[
    Pauses the world (true) or lets it go on (false).

    Example (Act_3_Mission_1_E3.lua):
    ```lua
    Util.Pause(false)
    ```
]]
---@param pause boolean
function Util.Pause(pause)
end

--[[
    Loads a group of animations ahead of time.
]]
---@param group string
function Util.PreloadAnimGroup(group)
end

--[[
    Shows a tutorial when there is room for it. time: seconds; -1 lets it stay, 0 means 10 seconds. After force you can give pairs of a button tag without the brackets (for example "SF1") and a bool (hold it).

    Example (Paris_1_Mission_1.lua):
    ```lua
    Util.QueueTutorial("TutorialTip_Text.Objective_Focus_Title", "TutorialTip_Text.Objective_Focus", -1, true, "FOB", true)
    ```
]]
---@param titleId string
---@param textId string
---@param time? number # seconds; -1 lets it stay, 0 means 10 seconds
---@param force? boolean
---@param ... any
function Util.QueueTutorial(titleId, textId, time, force, ...)
end

--[[
    Counts one more completed mission in the statistics.

    Example (RewardsManager.lua):
    ```lua
    Util.RecordMissionComplete()
    ```
]]
function Util.RecordMissionComplete()
end

--[[
    Saves the best time of a race in the statistics.
]]
---@param time number
---@param race integer
function Util.RecordRaceTime(time, race)
end

--[[
    Counts one more freed area in the statistics.
]]
function Util.RecordWTFZoneFlipped()
end

--[[
    Calls your function in every frame. Keep it short, and stop it with UnregisterLuaUpdate.

    Example (SabTaskObjectiveDeliver.lua):
    ```lua
    Util.RegisterLuaUpdate("SabTaskObjectiveDeliver.TaxiUpdateLoop", self)
    ```
]]
---@param callback string # the function to call, as "Module.Function"
---@param self? table # given to your function as its first value
---@param data? table # a list; its values are given to your function at the end
function Util.RegisterLuaUpdate(callback, self, data)
end

--[[
    DEBUG FUNCTION: loads the world's data again.
]]
function Util.ReloadAllWSDData()
end

--[[
    Removes a message added with AddMissionMessage.

    Example (SabTaskObjectiveInteract.lua):
    ```lua
    Util.RemoveAvailableMissionMessage(self:GetMyMissionName())
    ```
]]
---@param mission string
function Util.RemoveAvailableMissionMessage(mission)
end

--[[
    Takes an object out of the game's search grid, so that nothing finds it by its place.
]]
---@param object Handle
function Util.RemoveFromMultigrid(object)
end

--[[
    Removes the last plane that was added.
]]
function Util.RemovePlane()
end

--[[
    Loads a blueprint, so that it can be used at once later.

    Example (Paris_1_Mission_1B.lua):
    ```lua
    Util.RequestDynamicBlueprint("SmallRocket")
    ```
]]
---@param blueprint string
function Util.RequestDynamicBlueprint(blueprint)
end

--[[
    Loads or unloads a node of an interior.

    Example (LeHavreHQ_Interior.lua):
    ```lua
    Util.RequestNode("int_hotel_skylar", "LeHavre", _NODE_INTERIOR, false, false, false)
    ```
]]
---@param node string
---@param interior string
---@param priority? integer
---@param option? boolean # meaning unknown
---@param queued? boolean
---@param unload? boolean
---@param now? boolean
function Util.RequestNode(node, interior, priority, option, queued, unload, now)
end

--[[
    Lets the day pass at its normal speed again.

    Example (Act_1_GetCaught.lua):
    ```lua
    Util.ResetDayTimeScale()
    ```
]]
function Util.ResetDayTimeScale()
end

--[[
    Tells the game that a script is loaded.
]]
---@param name string
function Util.ScriptLoaded(name)
end

--[[
    Returns one random entry of a random object blueprint.
]]
---@param blueprint string
---@return Handle
function Util.SelectRandomBlueprint(blueprint)
end

--[[
    Counts something towards the perks, for example "FreeplayRaceWin".

    Example (AmbientRubberStamp.lua):
    ```lua
    Util.SendPerkMessage("AmbientFreeplayDestroyed")
    ```
]]
---@param name string
function Util.SendPerkMessage(name)
end

--[[
    Turns every single tutorial that comes by itself off.
]]
function Util.SetAllDynamicTutorialsToDisabled()
end

--[[
    Sets how many birds there are.
]]
---@param density number
function Util.SetBirdDensity(density)
end

--[[
    Sets how fast the day passes. 0 stops it.

    Example (SabTask.lua):
    ```lua
    Util.SetDayTimeScale(0)
    ```
]]
---@param scale number
function Util.SetDayTimeScale(scale)
end

--[[
    DOES NOTHING in the released game.

    Was meant to change the difficulty.
]]
---@deprecated
---@param value number
function Util.SetDifficultySkew(value)
end

--[[
    Disables the guns of the Aurora, or enables them.

    Example (Act_1_Race.lua):
    ```lua
    Util.SetDisableAuroraGuns(false)
    ```
]]
---@param disable? boolean
function Util.SetDisableAuroraGuns(disable)
end

--[[
    Disables or enables controls of the player. Either one control and true (disable) or false (enable), or a table such as { Fire = true, Sprint = false }. Names: Fire, Fire2, Grenade, WeakAttack, GrabAttack, GrabClamber, ReleaseClamber, Jump, Action, WeaponButton, AutoTarget, Zoom, Sprint, Sabotage, Sneak, Inventory, InventoryChange, FocusPressed, StealthKill, Running, walking, EnterExitVehicle, Gas, Brake, HandBreak, Nitrous, Honk, SeatCamToggle, TankFwd, TankRvrs, TankRecenterGun.

    Example (RewardsManager.lua):
    ```lua
    Util.SetDisableControls("StealthKill", SabTask._tMiscSaveTable.bDisableStealthKill)
    ```
]]
---@param control string|table
---@param disable? boolean
function Util.SetDisableControls(control, disable)
end

--[[
    Stops messengers from coming, or allows them.

    Example (E3_EiffelDemo.lua):
    ```lua
    Util.SetDisableMessengers(false)
    ```
]]
---@param disable boolean
function Util.SetDisableMessengers(disable)
end

--[[
    Calls your function when the player has put on a disguise.

    Example (Paris_1_Mission_1B.lua):
    ```lua
    Util.SetDisguiseCallback("Paris_1_Mission_1B.CompleteGetDisguise", self)
    ```
]]
---@param callback string # the function to call, as "Module.Function"
---@param self? table # given to your function as its first value
---@param data? table # a list; its values are given to your function at the end
function Util.SetDisguiseCallback(callback, self, data)
end

--[[
    Calls your function when the player's new clothes are loaded.

    Example (Connect_A1_M2c_JulesToTrack.lua):
    ```lua
    Util.SetDisguiseCompleteCallback("Connect_A1_M2c_JulesToTrack.CostumeReady", self)
    ```
]]
---@param callback string # the function to call, as "Module.Function"
---@param self? table # given to your function as its first value
---@param data? table # a list; its values are given to your function at the end
function Util.SetDisguiseCompleteCallback(callback, self, data)
end

--[[
    Calls your function when the player starts to put on a disguise.

    Example (P1FP_Traitor.lua):
    ```lua
    Util.SetDisguiseStartedCallback("P1FP_Traitor.SeanGetsDisguised", self)
    ```
]]
---@param callback string # the function to call, as "Module.Function"
---@param self? table # given to your function as its first value
---@param data? table # a list; its values are given to your function at the end
function Util.SetDisguiseStartedCallback(callback, self, data)
end

--[[
    Sets how important the textures of a person or vehicle are. Higher ones are loaded first; the scripts use 500 and 1500.

    Example (P3FP_FountainSniper.lua):
    ```lua
    Util.SetDynamicPriority("VH_NZ_CR_6WheelNaziLimo_htop_01", 15001)
    ```
]]
---@param blueprint string
---@param priority integer
---@param force? boolean
function Util.SetDynamicPriority(blueprint, priority, force)
end

--[[
    Turns the garages on or off.

    Example (RewardsManager.lua):
    ```lua
    Util.SetGarageEnable(true)
    ```
]]
---@param enable boolean
function Util.SetGarageEnable(enable)
end

--[[
    Sets the map of one floor of an interior: the heights it covers, its size and its position.

    Example (SabTaskGameMaster.lua):
    ```lua
    Util.SetInteriorFloorData(v.sName, j - 1, tFloorTable.fRangeLow, tFloorTable.fRangeHi, tFloorTable.fAreaSize,
        tFloorTable.fPosX, tFloorTable.fPosZ, tFloorTable.fDimension)
    ```
]]
---@param interior string
---@param floor integer
---@param rangeLow number
---@param rangeHigh number
---@param areaSize number
---@param x number # position
---@param z number # position
---@param value? number
function Util.SetInteriorFloorData(interior, floor, rangeLow, rangeHigh, areaSize, x, z, value)
end

--[[
    Sets the comments about the last mission.

    Example (RewardsManager.lua):
    ```lua
    Util.SetLastMissionChatter(SabTask._tMiscSaveTable.LastMissionChatter)
    ```
]]
---@param name string
function Util.SetLastMissionChatter(name)
end

--[[
    Calls your function when the player loses the disguise.

    Example (P1FP_Traitor.lua):
    ```lua
    Util.SetLostDisguiseCallback("P1FP_Traitor.LostDisguise", self)
    ```
]]
---@param callback string # the function to call, as "Module.Function"
---@param self? table # given to your function as its first value
---@param data? table # a list; its values are given to your function at the end
function Util.SetLostDisguiseCallback(callback, self, data)
end

--[[
    Sets the version of the script data in the saved game.
]]
---@param version integer
function Util.SetLuaSaveVersion(version)
end

--[[
    Makes the small zeppelin fly along a spline.

    Example (Paris_2_Mission_5.lua):
    ```lua
    Util.SetMiniZepSpline("Missions\\paris_2\\mission_5\\minizepp\\MobySpline")
    ```
]]
---@param spline string
---@param option? boolean # meaning unknown
function Util.SetMiniZepSpline(spline, option)
end

--[[
    Sets the number of missions for the statistics.

    Example (RewardsManager.lua):
    ```lua
    Util.SetNumMissions(_gNUMTOTALMISSIONS)
    ```
]]
---@param count integer
function Util.SetNumMissions(count)
end

--[[
    Sets the number of areas for the statistics.
]]
---@param count integer
function Util.SetNumWTFZones(count)
end

--[[
    With true the loading screen doesn't fade in by itself; your script does it.

    Example (SabTask.lua):
    ```lua
    Util.SetOverrideLoadScreenFadeIn(self.tSaveInfo.__bShouldOverrideFadeScreenOnLoad)
    ```
]]
---@param override boolean
function Util.SetOverrideLoadScreenFadeIn(override)
end

--[[
    Sets whether the player can earn a perk, for example "Perksv3.NotoriousTitle".

    Example (RewardsManager.lua):
    ```lua
    Util.SetPerkAvailable("Perksv3.FriendlyFireTitle", bEnable)
    ```
]]
---@param perk string
---@param available? boolean
function Util.SetPerkAvailable(perk, available)
end

--[[
    Sets the health of the last plane that was added.
]]
---@param health number
function Util.SetPlaneHealth(health)
end

--[[
    Tells the game whether the player is at a headquarters.

    Example (InteriorManager.lua):
    ```lua
    Util.SetPlayerAtHQ(false)
    ```
]]
---@param atHQ boolean
function Util.SetPlayerAtHQ(atHQ)
end

--[[
    Sets the current act.
]]
---@param act integer
function Util.SetPlayerCurrentAct(act)
end

--[[
    Sets the current mission shown for the saved game. "" removes it.

    Example (SabTaskMission.lua):
    ```lua
    Util.SetPlayerCurrentMission("")
    ```
]]
---@param textId string
function Util.SetPlayerCurrentMission(textId)
end

--[[
    Sets the last completed mission shown for the saved game.

    Example (SabTaskMission.lua):
    ```lua
    Util.SetPlayerLastCompletedMission(tConfig.sSaveMissionNameID)
    ```
]]
---@param textId string
function Util.SetPlayerLastCompletedMission(textId)
end

--[[
    Sets the headquarters where the player starts again. 0 removes it.

    Example (SabTaskMission.lua):
    ```lua
    Util.SetPlayerLastHQ(tConfig.sHQNextMissionStartPoint)
    ```
]]
---@param hq string|number
function Util.SetPlayerLastHQ(hq)
end

--[[
    Sets whether shops show goods that still need a perk.
]]
---@param locked boolean
function Util.SetShopDisplayLockedByPerks(locked)
end

--[[
    Turns the shops on or off.

    Example (Connect_AmbientFP.lua):
    ```lua
    Util.SetShopEnable(false)
    ```
]]
---@param enable boolean
function Util.SetShopEnable(enable)
end

--[[
    Sets the time of day.

    Example (TimerDestination.lua):
    ```lua
    Util.SetTime(TimerDestination.nHour, TimerDestination.nMinute)
    ```
]]
---@param hour number
---@param minute number
function Util.SetTime(hour, minute)
end

--[[
    Sets the speed of the game: 1 is normal, 0.5 half the speed.

    Example (Act_1_Escape.lua):
    ```lua
    Util.SetTimeScale(0.185)
    ```
]]
---@param scale number
function Util.SetTimeScale(scale)
end

--[[
    DEBUG FUNCTION: gives the player money and unlocks shop goods, or takes them again.
]]
---@param enable boolean
function Util.ShopMacro(enable)
end

--[[
    DOES NOTHING in the released game.

    Was meant to show the achievements.
]]
---@deprecated
function Util.ShowAchievements()
end

--[[
    Shows a building in the far distance.
]]
---@param mesh string
function Util.ShowVeryFarSceneMesh(mesh)
end

--[[
    Loads the node of a cinematic. The callback runs when it is there.

    Example (WorldSMEDNodes.lua):
    ```lua
    Util.SpawnCinematicNode(sNode, a_sCallbackFunction, self, tData)
    ```
]]
---@param node string
---@param callback? string # the function to call, as "Module.Function"
---@param self? table # given to your function as its first value
---@param data? table # a list; its values are given to your function at the end
function Util.SpawnCinematicNode(node, callback, self, data)
end

--[[
    Loads a delete node, which removes objects of the world.

    Example (SabTask.lua):
    ```lua
    Util.SpawnDeleteNode(sFullNode)
    ```
]]
---@param node string
function Util.SpawnDeleteNode(node)
end

--[[
    Loads an edit node, a part of the world such as "Missions\\act_1\\characters\\farm_jules.wsd". The callback runs when it is there.

    Example (__UtilFunctions.lua):
    ```lua
    Util.SpawnEditNode(sFullNode, a_sCallbackFunction, self, tData)
    ```
]]
---@param node string
---@param callback? string # the function to call, as "Module.Function"
---@param self? table # given to your function as its first value
---@param data? table # a list; its values are given to your function at the end
function Util.SpawnEditNode(node, callback, self, data)
end

--[[
    Spawns marching soldiers on a path.
]]
---@param path string
function Util.SpawnGooseSteppers(path)
end

--[[
    Loads the inside of a building. The callback runs when it is there.

    Example (__UtilFunctions.lua):
    ```lua
    Util.SpawnInterior(sNode, a_sCallbackFunction, self, tData)
    ```
]]
---@param node string
---@param callback? string # the function to call, as "Module.Function"
---@param self? table # given to your function as its first value
---@param data? table # a list; its values are given to your function at the end
function Util.SpawnInterior(node, callback, self, data)
end

--[[
    Fires a rocket from one position to another, for example "SmallRocket". Load its blueprint first with RequestDynamicBlueprint.

    Example (Act_3_Mission_2.lua):
    ```lua
    Util.SpawnRocket("SmallRocket", x, y + 3, z, X, Y, Z)
    ```
]]
---@param blueprint string
---@param x number # position
---@param y number # position (height)
---@param z number # position
---@param targetX number
---@param targetY number
---@param targetZ number
function Util.SpawnRocket(blueprint, x, y, z, targetX, targetY, targetZ)
end

--[[
    Starts the slow motion camera on a target.
]]
---@param target string
---@param setting string
---@param option boolean # meaning unknown
function Util.StartSlowMotionCamera(target, setting, option)
end

--[[
    Changes all people of one blueprint into another.
]]
---@param old string
---@param new string
function Util.SwapBlueprint(old, new)
end

--[[
    Turns the AI's fence (an area people don't walk into) at a position on or off.
]]
---@param x number # position
---@param y number # position (height)
---@param z number # position
---@param enable boolean
function Util.SwitchFence(x, y, z, enable)
end

--[[
    Moves the small zeppelin to an object.

    Example (Act_3_Mission_2.lua):
    ```lua
    Util.TeleportMiniZep(hLocoZeppelin)
    ```
]]
---@param target Handle
function Util.TeleportMiniZep(target)
end

--[[
    A leftover test function.

    Example (Shopkeeper.lua):
    ```lua
    Util.TestTest()
    ```
]]
---@param value integer
function Util.TestTest(value)
end

--[[
    Unloads a group of animations.

    Example (LaVillette_Interior.lua):
    ```lua
    Util.UnloadAnimGroup("la_villette")
    ```
]]
---@param group string
function Util.UnloadAnimGroup(group)
end

--[[
    Unloads the node of a cinematic.

    Example (Connect_ST_405_BackToSaarbruken.lua):
    ```lua
    Util.UnloadCinematicNode("405_cina_flight")
    ```
]]
---@param node string
function Util.UnloadCinematicNode(node)
end

--[[
    Unloads a dynamic node.

    Example (Act_1_Race.lua):
    ```lua
    Util.UnloadDynamicNode("end_credits")
    ```
]]
---@param node string
function Util.UnloadDynamicNode(node)
end

--[[
    Unloads an edit node. now is true by default. With false the node is only given free; disperse then lets its people walk away.

    Example (Act_1_GetCaught.lua):
    ```lua
    Util.UnloadEditNode("Missions\\act_1\\getcaught\\main.wsd", true, false)
    ```
]]
---@param node string
---@param now? boolean
---@param disperse? boolean
function Util.UnloadEditNode(node, now, disperse)
end

--[[
    Unloads the inside of a building.

    Example (__UtilFunctions.lua):
    ```lua
    Util.UnloadInterior(sNode)
    ```
]]
---@param node string
function Util.UnloadInterior(node)
end

--[[
    Unloads all edit nodes with a tag.

    Example (Act_3_Mission_1.lua):
    ```lua
    Util.UnloadStaticENTag("GrandPrix_B", false, true)
    ```
]]
---@param tag string
---@param force? boolean
---@param option? boolean # meaning unknown
function Util.UnloadStaticENTag(tag, force, option)
end

--[[
    Unlocks an achievement.

    Example (AchievementsManager.lua):
    ```lua
    Util.UnlockAchievement(i - 1)
    ```
]]
---@param achievement integer
---@return boolean
function Util.UnlockAchievement(achievement)
end

--[[
    Unlocks all achievements.
]]
function Util.UnlockAllAchievements()
end

--[[
    Unlocks the goods of the garages with a label.
]]
---@param label string
function Util.UnlockGarageLabel(label)
end

--[[
    Unlocks a level of a perk.
]]
---@param perk integer
---@param level integer
---@param option? boolean # meaning unknown
function Util.UnlockPerk(perk, level, option)
end

--[[
    Unlocks the reward of a perk.
]]
---@param reward string|integer
---@param option? boolean # meaning unknown
function Util.UnlockPerkReward(reward, option)
end

--[[
    Unlocks the goods of the shops with a label, for example "Shop_Tier1".

    Example (RewardsManager.lua):
    ```lua
    Util.UnlockShopLabel("Shop_Santos", false)
    ```
]]
---@param label string
---@param unlock? boolean
function Util.UnlockShopLabel(label, unlock)
end

--[[
    Unlocks or locks a strike.

    Example (RewardsManager.lua):
    ```lua
    Util.UnlockStrike(c_Strike, true)
    ```
]]
---@param strike integer
---@param unlock boolean
function Util.UnlockStrike(strike, unlock)
end

--[[
    Stops calling a function registered with RegisterLuaUpdate.

    Example (Paris_1_Mission_1B.lua):
    ```lua
    Util.UnregisterLuaUpdate("Paris_1_Mission_1B.UpdateListenForWeaponFire")
    ```
]]
---@param callback string # the function to call, as "Module.Function"
function Util.UnregisterLuaUpdate(callback)
end

--[[
    Calls a function of the object's script module, by name.
]]
---@param event string
---@param object Handle
function Util.UserEvent(event, object)
end
