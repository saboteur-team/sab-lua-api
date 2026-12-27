---@meta

--[[
    Nazi checkpoints with paper checks. The first parameter is always the number Checkpoint.New returns.
]]
---@class Checkpoint
Checkpoint = {}

--[[
    Adds a searchlight to the checkpoint.

    Example (CheckpointMgr.lua):
    ```lua
    Checkpoint.AddSearchlight(self.checkpointID, Util.GetHandleByName(searchlight))
    ```
]]
---@param checkpoint integer
---@param searchlight Handle
function Checkpoint.AddSearchlight(checkpoint, searchlight)
end

--[[
    Removes the checkpoint.

    Example (CheckpointMgr.lua):
    ```lua
    Checkpoint.Kill(self.checkpointID)
    ```
]]
---@param checkpoint integer
function Checkpoint.Kill(checkpoint)
end

--[[
    Creates a checkpoint and returns its number, which all other functions of this library need.

    Example (CheckpointMgr.lua):
    ```lua
    self.checkpointID = Checkpoint.New(self.hController)
    ```
]]
---@param leader Handle
---@return integer
function Checkpoint.New(leader)
end

--[[
    Sets the trigger region in which people are checked.

    Example (CheckpointMgr.lua):
    ```lua
    Checkpoint.SetCheckZone(self.checkpointID, self.SMEDTable.sZoneName)
    ```
]]
---@param checkpoint integer
---@param trigger string
function Checkpoint.SetCheckZone(checkpoint, trigger)
end

--[[
    Sets the gate of the checkpoint.

    Example (CheckpointMgr.lua):
    ```lua
    Checkpoint.SetDoor(self.checkpointID, Util.GetHandleByName(self.SMEDTable.sGateSwitchPt))
    ```
]]
---@param checkpoint integer
---@param door Handle
function Checkpoint.SetDoor(checkpoint, door)
end

--[[
    Sets the soldier who opens the gate, by name.

    Example (CheckpointMgr.lua):
    ```lua
    Checkpoint.SetDoorman(self.checkpointID, self.SMEDTable.sGateKeeperName)
    ```
]]
---@param checkpoint integer
---@param name string
function Checkpoint.SetDoorman(checkpoint, name)
end

--[[
    Sets the trigger region behind the checkpoint, where people leave it.

    Example (CheckpointMgr.lua):
    ```lua
    Checkpoint.SetExitZone(self.checkpointID, self.SMEDTable.sExitZone)
    ```
]]
---@param checkpoint integer
---@param trigger string
function Checkpoint.SetExitZone(checkpoint, trigger)
end

--[[
    Sets the conversation for "Halt!".

    Example (CheckpointMgr.lua):
    ```lua
    Checkpoint.SetHaltConv(self.checkpointID, self.SMEDTable.HaltConv)
    ```
]]
---@param checkpoint integer
---@param conversation string
function Checkpoint.SetHaltConv(checkpoint, conversation)
end

--[[
    Lets people on foot pass without a check.

    Example (CheckpointMgr.lua):
    ```lua
    Checkpoint.SetIgnorePedestrians(self.checkpointID, self.SMEDTable.bIgnorePedestrians or false)
    ```
]]
---@param checkpoint integer
---@param ignore boolean
function Checkpoint.SetIgnorePedestrians(checkpoint, ignore)
end

--[[
    Lets vehicles pass without a check.

    Example (CheckpointMgr.lua):
    ```lua
    Checkpoint.SetIgnoreVehicles(self.checkpointID, self.SMEDTable.bIgnoreVehicles or false)
    ```
]]
---@param checkpoint integer
---@param ignore boolean
function Checkpoint.SetIgnoreVehicles(checkpoint, ignore)
end

--[[
    Sets the restricted area behind the checkpoint.

    Example (CheckpointMgr.lua):
    ```lua
    Checkpoint.SetInteriorRestrictedArea(self.checkpointID, self.SMEDTable.sInteriorRestrictedArea)
    ```
]]
---@param checkpoint integer
---@param trigger string
function Checkpoint.SetInteriorRestrictedArea(checkpoint, trigger)
end

--[[
    Links the checkpoint with another one, by name.

    Example (CheckpointMgr.lua):
    ```lua
    Checkpoint.SetLinkedCheckpoint(self.checkpointID, self.SMEDTable.sLinkedCheckpoint)
    ```
]]
---@param checkpoint integer
---@param name string
function Checkpoint.SetLinkedCheckpoint(checkpoint, name)
end

