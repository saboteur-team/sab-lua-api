---@meta

--[[
    Ambient freeplay: the side targets on the map, their tags and totals, and collectables.
]]
---@class Freeplay
Freeplay = {}

--[[
    Keeps the ambient targets of a zone, such as "P1S", out of the saved game, or allows them again with false.

    Example (Connect_AmbientFP.lua):
    ```lua
    Freeplay.BlockZoneForSave("P1S", false)
    ```
]]
---@param zone string
---@param block? boolean
function Freeplay.BlockZoneForSave(zone, block)
end

--[[
    Returns a list of all ambient freeplay tags.

    Example (AmbientRubberStamp.lua):
    ```lua
    local tAmbientTagList = Freeplay.GetAllAmbientTags()
    ```
]]
---@return table
function Freeplay.GetAllAmbientTags()
end

--[[
    Fills the table with the number of finished ambient targets, per area and type. Returns true if the numbers are valid.

    Example (AmbientRubberStamp.lua):
    ```lua
    local bCompleteInited = Freeplay.GetAmbientCompleteTable(self.tAmbientComplete)
    ```
]]
---@param complete table
---@return boolean
function Freeplay.GetAmbientCompleteTable(complete)
end

--[[
    Fills the table with the number of ambient targets, per area and type. Returns true if the numbers are valid.

    Example (AmbientRubberStamp.lua):
    ```lua
    local bTotalsInited = Freeplay.GetAmbientTotalsTable(self.tAmbientTotals)
    ```
]]
---@param totals table
---@return boolean
function Freeplay.GetAmbientTotalsTable(totals)
end

--[[
    Returns the type of an ambient target, or nil.

    Example (AmbientRubberStamp.lua):
    ```lua
    local my_hType = Freeplay.GetAmbientTypeFromTag(hTag)
    ```
]]
---@param tag Handle
---@return Handle?
function Freeplay.GetAmbientTypeFromTag(tag)
end

--[[
    Returns how many collectables the player has found.

    Example (AmbientRubberStamp.lua):
    ```lua
    local nCount = Freeplay.GetNumCollectablesCollected()
    ```
]]
---@return integer
function Freeplay.GetNumCollectablesCollected()
end

--[[
    Returns how many collectables there are.

    Example (AmbientRubberStamp.lua):
    ```lua
    local nTotal = Freeplay.GetTotalCollectables()
    ```
]]
---@return integer
function Freeplay.GetTotalCollectables()
end

--[[
    Returns true if the ambient target is unlocked.
]]
---@param tag Handle
---@return boolean
function Freeplay.IsAmbientTagUnlocked(tag)
end

--[[
    DOES NOTHING in the released game.

    Was meant to tell whether a freeplay achievement is unlocked.

    Example (AmbientRubberStamp.lua):
    ```lua
    local bEiffel = Freeplay.IsFreeplayAchievementUnlocked("EIFFEL")
    ```
]]
---@deprecated
---@param name string
function Freeplay.IsFreeplayAchievementUnlocked(name)
end

--[[
    Resets an ambient target. targets is the list of its objects and count their number.

    Example (AmbientRubberStamp.lua):
    ```lua
    Freeplay.ResetAmbientTag(hTag, nSizeofTable, tTargets)
    ```
]]
---@param tag Handle|string
---@param count integer
---@param targets table # the list of its objects and count their number
function Freeplay.ResetAmbientTag(tag, count, targets)
end

--[[
    Tells the game the names of the ambient types. The HUD shows the text "ARSHUDNames.<name>" for each.

    Example (AmbientRubberStamp.lua):
    ```lua
    Freeplay.SetAmbientNamesTable(self.tTypes)
    ```
]]
---@param names table
function Freeplay.SetAmbientNamesTable(names)
end

