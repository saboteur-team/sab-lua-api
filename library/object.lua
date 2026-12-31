---@meta

--[[
    Everything in the world: position, health, spawning, doors and spawners.
]]
---@class Object
Object = {}

--[[
    Uses an animated object, for example opens a closed door or starts a machine.

    Example (ScriptSequence.lua):
    ```lua
    Object.Actuate(ScriptSequence.CheckForHandle(tCommandParameters[1]), true)
    ```
]]
---@param object Handle
---@param option? boolean # meaning unknown
function Object.Actuate(object, option)
end

--[[
    Creates a spawner at a position.
]]
---@param blueprint string
---@param x number # position
---@param y number # position (height)
---@param z number # position
---@param angle number # direction in degrees
function Object.CreateSpawner(blueprint, x, y, z, angle)
end

--[[
    Removes an object. distance: wait until the player is that far away, -1 for any distance. checkVisible: wait until the player doesn't see it (default true). A person can leave first: true as 4th value sends them to a place nearby (5th: run), or give a position as 4th to 6th value (7th: run).

    Example (ScriptSequence.lua):
    ```lua
    Object.Despawn(a_EntitySelf.hController, tCommandParameters[1], true)
    ```
]]
---@param object Handle
---@param distance? number # wait until the player is that far away, -1 for any distance
---@param checkVisible? boolean # wait until the player doesn't see it (default true)
---@param walkAwayOrX? boolean|number
---@param runOrY? boolean|number
---@param z? number # position
---@param run? boolean
function Object.Despawn(object, distance, checkVisible, walkAwayOrX, runOrY, z, run)
end

--[[
    Starts or stops the animation of an animated prop, or of one part of it.

    Example (ScriptSequence.lua):
    ```lua
    Object.EnableAnimatedPropPart(a_EntitySelf.hController, tCommandParameters[1], tCommandParameters[2])
    ```
]]
---@param object Handle
---@param enable? boolean
---@param part? string
function Object.EnableAnimatedPropPart(object, enable, part)
end

--[[
    Turns a spawner on or off.

    Example (HumanSpawner.lua):
    ```lua
    Object.EnableSpawner(self.t_SpawnerLists[i], false)
    ```
]]
---@param spawner Handle
---@param enable boolean
function Object.EnableSpawner(spawner, enable)
end

--[[
    Closes a door or gate.

    Example (Act_3_Mission_5.lua):
    ```lua
    Object.ForceClose(hDoor, true)
    ```
]]
---@param door Handle
---@param option? boolean # meaning unknown
function Object.ForceClose(door, option)
end

--[[
    Opens a door or gate.

    Example (Connect_JulesisDeadCin.lua):
    ```lua
    Object.ForceOpen(hSeansDoor, true)
    ```
]]
---@param door Handle
---@param option? boolean # meaning unknown
function Object.ForceOpen(door, option)
end

--[[
    Returns the direction the object faces, in degrees.

    Example (SOE_2_Mission_2.lua):
    ```lua
    local rot = Object.GetAngle(Util.GetHandleByName(t_s_loclist[nCounter]))
    ```
]]
---@param object Handle
---@return number
function Object.GetAngle(object)
end

--[[
    Returns a list of all attraction points of an object.

    Example (Paris_1_Mission_1.lua):
    ```lua
    local tSaboPt = Object.GetAttrPtAttachments(Util.GetHandleByName(self.sSaboTruck))
    ```
]]
---@param object Handle
---@return table
function Object.GetAttrPtAttachments(object)
end

--[[
    Returns the bone at the front or the rear of a train carriage to which people jump (see Actor.PlayAnimationToBone).

    Example (SOE_2_Mission_2.lua):
    ```lua
    local hBone = Object.GetBoneHandleFromCarriage(self.tCarriageHandles[nCarriage], bfront)
    ```
]]
---@param carriage Handle
---@param front boolean
---@return Handle
function Object.GetBoneHandleFromCarriage(carriage, front)
end

--[[
    Returns the distance between an object and another object or a position (x, y, z).

    Example (P1FP_Traitor.lua):
    ```lua
    local nDist = Object.GetDistance(self.hGeneral, x, y, z)
    ```
]]
---@param object Handle
---@param target Handle|number
---@param y? number # position (height)
---@param z? number # position
---@return number
function Object.GetDistance(object, target, y, z)
end

--[[
    Returns the current health.

    Example (SOE_Zeppelin.lua):
    ```lua
    self.tInfo.TruckMaxHealth = Object.GetHealth(Handle(self.tInfo.Truck))
    ```
]]
---@param object Handle
---@return number
function Object.GetHealth(object)
end