--[[
    Sets the enter region of the linked checkpoint.

    Example (CheckpointMgr.lua):
    ```lua
    Checkpoint.SetLinkedEnterZone(self.checkpointID, self.SMEDTable.sLinkedEnterZone)
    ```
]]
---@param checkpoint integer
---@param trigger string
function Checkpoint.SetLinkedEnterZone(checkpoint, trigger)
end

--[[
    Sets the exit region of the linked checkpoint.

    Example (CheckpointMgr.lua):
    ```lua
    Checkpoint.SetLinkedExitZone(self.checkpointID, self.SMEDTable.sLinkedExitZone)
    ```
]]
---@param checkpoint integer
---@param trigger string
function Checkpoint.SetLinkedExitZone(checkpoint, trigger)
end

--[[
    With true the checkpoint works in one direction only.

    Example (CheckpointMgr.lua):
    ```lua
    Checkpoint.SetOneSided(self.checkpointID, true)
    ```
]]
---@param checkpoint integer
---@param oneSided boolean
function Checkpoint.SetOneSided(checkpoint, oneSided)
end

--[[
    Sets the conversation for a failed check.

    Example (CheckpointMgr.lua):
    ```lua
    Checkpoint.SetPaperCheckFailConv(self.checkpointID, self.SMEDTable.PaperCheckFailConv)
    ```
]]
---@param checkpoint integer
---@param conversation string
function Checkpoint.SetPaperCheckFailConv(checkpoint, conversation)
end

--[[
    Sets the conversation for a passed check.

    Example (CheckpointMgr.lua):
    ```lua
    Checkpoint.SetPaperCheckPassConv(self.checkpointID, self.SMEDTable.PaperCheckPassConv)
    ```
]]
---@param checkpoint integer
---@param conversation string
function Checkpoint.SetPaperCheckPassConv(checkpoint, conversation)
end

--[[
    Sets the soldier who checks the papers, by name.

    Example (CheckpointMgr.lua):
    ```lua
    Checkpoint.SetPaperChecker(self.checkpointID, self.SMEDTable.sCheckpointLeader)
    ```
]]
---@param checkpoint integer
---@param name string
function Checkpoint.SetPaperChecker(checkpoint, name)
end

--[[
    Sets which papers are needed to pass.

    Example (CheckpointMgr.lua):
    ```lua
    Checkpoint.SetPapers(self.checkpointID, self.SMEDTable.sPapers)
    ```
]]
---@param checkpoint integer
---@param papers string
function Checkpoint.SetPapers(checkpoint, papers)
end

--[[
    Sets the conversation in which the soldier asks for the papers.

    Example (CheckpointMgr.lua):
    ```lua
    Checkpoint.SetPapersPleaseConv(self.checkpointID, self.SMEDTable.PapersPleaseConv)
    ```
]]
---@param checkpoint integer
---@param conversation string
function Checkpoint.SetPapersPleaseConv(checkpoint, conversation)
end

--[[
    Sets the conversation for when the player has no papers.

    Example (CheckpointMgr.lua):
    ```lua
    Checkpoint.SetPlayerDoesNotHavePapersConv(self.checkpointID, self.SMEDTable.PlayerDoesNotHavePapersConv)
    ```
]]
---@param checkpoint integer
---@param conversation string
function Checkpoint.SetPlayerDoesNotHavePapersConv(checkpoint, conversation)
end

--[[
    Sets the conversation for when the player has papers.

    Example (CheckpointMgr.lua):
    ```lua
    Checkpoint.SetPlayerHasPapersConv(self.checkpointID, self.SMEDTable.PlayerHasPapersConv)
    ```
]]
---@param checkpoint integer
---@param conversation string
function Checkpoint.SetPlayerHasPapersConv(checkpoint, conversation)
end

--[[
    Lets only this vehicle type pass.

    Example (CheckpointMgr.lua):
    ```lua
    Checkpoint.SetRequiredVehicle(self.checkpointID, self.SMEDTable.sRequiredVehicle)
    ```
]]
---@param checkpoint integer
---@param vehicle string
function Checkpoint.SetRequiredVehicle(checkpoint, vehicle)
end

--[[
    Sets the soldier who checks vehicles, by name.

    Example (CheckpointMgr.lua):
    ```lua
    Checkpoint.SetVehicleChecker(self.checkpointID, self.SMEDTable.sVehicleCheckerName)
    ```
]]
---@param checkpoint integer
---@param name string
function Checkpoint.SetVehicleChecker(checkpoint, name)
end