--[[
    Calls your function when the player finishes an ambient target.

    Example (AmbientRubberStamp.lua):
    ```lua
    Freeplay.SetAmbientOnCompleteCallback("AmbientRubberStamp.OnComplete", self)
    ```
]]
---@param callback string # the function to call, as "Module.Function"
---@param self? table # given to your function as its first value
---@param data? table # a list; its values are given to your function at the end
function Freeplay.SetAmbientOnCompleteCallback(callback, self, data)
end

--[[
    Calls your function when the ambient freeplay starts up.

    Example (AmbientRubberStamp.lua):
    ```lua
    Freeplay.SetAmbientOnInitCallback("AmbientRubberStamp.OnInit", self)
    ```
]]
---@param callback string # the function to call, as "Module.Function"
---@param self? table # given to your function as its first value
---@param data? table # a list; its values are given to your function at the end
function Freeplay.SetAmbientOnInitCallback(callback, self, data)
end

--[[
    Calls your function when the ambient freeplay is loaded again.

    Example (AmbientRubberStamp.lua):
    ```lua
    Freeplay.SetAmbientOnReloadCallback("AmbientRubberStamp.OnEnter", self)
    ```
]]
---@param callback string # the function to call, as "Module.Function"
---@param self? table # given to your function as its first value
---@param data? table # a list; its values are given to your function at the end
function Freeplay.SetAmbientOnReloadCallback(callback, self, data)
end

--[[
    Calls your function when the player picks up a collectable.

    Example (AmbientRubberStamp.lua):
    ```lua
    Freeplay.SetupCollectableCallback("AmbientRubberStamp.CollectablePickedUp", self)
    ```
]]
---@param callback string # the function to call, as "Module.Function"
---@param self? table # given to your function as its first value
---@param data? table # a list; its values are given to your function at the end
function Freeplay.SetupCollectableCallback(callback, self, data)
end

--[[
    Unloads the ambient freeplay, or loads it again with false.

    Example (Act_3_Mission_1.lua):
    ```lua
    Freeplay.UnloadAmbientFreeplay(false)
    ```
]]
---@param unload? boolean
function Freeplay.UnloadAmbientFreeplay(unload)
end

--[[
    Unlocks one ambient target by its tag, for example "fp_amb_p1_radar_07".

    Example (Paris_1_Mission_1.lua):
    ```lua
    Freeplay.UnlockAmbientTag("fp_amb_p1_searchlight_15", false, false)
    ```
]]
---@param tag Handle|string
---@param option1? boolean # meaning unknown
---@param option2? boolean # meaning unknown
function Freeplay.UnlockAmbientTag(tag, option1, option2)
end

--[[
    Unlocks all ambient targets of the types in the list.

    Example (AmbientRubberStamp.lua):
    ```lua
    Freeplay.UnlockAmbientType(tTypes, true, true)
    ```
]]
---@param types table
---@param option1? boolean # meaning unknown
---@param option2? boolean # meaning unknown
function Freeplay.UnlockAmbientType(types, option1, option2)
end

--[[
    DOES NOTHING in the released game.

    Was meant to unlock a freeplay achievement, for example "AFP_ANY".

    Example (AmbientRubberStamp.lua):
    ```lua
    Freeplay.UnlockFreeplayAchievement("AFP_EACH_TYPE")
    ```
]]
---@deprecated
---@param name string
function Freeplay.UnlockFreeplayAchievement(name)
end

--[[
    Tells the game how many ambient targets are done, per area and type.

    Example (AmbientRubberStamp.lua):
    ```lua
    Freeplay.UpdateAmbientCompleteTable(self.tAmbientComplete)
    ```
]]
---@param complete table
function Freeplay.UpdateAmbientCompleteTable(complete)
end

--[[
    Tells the game how many ambient targets there are, per area and type.

    Example (AmbientRubberStamp.lua):
    ```lua
    Freeplay.UpdateAmbientTotalsTable(self.tAmbientTotals)
    ```
]]
---@param totals table
function Freeplay.UpdateAmbientTotalsTable(totals)
end
