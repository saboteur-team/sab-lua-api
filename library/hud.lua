---@meta

--[[
    The display: templates, objectives, markers, progress bars, messages, minimap, GPS and tutorials.
]]
---@class HUD
HUD = {}

---The parts of the HUD.
---@alias HUDTypes integer
---| 0 # Credits
---| 1 # TitleScreen
---| 2 # Crosshairs
---| 3 # BirdHunt
---| 4 # DamageIndicator
---| 5 # HealthBar
---| 6 # MoneyTracker
---| 7 # Sabotage
---| 8 # DebugText
---| 9 # ObjectiveTray
---| 10 # ToolTipBox
---| 11 # UpdateBox
---| 12 # SubtitleBox
---| 13 # DirectionalArrow
---| 14 # Timer
---| 15 # SuspicionMeter
---| 16 # ButtonSelect
---| 17 # Inventory
---| 18 # Tutorial
---| 19 # ButtonPrompt
---| 20 # MiniGameValve
---| 21 # CarDashboard
---| 22 # Minimap
---| 23 # PerksPopup
---| 24 # MissionMessage
---| 25 # MissionMessageNotification
---| 26 # MissionComplete
---| 27 # LanguageSelect
---| 28 # Legal
---| 29 # DLCMiniGame
---| 30 # BladeScreen
---| 31 # StartScreen
---| 32 # Shop
---| 33 # Garage
---| 34 # LoadingScreen
---| 35 # PauseMenu
---| 36 # AdvancedTutorial
---| 37 # SignIn
---| 38 # KeyboardUI
---| 39 # AutoSave
---| 40 # Messagebox

--[[
    Shows a button prompt from a blueprint and returns its number. The callback runs when the button is pressed.
]]
---@param blueprint string
---@param time? number
---@param callback? string # the function to call, as "Module.Function"
---@param self? table # given to your function as its first value
---@param data? table # a list; its values are given to your function at the end
---@return integer
function HUD.AddButtonPrompt(blueprint, time, callback, self, data)
end

--[[
    Shows an amount of contraband with a text. The game's scripts pass 2 and two numbers that are put into the text.

    Example (AmbientRubberStamp.lua):
    ```lua
    HUD.AddContraband(nMoney, szText, 2, a_nNumerator, a_nDenominator, bForce)
    ```
]]
---@param amount number
---@param textId string
---@param valueCount? integer
---@param value1? any
---@param value2? any
---@param force? boolean
function HUD.AddContraband(amount, textId, valueCount, value1, value2, force)
end

--[[
    Shows a mark on the ground at an object. Returns true if it worked.

    Example (SabTaskObjective.lua):
    ```lua
    HUD.AddGroundDecal(hValue)
    ```
]]
---@param object Handle
---@return boolean
function HUD.AddGroundDecal(object)
end

--[[
    Adds tips to the loading screen: a list of text IDs.

    Example (RewardsManager.lua):
    ```lua
    HUD.AddLoadScreenTutorials(tPart1Table)
    ```
]]
---@param textIds table
function HUD.AddLoadScreenTutorials(textIds)
end

--[[
    Adds an objective to the list and returns its number. objectiveType is one of the eOT_ values, status one of the eOS_ values (default eOS_ACTIVE). text is a text ID, or the text itself. parent: the number of the objective this one belongs to. focusPt: the number of a focus point (see FocusPt.Create).

    Example (SabTaskObjective.lua):
    ```lua
    hMessage = HUD.AddObjective(ObjIcon, sString, priority, MainID, bOptional, 2)
    ```
]]
---@param objectiveType ObjectiveType # one of the eOT_ values
---@param text string # a text ID, or the text itself
---@param priority integer
---@param parent? integer # the number of the objective this one belongs to
---@param optional? boolean
---@param status? ObjectiveStatus
---@param focusPt? integer # the number of a focus point (see FocusPt.Create)
---@return integer
function HUD.AddObjective(objectiveType, text, priority, parent, optional, status, focusPt)
end

