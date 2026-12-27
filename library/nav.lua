---@meta

--[[
    Moving characters and vehicles: to a point, along paths, behind others and in formations.
]]
---@class Nav
Nav = {}

--[[
    Adds an actor to a formation.

    Example (Act_1_Escape.lua):
    ```lua
    Nav.AddMemberToFormation(NaziFormationID, hNazi)
    ```
]]
---@param formation integer
---@param actor Handle
function Nav.AddMemberToFormation(formation, actor)
end

--[[
    Sends the actor to a vehicle and lets it get into the seat, for example "PILOT" or "SHOTGUN". The callback runs when it sits.

    Example (P2FP_Trap.lua):
    ```lua
    Nav.BoardVehicle(self.hBryman, self.hResGetaway, "SHOTGUN", cMOVE_PANIC, "P2FP_Trap.BrymanInCar", self)
    ```
]]
---@param actor Handle
---@param vehicle Handle
---@param seat string
---@param move? boolean|MovementType
---@param callback? string # the function to call, as "Module.Function"
---@param self? table # given to your function as its first value
---@param data? table # a list; its values are given to your function at the end
function Nav.BoardVehicle(actor, vehicle, seat, move, callback, self, data)
end

--[[
    Finds out whether there is a way between two positions. The answer comes later, to your callback.

    Example (SoldierState_PaperCheckLeader.lua):
    ```lua
    Nav.CanPathfind(soldX, soldY + 0.25, soldZ, vehX, vehY + 0.25, vehZ, "Soldier.ConfrontEvaluateTargetPosition", self, {a_hTarget})
    ```
]]
---@param fromX number
---@param fromY number
---@param fromZ number
---@param toX number
---@param toY number
---@param toZ number
---@param callback string # the function to call, as "Module.Function"
---@param self? table # given to your function as its first value
---@param data? table # a list; its values are given to your function at the end
function Nav.CanPathfind(fromX, fromY, fromZ, toX, toY, toZ, callback, self, data)
end

--[[
    Makes the actor stop following.

    Example (SOE_Zeppelin.lua):
    ```lua
    Nav.CancelFollowObject(Handle(self.tInfo.SkylarOutside))
    ```
]]
---@param actor Handle
function Nav.CancelFollowObject(actor)
end

--[[
    Makes the actor leave its path.

    Example (P1FP_EustacheSniper.lua):
    ```lua
    Nav.CancelScriptedPath(self.hTargetCollaborator)
    ```
]]
---@param actor Handle
function Nav.CancelScriptedPath(actor)
end

--[[
    DOES NOTHING in the released game.

    Was meant to choose a random place to walk to.
]]
---@deprecated
function Nav.ChooseWanderPoint()
end

--[[
    Creates a formation and returns its number.

    Example (Act_1_Escape.lua):
    ```lua
    local NaziFormationID = Nav.CreateFormation()
    ```
]]
---@return integer
function Nav.CreateFormation()
end

--[[
    Sets whether a path is used for parades.
]]
---@param path string
---@param enable boolean
function Nav.EnableParadePath(path, enable)
end

--[[
    Makes the actor walk in formation with a leader, at an offset from them. move: 5 (cMOVE_GOOSESTEP) or 100 (cMOVE_PRISONER).

    Example (Formation.lua):
    ```lua
    Nav.EnterFormation(hActor, a_hLeader, a_nOffsetX, 0, a_nOffsetZ)
    ```
]]
---@param actor Handle
---@param leader Handle
---@param offsetX number
---@param offsetY number
---@param offsetZ number
---@param move? MovementType # 5 (cMOVE_GOOSESTEP) or 100 (cMOVE_PRISONER)
function Nav.EnterFormation(actor, leader, offsetX, offsetY, offsetZ, move)
end

--[[
    Makes the actor leave the formation.

    Example (ScriptSequence.lua):
    ```lua
    Nav.ExitFormation(a_EntitySelf.hController)
    ```
]]
---@param actor Handle
function Nav.ExitFormation(actor)
end

--[[
    Makes the actor follow an object and stay within the radius. In a vehicle it chases the target.

    Example (P1FP_MadBomber01.lua):
    ```lua
    Nav.FollowObject(Handle(self.tInfo.Bomber), hSab, 3, true, false, false)
    ```
]]
---@param actor Handle|string
---@param target Handle|string
---@param radius number
---@param move? boolean|MovementType
---@param useVehicles? boolean
---@param dropOff? boolean
---@param accelerateNow? boolean
function Nav.FollowObject(actor, target, radius, move, useVehicles, dropOff, accelerateNow)
end

--[[
    Sends a formation along a path. pathType is one of the cPATHTYPE_ values.

    Example (Act_1_Escape.lua):
    ```lua
    Nav.FormationMoveOnPath(NaziFormationID, sPath, cPATHTYPE_ONCE)
    ```
]]
---@param formation integer
---@param path string
---@param pathType PathType # one of the cPATHTYPE_ values
function Nav.FormationMoveOnPath(formation, path, pathType)
end

--[[
    Sends a formation to a position.
]]
---@param formation integer
---@param x number # position
---@param y number # position (height)
---@param z number # position
function Nav.FormationMoveToPoint(formation, x, y, z)
end

