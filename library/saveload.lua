---@meta

--[[
    Reading and writing the saved game, checkpoints and snapshots. The Load functions must be called in the same order as the Save functions.
]]
---@class SaveLoad
SaveLoad = {}

--[[
    Deletes the mission checkpoint.

    Example (SabTaskMission.lua):
    ```lua
    SaveLoad.ClearCheckpoint()
    ```
]]
function SaveLoad.ClearCheckpoint()
end

--[[
    Deletes the snapshot.

    Example (SabTask.lua):
    ```lua
    SaveLoad.ClearSnapshot()
    ```
]]
function SaveLoad.ClearSnapshot()
end

--[[
    Writes an autosave. The callback runs when it is done.

    Example (SabTaskGameMaster.lua):
    ```lua
    SaveLoad.CreateAutoSave(self)
    ```
]]
---@param self table # given to your function as its first value
---@param callback? string # the function to call, as "Module.Function"
function SaveLoad.CreateAutoSave(self, callback)
end

--[[
    Takes a snapshot of the state of the game, used when a mission starts. The callback runs when it is done.

    Example (SabTaskMission.lua):
    ```lua
    SaveLoad.CreateSnapshot(self, "SabTaskMission._CallbackPreGameplayAutosave")
    ```
]]
---@param self table # given to your function as its first value
---@param callback string # the function to call, as "Module.Function"
function SaveLoad.CreateSnapshot(self, callback)
end

--[[
    Goes back to the last mission checkpoint.

    Example (Act_1_Race.lua):
    ```lua
    SaveLoad.LoadCheckpoint()
    ```
]]
function SaveLoad.LoadCheckpoint()
end

--[[
    Reads a number from the saved game.
]]
---@return number
function SaveLoad.LoadFloat()
end

--[[
    Reads a string from the saved game.

    Example (SabTask.lua):
    ```lua
    oGameMaster.sActiveArc = SaveLoad.LoadString()
    ```
]]
---@return string
function SaveLoad.LoadString()
end

--[[
    Reads a table from the saved game.

    Example (SabTask.lua):
    ```lua
    WorldSMEDNodes.tWorldCinematicNodeList = SaveLoad.LoadTable()
    ```
]]
---@return table
function SaveLoad.LoadTable()
end

--[[
    Saves a mission checkpoint; the player starts again at the locator.

    Example (SabTask.lua):
    ```lua
    SaveLoad.SaveCheckpoint(self, hLoc)
    ```
]]
---@param self table # given to your function as its first value
---@param locator Handle
function SaveLoad.SaveCheckpoint(self, locator)
end

--[[
    Writes a number to the saved game.
]]
---@param value number
function SaveLoad.SaveFloat(value)
end

--[[
    Writes a string to the saved game.

    Example (SabTask.lua):
    ```lua
    SaveLoad.SaveString(oGameMaster.sActiveArc)
    ```
]]
---@param value string
function SaveLoad.SaveString(value)
end

--[[
    Writes a table to the saved game.

    Example (SabTask.lua):
    ```lua
    SaveLoad.SaveTable(WorldSMEDNodes.tWorldCinematicNodeList)
    ```
]]
---@param value table
function SaveLoad.SaveTable(value)
end

--[[
    Calls your function after the given time in seconds. This timer belongs to the saving system.

    Example (SabTaskMission.lua):
    ```lua
    SaveLoad.SetupSpecialLuaTimerCallback(self, "SabTaskMission.ActivateStarterlessMission", 0.15)
    ```
]]
---@param self table # given to your function as its first value
---@param callback string # the function to call, as "Module.Function"
---@param time number
function SaveLoad.SetupSpecialLuaTimerCallback(self, callback, time)
end
