---@meta

--[[
    Trains. Most functions take the name of the rail the train runs on.
]]
---@class Train
Train = {}

--[[
    Creates a train on a rail, for example "Dtrain3".

    Example (SOE_2_Mission_2.lua):
    ```lua
    Train.TrainCreate("CountrySide\\centre\\AiRails\\AI_Rail_Starter", "Dtrain")
    ```
]]
---@param rail string
---@param blueprint string
function Train.TrainCreate(rail, blueprint)
end

--[[
    Removes the train when the player doesn't see it.
]]
---@param rail string
function Train.TrainCull(rail)
end

--[[
    Decouples the carriage and all behind it.

    Example (SOE_2_Mission_2.lua):
    ```lua
    Train.TrainDecoupleCarriage(self.tCarriageHandles[nWhich])
    ```
]]
---@param carriage Handle
function Train.TrainDecoupleCarriage(carriage)
end

--[[
    Returns the position and the angle of a bone of the carriage where people get on: x, y, z, angle.
]]
---@param carriage Handle
---@param bone string
---@return number
---@return number
---@return number
---@return number
function Train.TrainGetBoardingPosition(carriage, bone)
end

--[[
    Returns true if all parts of the train are loaded and in place.

    Example (SOE_2_Mission_2.lua):
    ```lua
    Train.TrainIsStreamedIn("CountrySide\\centre\\AiRails\\AI_Rail_Starter")
    ```
]]
---@param rail string
---@return boolean
function Train.TrainIsStreamedIn(rail)
end

--[[
    Calls your function for each carriage, with its handle.

    Example (SOE_2_Mission_2.lua):
    ```lua
    Train.TrainRegisterCarriageCallback(sNewRailName, "SOE_2_Mission_2.AddCarriageHandleToTable", self)
    ```
]]
---@param rail string
---@param callback string # the function to call, as "Module.Function"
---@param self? table # given to your function as its first value
---@param data? table # a list; its values are given to your function at the end
function Train.TrainRegisterCarriageCallback(rail, callback, self, data)
end

--[[
    Calls your function when the train is created.
]]
---@param rail string
---@param callback string # the function to call, as "Module.Function"
---@param self? table # given to your function as its first value
---@param data? table # a list; its values are given to your function at the end
function Train.TrainRegisterCreationCallback(rail, callback, self, data)
end

--[[
    Calls your function when the train is destroyed.
]]
---@param rail string
---@param callback string # the function to call, as "Module.Function"
---@param self? table # given to your function as its first value
---@param data? table # a list; its values are given to your function at the end
function Train.TrainRegisterDeathCallback(rail, callback, self, data)
end

--[[
    Calls your function when a carriage is decoupled.
]]
---@param rail string
---@param callback string # the function to call, as "Module.Function"
---@param self? table # given to your function as its first value
---@param data? table # a list; its values are given to your function at the end
function Train.TrainRegisterDecoupledCallback(rail, callback, self, data)
end

--[[
    Calls your function when the engine is there, with its handle.

    Example (SOE_2_Mission_2.lua):
    ```lua
    Train.TrainRegisterEngineCallback(sNewRailName, "SOE_2_Mission_2.GetEngineHandle2", self)
    ```
]]
---@param rail string
---@param callback string # the function to call, as "Module.Function"
---@param self? table # given to your function as its first value
---@param data? table # a list; its values are given to your function at the end
function Train.TrainRegisterEngineCallback(rail, callback, self, data)
end

--[[
    Calls your function when all parts of the train are there.

    Example (TrainMGR.lua):
    ```lua
    Train.TrainRegisterFinishRegistrationCallback(sRailName, "TrainMGR.RegisterCallbacks", nil, {sID})
    ```
]]
---@param rail string
---@param callback string # the function to call, as "Module.Function"
---@param self? table # given to your function as its first value
---@param data? table # a list; its values are given to your function at the end
function Train.TrainRegisterFinishRegistrationCallback(rail, callback, self, data)
end