--[[
    Sends the actor to an object and stops within the radius. move: true to run, or one of the cMOVE_ values. useVehicles: it may follow into vehicles (default true). faceObject: turn to it at the end.

    Example (P1M6b.lua):
    ```lua
    Nav.MoveToObject(hMaria, hLoc1, 2, true, "P1M6b.SetFacing", self, {hMaria, hSab})
    ```
]]
---@param actor Handle
---@param target Handle
---@param radius number
---@param move? boolean|MovementType # true to run, or one of the cMOVE_ values
---@param callback? string # the function to call, as "Module.Function"
---@param self? table # given to your function as its first value
---@param data? table # a list; its values are given to your function at the end
---@param useVehicles? boolean # it may follow into vehicles (default true)
---@param faceObject? boolean # turn to it at the end
---@param destinationType? DestinationType
function Nav.MoveToObject(actor, target, radius, move, callback, self, data, useVehicles, faceObject, destinationType)
end

--[[
    Sends the actor to a position. In a vehicle it drives there. move: true to run, or one of the cMOVE_ values. The callback runs on arrival.

    Example (Checkpoint_v2.lua):
    ```lua
    Nav.MoveToPoint(self.uGuard, pos.x, pos.y, pos.z, false, "Checkpoint_v2.OpenGate", self)
    ```
]]
---@param actor Handle|string
---@param x number # position
---@param y number # position (height)
---@param z number # position
---@param move? boolean|MovementType # true to run, or one of the cMOVE_ values
---@param callback? string # the function to call, as "Module.Function"
---@param self? table # given to your function as its first value
---@param data? table # a list; its values are given to your function at the end
---@param retries? integer
---@param option? boolean # meaning unknown
---@param destinationType? DestinationType
function Nav.MoveToPoint(actor, x, y, z, move, callback, self, data, retries, option, destinationType)
end

--[[
    Calls your function when the following actor gets into a vehicle.
]]
---@param actor Handle
---@param callback string # the function to call, as "Module.Function"
---@param self? table # given to your function as its first value
---@param data? table # a list; its values are given to your function at the end
function Nav.SetFollowObjectBoardCallback(actor, callback, self, data)
end

--[[
    Calls your function when the following actor gets out of a vehicle.
]]
---@param actor Handle
---@param callback string # the function to call, as "Module.Function"
---@param self? table # given to your function as its first value
---@param data? table # a list; its values are given to your function at the end
function Nav.SetFollowObjectUnboardCallback(actor, callback, self, data)
end

--[[
    Makes the actor walk (or drive) along a path of the world. startAtClosest: begin at the nearest point of the path. The callback runs at the end.

    Example (SOE_2_Mission_2.lua):
    ```lua
    Nav.SetScriptedPath(hCar, sPathName, false, "SOE_2_Mission_2.HonkAndWait", self, {-1})
    ```
]]
---@param actor Handle
---@param path string
---@param startAtClosest? boolean # begin at the nearest point of the path
---@param callback? string # the function to call, as "Module.Function"
---@param self? table # given to your function as its first value
---@param data? table # a list; its values are given to your function at the end
function Nav.SetScriptedPath(actor, path, startAtClosest, callback, self, data)
end

--[[
    Sets how the actor moves on its path: true to run, or one of the cMOVE_ values.

    Example (ScriptSequence.lua):
    ```lua
    Nav.SetScriptedPathMoveMode(a_EntitySelf.hController, cMOVE_FORCERUN)
    ```
]]
---@param actor Handle
---@param move boolean|MovementType
function Nav.SetScriptedPathMoveMode(actor, move)
end

--[[
    Sets the speed of a vehicle on its path. Takes the vehicle or its driver.

    Example (P1FP_Carbomb.lua):
    ```lua
    Nav.SetScriptedPathSpeed(self.hOfficer, 75, false)
    ```
]]
---@param actor Handle
---@param speed number
---@param option? boolean # meaning unknown
function Nav.SetScriptedPathSpeed(actor, speed, option)
end

--[[
    Sets what happens at the end of the path: one of the cPATHTYPE_ values.

    Example (CFP_GiselleRescue.lua):
    ```lua
    Nav.SetScriptedPathType(a_hEntity, self.tNaziPaths[a_nTableIndex][2])
    ```
]]
---@param actor Handle
---@param pathType PathType
function Nav.SetScriptedPathType(actor, pathType)
end

--[[
    Makes the actor stop.

    Example (Act_3_Mission_5.lua):
    ```lua
    Nav.StopMoving(Handle("Missions\\act_3\\mission_5\\starter\\A3M5_Kessler"))
    ```
]]
---@param actor Handle
function Nav.StopMoving(actor)
end

--[[
    Walks the player to an object. The name warns: the player loses control meanwhile.

    Example (Paris_1_Mission_1.lua):
    ```lua
    Nav.TreysMoveSeanToPointDangerous(hOhShitPoint, 1, true)
    ```
]]
---@param target Handle
---@param value number
---@param option? boolean # meaning unknown
function Nav.TreysMoveSeanToPointDangerous(target, value, option)
end
