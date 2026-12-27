---@meta

--[[
    Focus points: places the camera looks at when the player presses the focus button.
]]
---@class FocusPt
FocusPt = {}

--[[
    Creates a focus point and returns its number. radius: distance at which it works. priority: the higher one wins. exterior: belongs to the outside world, not to an interior. active is true by default. With a parent, the position is relative to that object. The use of the name is unknown.

    Example (CFP_KoenigDestroy.lua):
    ```lua
    self.nGrateFocusPt = FocusPt.Create(x, y, z, 50, 100, true, true)
    ```
]]
---@param x number # position
---@param y number # position (height)
---@param z number # position
---@param radius number # distance at which it works
---@param priority number # the higher one wins
---@param exterior boolean # belongs to the outside world, not to an interior
---@param active? boolean
---@param parent? Handle
---@param name? string
---@param highlight? string
---@return integer?
function FocusPt.Create(x, y, z, radius, priority, exterior, active, parent, name, highlight)
end

--[[
    Deletes a focus point.

    Example (SabTaskObjectiveInteract.lua):
    ```lua
    FocusPt.Delete(self._tInvestigateFocusPts[hLoc])
    ```
]]
---@param focusPt integer
function FocusPt.Delete(focusPt)
end

--[[
    Turns a focus point on or off.

    Example (SabTaskObjective.lua):
    ```lua
    FocusPt.Enable(tFocusTable.FocusHandle, bOn)
    ```
]]
---@param focusPt integer
---@param enable boolean
function FocusPt.Enable(focusPt, enable)
end

--[[
    Returns true if the focus point exists.
]]
---@param focusPt integer
---@return boolean
function FocusPt.Exists(focusPt)
end

--[[
    Returns true if the camera is forced to look at the focus point.
]]
---@return boolean
function FocusPt.GetForceCameraFocus()
end

--[[
    Returns true if the focus point is turned on.
]]
---@param focusPt integer
---@return boolean
function FocusPt.IsEnabled(focusPt)
end

--[[
    Loads the pictures of a mission.

    Example (SabTaskMission.lua):
    ```lua
    FocusPt.LoadMissionPictures(tConfig.sObjTextFile)
    ```
]]
---@param name string
function FocusPt.LoadMissionPictures(name)
end

--[[
    Turns all focus points of the outside world on or off.

    Example (InteriorManager.lua):
    ```lua
    FocusPt.SetExteriorPts(false)
    ```
]]
---@param enable boolean
function FocusPt.SetExteriorPts(enable)
end

--[[
    Forces the camera to look at the focus point.
]]
---@param force boolean
function FocusPt.SetForceCameraFocus(force)
end

--[[
    Turns all focus points of interiors on or off.

    Example (InteriorManager.lua):
    ```lua
    FocusPt.SetInteriorPts(false)
    ```
]]
---@param enable boolean
function FocusPt.SetInteriorPts(enable)
end

--[[
    Connects the focus point with an objective (see HUD.AddObjective).

    Example (SabTaskObjective.lua):
    ```lua
    FocusPt.SetObjective(tFocusTable.FocusHandle, messagehandle)
    ```
]]
---@param focusPt integer
---@param objective integer
function FocusPt.SetObjective(focusPt, objective)
end

--[[
    Calls your function when the player presses focus and there is nothing to look at. persistent: keep the callback after the first call.
]]
---@param callback string # the function to call, as "Module.Function"
---@param persistent boolean # keep the callback after the first call
---@param self? table # given to your function as its first value
---@param data? table # a list; its values are given to your function at the end
function FocusPt.SetOnFailFocusCallback(callback, persistent, self, data)
end

--[[
    Calls your function when the player focuses on the point.

    Example (Paris_2_Mission_5.lua):
    ```lua
    FocusPt.SetOnFocusCallback(self.tSaveInfo.FID, "Paris_2_Mission_5.WireFocus", self)
    ```
]]
---@param focusPt integer
---@param callback string # the function to call, as "Module.Function"
---@param self? table # given to your function as its first value
---@param data? table # a list; its values are given to your function at the end
function FocusPt.SetOnFocusCallback(focusPt, callback, self, data)
end

--[[
    Sets the picture shown on the HUD for the focus point (see LoadMissionPictures).
]]
---@param focusPt integer
---@param picture integer
---@param ambient? boolean
function FocusPt.SetPictureInfo(focusPt, picture, ambient)
end

--[[
    Changes the priority.
]]
---@param focusPt integer
---@param priority number
function FocusPt.SetPriority(focusPt, priority)
end

--[[
    Changes the distance at which the focus point works.
]]
---@param focusPt integer
---@param range number
function FocusPt.SetRange(focusPt, range)
end

--[[
    DOES NOTHING in the released game.

    Was meant to set the texture of a focus point.
]]
---@deprecated
function FocusPt.SetTexture()
end

--[[
    Unloads the pictures of the mission.

    Example (SabTaskMission.lua):
    ```lua
    FocusPt.UnloadMissionPictures()
    ```
]]
function FocusPt.UnloadMissionPictures()
end