--[[
    Calls your function when the progress bar reaches the value.

    Example (Act_3_Mission_5.lua):
    ```lua
    HUD.AddProgressBarCallback(self.TempObjectiveID, "Act_3_Mission_5.FailureToLaunch", 0, self, {})
    ```
]]
---@param objective integer
---@param callback string # the function to call, as "Module.Function"
---@param value number
---@param self? table # given to your function as its first value
---@param data? table # a list; its values are given to your function at the end
function HUD.AddProgressBarCallback(objective, callback, value, self, data)
end

--[[
    Shows a subtitle for the given time in seconds. text is a text ID, or the text itself. Returns the handle of the message.

    Example (Paris_1_Mission_1.lua):
    ```lua
    HUD.AddSubtitle("P1M1_Text.Message_ReceivedDynamite", 10)
    ```
]]
---@param text string # a text ID, or the text itself
---@param time? number
---@param r? integer
---@param g? integer
---@param b? integer
---@param speakerId? string
---@return Handle
function HUD.AddSubtitle(text, time, r, g, b, speakerId)
end

--[[
    Shows a timer that starts at the given number of seconds and counts down, or up with countUp. At colorChangeTime its color changes to r, g, b (0 to 255).
]]
---@param time number
---@param countUp? boolean
---@param colorChangeTime? number
---@param r? integer
---@param g? integer
---@param b? integer
function HUD.AddTimer(time, countUp, colorChangeTime, r, g, b)
end

--[[
    Shows a tooltip for the given time in seconds. text is a text ID, or the text itself. Returns the handle of the message.

    Example (SabTaskObjective.lua):
    ```lua
    hMessage = HUD.AddToolTip(sString, duration, r, g, b)
    ```
]]
---@param text string # a text ID, or the text itself
---@param time? number
---@param r? integer
---@param g? integer
---@param b? integer
---@return Handle
function HUD.AddToolTip(text, time, r, g, b)
end

--[[
    Shows a message in the update box for the given time in seconds, in the color r, g, b (0 to 255). text is a text ID, or the text itself. after: the handle of a message this one follows. Returns the handle of the message.

    Example (SabTaskObjective.lua):
    ```lua
    hMessage = HUD.AddUpdateBoxText(sString, duration, r, g, b, true)
    ```
]]
---@param text string # a text ID, or the text itself
---@param time? number
---@param r? integer
---@param g? integer
---@param b? integer
---@param newLine? boolean
---@param after? Handle|integer # the handle of a message this one follows
---@return Handle
function HUD.AddUpdateBoxText(text, time, r, g, b, newLine, after)
end

--[[
    Hides the arrow.
]]
function HUD.ArrowOff()
end

--[[
    Shows an arrow that points at an object or a position. After a handle, x, y and z are an offset.
]]
---@param object Handle|number
---@param x? number # position
---@param y? number # position (height)
---@param z? number # position
function HUD.ArrowOn(object, x, y, z)
end

--[[
    Removes all markers.

    Example (SabTask.lua):
    ```lua
    HUD.ClearAllObjectiveMarkers()
    ```
]]
function HUD.ClearAllObjectiveMarkers()
end

--[[
    Removes all objectives.

    Example (Paris_5_Mission_3.lua):
    ```lua
    HUD.ClearAllObjectives()
    ```
]]
function HUD.ClearAllObjectives()
end

--[[
    Removes a button prompt.
]]
---@param prompt integer
function HUD.ClearButtonPrompt(prompt)
end

--[[
    Removes the course.

    Example (Act_3_Mission_1.lua):
    ```lua
    HUD.ClearGPSCourse("ParisRace")
    ```
]]
function HUD.ClearGPSCourse()
end

--[[
    Ends the way of SetGPSTarget.

    Example (Act_1_GetCaught.lua):
    ```lua
    HUD.ClearGPSTarget()
    ```
]]
function HUD.ClearGPSTarget()
end

--[[
    Removes the tips of the loading screen.
]]
function HUD.ClearLoadScreenTutorials()
end