--[[
    Returns the health the object has when it is undamaged.

    Example (P1FP_EustacheSniper.lua):
    ```lua
    self.nTargetMaxHealth = Object.GetMaxHealth(self.hTargetCollaborator)
    ```
]]
---@param object Handle
---@return number
function Object.GetMaxHealth(object)
end

--[[
    Returns a list of all objects with a label (see Actor.SetLabel) around an object or a position (x, y, z).

    Example (Paris_1_Mission_6.lua):
    ```lua
    local tEngineers = Object.GetObjectsWithLabel(hLoc, 4, sEngineerLabel)
    ```
]]
---@param center Handle
---@param radius number
---@param label string
---@overload fun(x: number, y: number, z: number, radius: number, label: string): table
---@return table
function Object.GetObjectsWithLabel(center, radius, label)
end

--[[
    Returns the position of an object: x, y, z. y is the height.

    Example (SOE_Zeppelin.lua):
    ```lua
    local x, y, z = Object.GetPosition(Util.GetHandleByName("Saboteur"))
    ```
]]
---@param object Handle
---@return number
---@return number
---@return number
function Object.GetPosition(object)
end

--[[
    Returns true if the object is alive or not destroyed.

    Example (Act_3_Mission_2.lua):
    ```lua
    Object.IsAlive(Handle("Missions\\act_3\\mission_2\\dierker\\CH_NZ_Dierker"))
    ```
]]
---@param object Handle
---@return boolean
function Object.IsAlive(object)
end

--[[
    Returns true if the object is an attraction point.

    Example (SabTaskObjectiveInteract.lua):
    ```lua
    local bIsAttrPt = Object.IsAttrPt(hInterActor)
    ```
]]
---@param object Handle
---@return boolean
function Object.IsAttrPt(object)
end

--[[
    Returns true if the object is dead or destroyed.

    Example (MgrHarasser.lua):
    ```lua
    self.bHarasserIsDead = Object.IsDead(self.uHarasser)
    ```
]]
---@param object Handle
---@return boolean
function Object.IsDead(object)
end

--[[
    Returns true if the door is completely open.

    Example (Paris_2_Mission_5.lua):
    ```lua
    Object.IsDoorOpen(Handle(self.tInfo.ExteriorElevatorDoor))
    ```
]]
---@param door Handle
---@return boolean
function Object.IsDoorOpen(door)
end

--[[
    Returns true if the object is a person.

    Example (Act_1_Farm.lua):
    ```lua
    Object.IsHuman(hThing)
    ```
]]
---@param object Handle
---@return boolean
function Object.IsHuman(object)
end

--[[
    Returns true if SetInvincibleToAI is on.

    Example (__UtilFunctions.lua):
    ```lua
    Object.IsInvincibleToAI(hObj)
    ```
]]
---@param object Handle
---@return boolean
function Object.IsInvincibleToAI(object)
end

--[[
    Returns true if the object is a vehicle.

    Example (SabTaskObjectiveDeliver.lua):
    ```lua
    Object.IsVehicle(Handle(obj))
    ```
]]
---@param object Handle
---@return boolean
function Object.IsVehicle(object)
end

--[[
    Kills a person or destroys an object.

    Example (DestructionSequence.lua):
    ```lua
    Object.Kill(DestructionSequence.CheckForHandle(tCommandParameters[1]))
    ```
]]
---@param object Handle
function Object.Kill(object)
end

--[[
    Attaches a locator to another object, so that it moves with it.

    Example (Act_1_Escape.lua):
    ```lua
    Object.LocatorSetParent(hTarget, hParent)
    ```
]]
---@param locator Handle
---@param parent Handle
function Object.LocatorSetParent(locator, parent)
end

--[[
    Like PlayerTeleportToPos, but to a locator object, and fadeIn is true by default.

    Example (Connect_ST_325_Escape.lua):
    ```lua
    Object.PlayerTeleportToLocator(hLoc, false, false, "Connect_ST_325_Escape.PreCin", self)
    ```
]]
---@param locator Handle
---@param fadeIn? boolean
---@param quickFade? boolean
---@param callback? string # the function to call, as "Module.Function"
---@param self? table # given to your function as its first value
---@param data? table # a list; its values are given to your function at the end
---@overload fun(locator: Handle, callback?: string, self?: table, data?: table)
function Object.PlayerTeleportToLocator(locator, fadeIn, quickFade, callback, self, data)
end