--[[
    Calls your function when the train reaches a place.
]]
---@param rail string
---@param callback string # the function to call, as "Module.Function"
---@param self? table # given to your function as its first value
---@param data? table # a list; its values are given to your function at the end
function Train.TrainRegisterLocationCallback(rail, callback, self, data)
end

--[[
    Calls your function when the player gets onto this carriage.

    Example (TrainMGR.lua):
    ```lua
    Train.TrainRegisterPlayerCarriageTriggerCallback(TrainMGR.tTrainStructs[sID][i], "TrainMGR.UpdatePlayerLocation", self, {i, sID})
    ```
]]
---@param carriage Handle
---@param callback string # the function to call, as "Module.Function"
---@param self? table # given to your function as its first value
---@param data? table # a list; its values are given to your function at the end
function Train.TrainRegisterPlayerCarriageTriggerCallback(carriage, callback, self, data)
end

--[[
    Calls your function when the player comes this close to the train.

    Example (SOE_2_Mission_2.lua):
    ```lua
    Train.TrainRegisterPlayerDistanceCallback("CountrySide\\centre\\AiRails\\AI_Rail_Starter", "SOE_2_Mission_2.TenMeterTip", 30, self)
    ```
]]
---@param rail string
---@param callback string # the function to call, as "Module.Function"
---@param distance number
---@param self? table # given to your function as its first value
---@param data? table # a list; its values are given to your function at the end
function Train.TrainRegisterPlayerDistanceCallback(rail, callback, distance, self, data)
end

--[[
    Calls your function when the train is unloaded because the player is far away.

    Example (SOE_2_Mission_2.lua):
    ```lua
    Train.TrainRegisterStreamoutCallback("CountrySide\\centre\\AiRails\\AI_Rail_Starter", "SOE_2_Mission_2.FailMissionDistance", self,
        {1})
    ```
]]
---@param rail string
---@param callback string # the function to call, as "Module.Function"
---@param self? table # given to your function as its first value
---@param data? table # a list; its values are given to your function at the end
function Train.TrainRegisterStreamoutCallback(rail, callback, self, data)
end

--[[
    Calls your function for the ammunition on the train.
]]
---@param rail string
---@param callback string # the function to call, as "Module.Function"
---@param self? table # given to your function as its first value
---@param data? table # a list; its values are given to your function at the end
function Train.TrainRegisterTrainAmmoCallback(rail, callback, self, data)
end

--[[
    Calls your function for the items on the train.
]]
---@param rail string
---@param callback string # the function to call, as "Module.Function"
---@param self? table # given to your function as its first value
---@param data? table # a list; its values are given to your function at the end
function Train.TrainRegisterTrainItemCallback(rail, callback, self, data)
end

--[[
    Calls your function for each soldier on the train.

    Example (SOE_2_Mission_2.lua):
    ```lua
    Train.TrainRegisterTrainNaziCallback("CountrySide\\centre\\AiRails\\AI_Rail_Starter", "SOE_2_Mission_2.GetHandleOfTrainDriver", self,
        {1})
    ```
]]
---@param rail string
---@param callback string # the function to call, as "Module.Function"
---@param self? table # given to your function as its first value
---@param data? table # a list; its values are given to your function at the end
function Train.TrainRegisterTrainNaziCallback(rail, callback, self, data)
end

--[[
    Calls your function when a soldier on the train dies.
]]
---@param rail string
---@param callback string # the function to call, as "Module.Function"
---@param self? table # given to your function as its first value
---@param data? table # a list; its values are given to your function at the end
function Train.TrainRegisterTrainNaziDeathCallback(rail, callback, self, data)
end

--[[
    Calls your function for the weapons on the train.
]]
---@param rail string
---@param callback string # the function to call, as "Module.Function"
---@param self? table # given to your function as its first value
---@param data? table # a list; its values are given to your function at the end
function Train.TrainRegisterTrainWeaponCallback(rail, callback, self, data)
end