--[[
    Shows the player's real place on the map again.

    Example (Paris_3_Mission_1.lua):
    ```lua
    HUD.ClearPauseMenuPos()
    ```
]]
function HUD.ClearPauseMenuPos()
end

--[[
    Removes the tutorial text.

    Example (Act_1_GetCaught.lua):
    ```lua
    HUD.ClearTutorialText()
    ```
]]
function HUD.ClearTutorialText()
end

--[[
    Removes the waypoint.

    Example (Act_1_Farm.lua):
    ```lua
    HUD.ClearWaypoint()
    ```
]]
function HUD.ClearWaypoint()
end

--[[
    Makes the marker of an object flash. Without an object the icon of the focus points is shown. Returns true if it worked.

    Example (Act_1_BarFight.lua):
    ```lua
    HUD.FlashObjectiveMarker()
    ```
]]
---@param object? Handle
---@return boolean
function HUD.FlashObjectiveMarker(object)
end

--[[
    Makes the restricted areas on the minimap flash.

    Example (Act_1_GetCaught.lua):
    ```lua
    HUD.FlashRestrictedAreas()
    ```
]]
function HUD.FlashRestrictedAreas()
end

--[[
    Returns the value of an objective's progress bar.
]]
---@param objective integer
---@return number
function HUD.GetProgressBarValue(objective)
end

--[[
    Returns the position of the waypoint: x, z.
]]
---@return number
---@return number
function HUD.GetWaypointPosition()
end

--[[
    Returns true if there is a waypoint.
]]
---@return boolean
function HUD.HasWaypoint()
end

--[[
    Keeps the list of objectives on the screen; normally it hides after a while.

    Example (P1FP_Traitor.lua):
    ```lua
    HUD.KeepObjectivesVisible(false)
    ```
]]
---@param visible boolean
function HUD.KeepObjectivesVisible(visible)
end

--[[
    DEBUG FUNCTION: creates one part of the HUD (see HUDTypes).
]]
---@param hudType HUDTypes
---@param movie? string
function HUD.LoadObject(hudType, movie)
end

--[[
    Changes the color of a message. hudType as in RemoveMessage. An earlier test in the game found no effect.
]]
---@param hudType HUDTypes
---@param message Handle
---@param r integer
---@param g integer
---@param b integer
function HUD.ModifyMessageColor(hudType, message, r, g, b)
end

--[[
    Changes the text of a message. hudType as in RemoveMessage.
]]
---@param hudType HUDTypes
---@param message Handle
---@param text string
function HUD.ModifyMessageString(hudType, message, text)
end

--[[
    Pauses the timer (true) or lets it go on (false).
]]
---@param pause boolean
function HUD.PauseTimer(pause)
end

--[[
    Shows one of the tutorials with pictures: a cHTM_Tutorial_ value. The callback runs when the player closes it.

    Example (Paris_1_Mission_1B.lua):
    ```lua
    HUD.PlayAdvancedTutorial(cHTM_Tutorial_WTF, "Paris_1_Mission_1B.Reglastcheckpoint", self)
    ```
]]
---@param template HUDTemplateId
---@param callback? string # the function to call, as "Module.Function"
---@param self? table # given to your function as its first value
---@param data? table # a list; its values are given to your function at the end
function HUD.PlayAdvancedTutorial(template, callback, self, data)
end

--[[
    Removes the icon of a checkpoint from the map.
]]
---@param x number # position
---@param y number # position (height)
---@param z number # position
function HUD.RemoveCheckpointFromMap(x, y, z)
end

--[[
    Removes the mark on the ground. Returns true if it worked.

    Example (SabTaskObjective.lua):
    ```lua
    HUD.RemoveGroundDecal(Handle(hGroundBlip))
    ```
]]
---@param object Handle
---@return boolean
function HUD.RemoveGroundDecal(object)
end