--[[
    Teleports the player, with a fade and loading of the area. fadeIn: fade back in on arrival (default false); without it the script has to do that. quickFade: a shorter fade. The callback runs when the player has arrived.

    Example (Teleporter.lua):
    ```lua
    Object.PlayerTeleportToPos(x, y, z, rot, true, "Teleporter.CleanUp", self)
    ```
]]
---@param x number # position
---@param y number # position (height)
---@param z number # position
---@param angle number # direction in degrees
---@param fadeIn? boolean # fade back in on arrival (default false); without it the script has to do that
---@param quickFade? boolean # a shorter fade
---@param callback? string # the function to call, as "Module.Function"
---@param self? table # given to your function as its first value
---@param data? table # a list; its values are given to your function at the end
---@overload fun(x: number, y: number, z: number, angle: number, callback?: string, self?: table, data?: table)
function Object.PlayerTeleportToPos(x, y, z, angle, fadeIn, quickFade, callback, self, data)
end

--[[
    Sets after how many seconds the door closes by itself.

    Example (Connect_JulesisDeadCin.lua):
    ```lua
    Object.SetDoorCloseDelay(hSeansDoor, 120)
    ```
]]
---@param door Handle
---@param time number
function Object.SetDoorCloseDelay(door, time)
end

--[[
    Sets the time in seconds until a grenade explodes.
]]
---@param grenade Handle
---@param time number
function Object.SetGrenadeToExplode(grenade, time)
end

--[[
    Sets the current health. Has no effect on something already dead.

    Example (DamageVehicle.lua):
    ```lua
    Object.SetHealth(hVehicle, Vehicle.GetSmokeThreshold(hVehicle) - 1)
    ```
]]
---@param object Handle
---@param health number
function Object.SetHealth(object, health)
end

--[[
    Protects the object from all damage.

    Example (Act_1_BarFight.lua):
    ```lua
    Object.SetInvincible(Util.GetHandleByName(self.sBarNaziStarter), false)
    ```
]]
---@param object Handle
---@param invincible boolean
function Object.SetInvincible(object, invincible)
end

--[[
    Protects the object from damage by AI characters; the player can still hurt it.

    Example (Paris_1_Mission_1B.lua):
    ```lua
    Object.SetInvincibleToAI(Util.GetHandleByName(self.tInfo.sLuc), true)
    ```
]]
---@param object Handle
---@param invincible boolean
function Object.SetInvincibleToAI(object, invincible)
end

--[[
    With true the physics doesn't move the object any more, it only follows animations and scripts.

    Example (Paris_2_Mission_5.lua):
    ```lua
    Object.SetKeyFramed(hObject, false)
    ```
]]
---@param object Handle|string
---@param keyFramed boolean
function Object.SetKeyFramed(object, keyFramed)
end

--[[
    Tells the game whether the player is on a mission. noWitnessEligible: finishing it without an alarm, or in disguise all the time, counts for the achievements.

    Example (SabTaskMission.lua):
    ```lua
    Object.SetOnActiveMission(hSab, bActive, bMissionNoWitnessEligible)
    ```
]]
---@param player Handle
---@param active boolean
---@param noWitnessEligible? boolean # finishing it without an alarm, or in disguise all the time, counts for the achievements
function Object.SetOnActiveMission(player, active, noWitnessEligible)
end

--[[
    Calls your function when the player puts a trap on the object.
]]
---@param object Handle
---@param callback string # the function to call, as "Module.Function"
---@param self? table # given to your function as its first value
---@param data? table # a list; its values are given to your function at the end
function Object.SetOnTrappedCallback(object, callback, self, data)
end

--[[
    Stops an object from registering its events with the game.

    Example (P1FP_Carbomb.lua):
    ```lua
    Object.SetShouldNeverRegisterGameObjectEvents(self.hTargetCar, true)
    ```
]]
---@param object Handle
---@param never boolean
function Object.SetShouldNeverRegisterGameObjectEvents(object, never)
end

--[[
    Spawns a person, a vehicle or another object from a blueprint, for example "Human_WM_Grunt" or "VH_CV_CR_Peugeot402_01". The object is created a little later: your callback receives a table, and its first value is the handle of the new object. The table objectSelf is given to the new object's script.

    Example (SimpleSpawner.lua):
    ```lua
    Object.Spawn(self.tSpawnBuffer[1].sBlueprintName, x, y, z, nRotation, tConfig, "SimpleSpawner._SpawnNextObject", self)
    ```
]]
---@param blueprint string
---@param x number # position
---@param y number # position (height)
---@param z number # position
---@param angle number # direction in degrees
---@param objectSelf? table
---@param callback? string # the function to call, as "Module.Function"
---@param self? table # given to your function as its first value
---@param data? table # a list; its values are given to your function at the end
---@param checkPlayerSight? boolean
function Object.Spawn(blueprint, x, y, z, angle, objectSelf, callback, self, data, checkPlayerSight)
end