--[[
    Lets the physics take the train over, so that it derails.
]]
---@param rail string
function Train.TrainReleaseToPhysics(rail)
end

--[[
    Sets the current speed of the train.

    Example (SOE_2_Mission_2.lua):
    ```lua
    Train.TrainSetCurrSpeed("Missions\\soe_2\\mission_2\\enc3_chambord\\extra\\AI Rail Chain", 8)
    ```
]]
---@param rail string
---@param speed number
function Train.TrainSetCurrSpeed(rail, speed)
end

--[[
    Sets the highest speed of the train.

    Example (SOE_2_Mission_2.lua):
    ```lua
    Train.TrainSetMaxSpeed("CountrySide\\centre\\AiRails\\AI_Rail_Starter", 8)
    ```
]]
---@param rail string
---@param speed number
function Train.TrainSetMaxSpeed(rail, speed)
end

--[[
    Sets whether the train stops at stations.

    Example (SOE_2_Mission_2.lua):
    ```lua
    Train.TrainSetStopAtStation("CountrySide\\centre\\AiRails\\AI_Rail_Starter", true)
    ```
]]
---@param rail string
---@param stop boolean
function Train.TrainSetStopAtStation(rail, stop)
end

--[[
    Spawns a soldier for a carriage, at a locator (by name) or a position. startOnTrain: they start on the train, otherwise they jump onto it.

    Example (SOE_2_Mission_2.lua):
    ```lua
    Train.TrainSpawnNazi(self.tCarriageHandles[13], "Human_WM_Grunt", false, "Missions\\soe_2\\mission_2\\cinemaspline\\Locator",
        "SOE_2_Mission_2.JumpToTrainNazi", self)
    ```
]]
---@param carriage Handle
---@param blueprint string
---@param startOnTrain boolean # they start on the train, otherwise they jump onto it
---@param location string
---@param callback? string # the function to call, as "Module.Function"
---@param self? table # given to your function as its first value
---@param data? table # a list; its values are given to your function at the end
---@overload fun(carriage: Handle, blueprint: string, startOnTrain: boolean, x: number, y: number, z: number, callback?: string, self?: table, data?: table)
function Train.TrainSpawnNazi(carriage, blueprint, startOnTrain, location, callback, self, data)
end

--[[
    Tells the train that a spawned soldier has reached the place.

    Example (SOE_2_Mission_2.lua):
    ```lua
    Train.TrainSpawnNaziReachedDestination(self.tCarriageHandles[13], hwho)
    ```
]]
---@param carriage Handle
---@param actor Handle
function Train.TrainSpawnNaziReachedDestination(carriage, actor)
end

--[[
    Makes the train drive.

    Example (SOE_2_Mission_2.lua):
    ```lua
    Train.TrainStart("CountrySide\\centre\\AiRails\\AI_Rail_Dtrain2")
    ```
]]
---@param rail string
function Train.TrainStart(rail)
end

--[[
    Makes the train stop.

    Example (SOE_2_Mission_2.lua):
    ```lua
    Train.TrainStop("CountrySide\\centre\\AiRails\\AI_Rail_Dtrain2")
    ```
]]
---@param rail string
function Train.TrainStop(rail)
end

--[[
    Removes the train completely.

    Example (SOE_2_Mission_2.lua):
    ```lua
    Train.TrainSuperCull("CountrySide\\centre\\AiRails\\AI_Rail_Starter")
    ```
]]
---@param rail string
function Train.TrainSuperCull(rail)
end

--[[
    Turns the game's own trains on or off.

    Example (InteriorManager.lua):
    ```lua
    Train.TrainSystemEnable(false)
    ```
]]
---@param enable boolean
function Train.TrainSystemEnable(enable)
end

--[[
    Goes back to the speed limit of the track.

    Example (SOE_2_Mission_2.lua):
    ```lua
    Train.TrainUseTrackMaxSpeed("CountrySide\\centre\\AiRails\\AI_Rail_Starter")
    ```
]]
---@param rail string
function Train.TrainUseTrackMaxSpeed(rail)
end