--[[
    Removes a message by its handle. hudType: 10 for tooltips, 11 for the update box, 12 for subtitles.

    Example (SabTaskObjective.lua):
    ```lua
    HUD.RemoveMessage(tTextInfo.MessageType, tTextInfo.MessageHandle)
    ```
]]
---@param hudType HUDTypes # 10 for tooltips, 11 for the update box, 12 for subtitles
---@param message Handle
function HUD.RemoveMessage(hudType, message)
end

--[[
    Removes an objective: as completed, or as cancelled with true.

    Example (SabTaskObjective.lua):
    ```lua
    HUD.RemoveObjective(tTextInfo.MessageHandle, true)
    ```
]]
---@param objective integer
---@param cancelled? boolean
function HUD.RemoveObjective(objective, cancelled)
end

--[[
    Removes the marker of an object. Returns true if it worked.

    Example (AAManager.lua):
    ```lua
    HUD.RemoveObjectiveMarker(Handle(AAManager.GetCannonName(self)))
    ```
]]
---@param object Handle
---@return boolean
function HUD.RemoveObjectiveMarker(object)
end

--[[
    Removes the timer.

    Example (Paris_5_Mission_3.lua):
    ```lua
    HUD.RemoveTimer()
    ```
]]
function HUD.RemoveTimer()
end

--[[
    Allows or forbids the GPS to use the roads inside a trigger region.

    Example (Paris_4_Mission_1B.lua):
    ```lua
    HUD.SetEnableAllGPSEdgesInTrigger("Missions\\paris_4\\mission_1b\\main\\NearCheckpointTrig", true)
    ```
]]
---@param trigger string
---@param enable boolean
function HUD.SetEnableAllGPSEdgesInTrigger(trigger, enable)
end

--[[
    Shows a course, for example the race "ParisRace", on the minimap.

    Example (FP_CountryRace_1.lua):
    ```lua
    HUD.SetGPSCourse("FP_CountryRace_1")
    ```
]]
---@param course string
function HUD.SetGPSCourse(course)
end

--[[
    Shows the way to an object or to a position (x, z) on the minimap.

    Example (SabTaskObjectiveDeliver.lua):
    ```lua
    HUD.SetGPSTarget(hRequiredVehicle)
    ```
]]
---@param target Handle|number
---@param z? number # position
function HUD.SetGPSTarget(target, z)
end

--[[
    Shows the way to the current focus point.
]]
function HUD.SetGPSTargetToFocus()
end

--[[
    Zooms the minimap (true), with an optional factor such as 0.7, or goes back to normal (false).

    Example (Paris_3_Mission_1.lua):
    ```lua
    HUD.SetMinimapZoom(true, 0.7)
    ```
]]
---@param zoom boolean
---@param factor? number
function HUD.SetMinimapZoom(zoom, factor)
end

--[[
    Marks an object or person as an objective. minimapIcon is one of the cMMI_ values, worldIcon one of the cOM_ values. trackOffRadar: keep the icon at the edge of the minimap when the object is far away. Returns true if it worked.

    Example (AmbientRubberStamp.lua):
    ```lua
    HUD.SetObjectiveMarker(hEntity, cMMI_Destroy, cOM_Destroy, true, false, true)
    ```
]]
---@param object Handle
---@param minimapIcon MarkerMinimapIcon # one of the cMMI_ values
---@param worldIcon ObjectiveMarkerType
---@param showOnMinimap? boolean
---@param showInWorld? boolean
---@param trackOffRadar? boolean # keep the icon at the edge of the minimap when the object is far away
---@param height? number
---@param name? string
---@return boolean
function HUD.SetObjectiveMarker(object, minimapIcon, worldIcon, showOnMinimap, showInWorld, trackOffRadar, height, name)
end

--[[
    Sets the status of an objective: one of the eOS_ values, for example eOS_COMPLETED.
]]
---@param objective integer
---@param status ObjectiveStatus
function HUD.SetObjectiveStatus(objective, status)
end