--[[
    Creates an area people walk around.
]]
---@param x number # position
---@param y number # position (height)
---@param z number # position
---@param width number
---@param depth number
---@param angle number # direction in degrees
---@param callback? string # the function to call, as "Module.Function"
---@param self? table # given to your function as its first value
---@param data? table # a list; its values are given to your function at the end
function Object.SpawnAICrowdBlocker(x, y, z, width, depth, angle, callback, self, data)
end

--[[
    Spawns several objects at places the player doesn't see. locators is a list of up to 10 locators (handles or names). reuse: a place may be used more than once.

    Example (WRAPPER_Actor.lua):
    ```lua
    Object.SpawnFromList(a_sBlueprintName, 1, a_tLocatorList, false, nil, "_ACTOR_SpawnAtRandomLocatorAndAttack", nil, {hTarget})
    ```
]]
---@param blueprint string
---@param count integer
---@param locators table # a list of up to 10 locators (handles or names)
---@param reuse? boolean # a place may be used more than once
---@param objectSelf? table
---@param callback? string # the function to call, as "Module.Function"
---@param self? table # given to your function as its first value
---@param data? table # a list; its values are given to your function at the end
function Object.SpawnFromList(blueprint, count, locators, reuse, objectSelf, callback, self, data)
end

--[[
    Spawns a person in a seat of a vehicle, for example "PILOT" or "GUNNER".

    Example (Veh.lua):
    ```lua
    Object.SpawnInVehicle(a_vSpawnConfig, v, a_hVehicle, "Veh.OnOccupantSpawnsInVehicle", a_tSelf, {a_hVehicle})
    ```
]]
---@param blueprint string
---@param seat string
---@param vehicle Handle
---@param callback? string # the function to call, as "Module.Function"
---@param self? table # given to your function as its first value
---@param data? table # a list; its values are given to your function at the end
function Object.SpawnInVehicle(blueprint, seat, vehicle, callback, self, data)
end

--[[
    Spawns something on a road, at a distance from the given position, facing along the road.

    Example (Veh.lua):
    ```lua
    Object.SpawnOnRoad(Veh.Configs[a_cType].Blueprint, x, y, z, a_nDist, nil, "Veh._SpawnOnRoad", nil,
        {a_cType, a_vSpawnConfig, a_fCallback, a_tCallbackParams}, a_bLOSCheck)
    ```
]]
---@param blueprint string
---@param x number # position
---@param y number # position (height)
---@param z number # position
---@param distance number
---@param objectSelf? table
---@param callback? string # the function to call, as "Module.Function"
---@param self? table # given to your function as its first value
---@param data? table # a list; its values are given to your function at the end
---@param checkPlayerSight? boolean
function Object.SpawnOnRoad(blueprint, x, y, z, distance, objectSelf, callback, self, data, checkPlayerSight)
end

--[[
    Removes what the spawner has spawned.

    Example (Act_1_BarFight.lua):
    ```lua
    Object.SpawnerPurge(self.hFlameSpawnerTop, true)
    ```
]]
---@param spawner Handle
---@param immediate boolean
function Object.SpawnerPurge(spawner, immediate)
end

--[[
    Orders one more spawn from a spawner.

    Example (AggroSpawner.lua):
    ```lua
    Object.SpawnerQueueSpawn(hSpawner, blueprintname)
    ```
]]
---@param spawner Handle
---@param blueprint string
---@param callback? string # the function to call, as "Module.Function"
---@param self? table # given to your function as its first value
---@param data? table # a list; its values are given to your function at the end
function Object.SpawnerQueueSpawn(spawner, blueprint, callback, self, data)
end

--[[
    Resets a spawner, so that it starts from the beginning.

    Example (Bunker.lua):
    ```lua
    Object.SpawnerReset(self.hSpawner)
    ```
]]
---@param spawner Handle
function Object.SpawnerReset(spawner)
end

--[[
    Moves an object to a position and turns it to an angle in degrees. For long distances with the player use PlayerTeleportToPos, which waits until the area is loaded.

    Example (P4FP_MadBomber02.lua):
    ```lua
    Object.Teleport(self.hBomberNoBag, 896.6582, 59.13714, -144.2302, -72)
    ```
]]
---@param object Handle
---@param x number # position
---@param y number # position (height)
---@param z number # position
---@param angle number # direction in degrees
function Object.Teleport(object, x, y, z, angle)
end