--[[
    Changes the text of an objective. If the text has places for values, give their number and the values, for example 2, done, total.

    Example (SabTaskObjective.lua):
    ```lua
    HUD.SetObjectiveText(hMessage, sNewString, 2, self._CompletedCount, self:GetQuota())
    ```
]]
---@param objective integer
---@param text string
---@param valueCount? integer
---@param value1? any
---@param value2? any
function HUD.SetObjectiveText(objective, text, valueCount, value1, value2)
end

--[[
    Sets the place of the player shown on the map of the pause menu, for example while they are in an interior.

    Example (Paris_3_Mission_1.lua):
    ```lua
    HUD.SetPauseMenuPos(-684.3644, 55.297977, 607.72186)
    ```
]]
---@param x number # position
---@param y number # position (height)
---@param z number # position
function HUD.SetPauseMenuPos(x, y, z)
end

--[[
    Sets the value of an objective's progress bar.

    Example (P1FP_Traitor.lua):
    ```lua
    HUD.SetProgressBarValue(self.hHUDObjective, self.nCurrentAwareness)
    ```
]]
---@param objective integer
---@param value number
function HUD.SetProgressBarValue(objective, value)
end

--[[
    Switches the whole HUD to a template: one of the cHTM_ values, for example cHTM_Default.

    Example (Paris_1_Mission_1B.lua):
    ```lua
    HUD.SetTemplate(cHTM_Tutorial_Disguise)
    ```
]]
---@param template HUDTemplateId
function HUD.SetTemplate(template)
end

--[[
    Sets the picture and the music for the next transition screen.
]]
---@param name? string
---@param locale string
---@param intensity string
function HUD.SetTransitionScreenParams(name, locale, intensity)
end

--[[
    Shows a tutorial text for the given time in seconds. Both are IDs of the game's text files. Returns false if one doesn't exist.

    Example (Saboteur.lua):
    ```lua
    HUD.SetTutorialText(0, tSabSelf.tMultiTip[tSabSelf.nCurrentMultiTipPage], cSOLDIER_JUMP)
    ```
]]
---@param time number
---@param titleId string
---@param textId string
---@return boolean
function HUD.SetTutorialText(time, titleId, textId)
end

--[[
    Sets a waypoint on the map.

    Example (Act_1_Farm.lua):
    ```lua
    HUD.SetWaypoint(1183, -1710)
    ```
]]
---@param x number # position
---@param z number # position
---@param radius? number
function HUD.SetWaypoint(x, z, radius)
end

--[[
    Gives an objective a progress bar: either with the handle of an object, whose health it shows, or with minimum, maximum and start value.

    Example (Act_3_Mission_5.lua):
    ```lua
    HUD.SetupProgressBar(self.TempObjectiveID, self.nTimer, 0, self.nTimer)
    ```
]]
---@param objective integer
---@param targetOrMin? Handle|number
---@param max? number
---@param value? number
function HUD.SetupProgressBar(objective, targetOrMin, max, value)
end

--[[
    Shows the title of a mission, for example "MissionNames_Text.A1M4b".

    Example (SabTaskMission.lua):
    ```lua
    HUD.ShowMissionTitle(tConfig.sSaveMissionNameID, tConfig.sActNameID)
    ```
]]
---@param titleId string
---@param subtitleId? string
function HUD.ShowMissionTitle(titleId, subtitleId)
end

--[[
    Shows or hides the icons of a marker without removing it.

    Example (SabTask.lua):
    ```lua
    HUD.ShowObjectiveMarker(tMarker.Marker, tMarker.bMiniMapIcon, tMarker.bWorldIcon)
    ```
]]
---@param object Handle
---@param showOnMinimap boolean
---@param showInWorld boolean
function HUD.ShowObjectiveMarker(object, showOnMinimap, showInWorld)
end

--[[
    Starts a minigame of the DLC.
]]
---@param name string
function HUD.StartMiniGame(name)
end

--[[
    DEBUG FUNCTION: deletes one part of the HUD (see HUDTypes).
]]
---@param hudType HUDTypes
function HUD.UnloadObject(hudType)
end
