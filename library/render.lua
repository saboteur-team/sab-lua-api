---@meta

--[[
    Weather, screen effects, particles, lights and the look of the "will to fight" (WTF) areas.
]]
---@class Render
Render = {}

--[[
    Shakes the camera as after an explosion at this position. Full force inside the inner radius, none outside the outer one.

    Example (Paris_2_Mission_5.lua):
    ```lua
    Render.CameraShakeExplosion(x, y, z, 1 + (self.tSaveInfo.BoilerSplode - 1), 20, 30)
    ```
]]
---@param x number # position
---@param y number # position (height)
---@param z number # position
---@param force number
---@param innerRadius number
---@param outerRadius number
function Render.CameraShakeExplosion(x, y, z, force, innerRadius, outerRadius)
end

--[[
    Goes back to the normal "will to fight" of each area.

    Example (Connect_A1_M5b_BellAnd3Months.lua):
    ```lua
    Render.ClearGlobalWTF()
    ```
]]
function Render.ClearGlobalWTF()
end

--[[
    Sets the strength of the drunk effect. 0 turns it off.
]]
---@param amount number
function Render.DrunkEffectFilter(amount)
end

--[[
    Sets whether it can rain by itself. false also ends the rain and the lightning.

    Example (Paris_3_Mission_1.lua):
    ```lua
    Render.EnableAmbientRain(false)
    ```
]]
---@param enable boolean
function Render.EnableAmbientRain(enable)
end

--[[
    Turns the light halos around people on or off.

    Example (Belle_Interior_Destroyed.lua):
    ```lua
    Render.EnableHumanHalos(false)
    ```
]]
---@param enable boolean
function Render.EnableHumanHalos(enable)
end

--[[
    Turns lightning on or off.

    Example (Act_1_Farm.lua):
    ```lua
    Render.EnableLightning(false)
    ```
]]
---@param enable boolean
function Render.EnableLightning(enable)
end

--[[
    Turns one of the lightning flashes on or off.
]]
---@param index integer
---@param enable boolean
function Render.EnableLightningFlash(index, enable)
end

--[[
    Stops particle effects of an object.

    WARNING: the game reads the effect's name from the wrong parameter, so with a normal handle the name is not respected; use the bone to choose.

    Example (ScriptSequence.lua):
    ```lua
    Render.EndFX(ScriptSequence.CheckForHandle(tCommandParameters[3]), tCommandParameters[1], tCommandParameters[2])
    ```
]]
---@param object Handle
---@param effect string
---@param bone? string
function Render.EndFX(object, effect, bone)
end

--[[
    Fades the screen to black (true) or back (false).

    Example (Paris_4_Mission_1.lua):
    ```lua
    Render.FadeScreen(true, 0.5)
    ```
]]
---@param fadeOut boolean
function Render.FadeScreen(fadeOut)
end

--[[
    Fades the screen to a color in the given time. The values go from 0 to 255; a = 0 makes the screen clear again.

    Example (__UtilFunctions.lua):
    ```lua
    Render.FadeTo(0, 0, 0, 0, a_nSeconds)
    ```
]]
---@param r integer
---@param g integer
---@param b integer
---@param a integer
---@param time number
function Render.FadeTo(r, g, b, a, time)
end

--[[
    DOES NOTHING in the released game.

    Was meant to set the heat shimmer effect of the screen.

    Example (Paris_2_Mission_5.lua):
    ```lua
    Render.HeatShimmerFilter(0.3, 1.3, 1, 0.9)
    ```
]]
---@deprecated
---@param a number
---@param b number
---@param c number
---@param d number
function Render.HeatShimmerFilter(a, b, c, d)
end

--[[
    Stops all moving textures.
]]
function Render.PauseUVScrolling()
end

--[[
    Shows a text over a person for the given time in seconds.

    Example (testCrossingGuard.lua):
    ```lua
    Render.PrintDialogue(userTable.uGuard, "Hey, you're no Nazi!", 3)
    ```
]]
---@param actor Handle
---@param text string
---@param time number
function Render.PrintDialogue(actor, text, time)
end

--[[
    DOES NOTHING in the released game.

    Was meant to print a debug message.

    Example (Act_3_Mission_2.lua):
    ```lua
    Render.PrintMessage("Death Car 1 Streamed, should die now")
    ```
]]
---@deprecated
---@param message string
function Render.PrintMessage(message)
end

--[[
    DOES NOTHING in the released game.

    Was meant to show a mission text.
]]
---@deprecated
---@param text string
function Render.PrintMissionText(text)
end

--[[
    Makes it rain. intensity 0 stops the rain, time is the duration of the change in seconds.

    Example (SOE_Zeppelin.lua):
    ```lua
    Render.Rain(0.5, 0.1)
    ```
]]
---@param intensity number
---@param time number
function Render.Rain(intensity, time)
end

--[[
    Sets the time of all moving textures back to 0.
]]
function Render.ResetUVScrolling()
end

--[[
    Restores the normal height of the water.
]]
function Render.ResetWaterLevel()
end

--[[
    Lets the textures move again.
]]
function Render.ResumeUVScrolling()
end

--[[
    DOES NOTHING in the released game.

    Was meant to set the time position of a particle effect.

    Example (DestructionSequence.lua):
    ```lua
    Render.SetFXTime(DestructionSequence.CheckForHandle(tCommandParameters[1]), tCommandParameters[2])
    ```
]]
---@deprecated
---@param object Handle
---@param time number
function Render.SetFXTime(object, time)
end

--[[
    Turns the "will to fight" look (color or black and white) on or off everywhere.

    Example (Act_1_Escape.lua):
    ```lua
    Render.SetGlobalWTF(false)
    ```
]]
---@param enable boolean
function Render.SetGlobalWTF(enable)
end

--[[
    Sets the values of one lightning flash. The meaning of the single values is unknown.
]]
---@param index integer
---@param p2 number
---@param p3 number
---@param p4 number
---@param p5 number
---@param p6 number
---@param p7 number
---@param p8 number
---@param p9 number
---@param p10 number
---@param flashType integer
---@param option1 boolean # meaning unknown
---@param option2 boolean # meaning unknown
function Render.SetLightningFlashParams(index, p2, p3, p4, p5, p6, p7, p8, p9, p10, flashType, option1, option2)
end

--[[
    Sets the height of the water.
]]
---@param height number
function Render.SetWaterLevel(height)
end

--[[
    Shows the "mission complete" display.

    Example (SabTaskMission.lua):
    ```lua
    Render.ShowMissionComplete(id)
    ```
]]
---@param state integer
function Render.ShowMissionComplete(state)
end

--[[
    Starts a particle effect on an object, for example "0FX_Fire06_Small_Torch", or at one of its bones.

    Example (ScriptSequence.lua):
    ```lua
    Render.StartFX(ScriptSequence.CheckForHandle(tCommandParameters[3]), tCommandParameters[1], tCommandParameters[2])
    ```
]]
---@param object Handle
---@param effect string
---@param bone? string
function Render.StartFX(object, effect, bone)
end

--[[
    Highlights an object, with the name of a highlight blueprint.

    Example (Paris_2_Mission_5.lua):
    ```lua
    Render.StartHighlight(hItem, sBP)
    ```
]]
---@param object Handle
---@param highlight string
function Render.StartHighlight(object, highlight)
end

--[[
    Ends the highlight of an object.
]]
---@param object Handle
function Render.StopHighlight(object)
end

--[[
    Turns a group of lights on or off.

    Example (DestructionSequence.lua):
    ```lua
    Render.ToggleLights(tCommandParameters[1], tCommandParameters[2])
    ```
]]
---@param group integer
---@param on boolean
function Render.ToggleLights(group, on)
end

--[[
    Changes from one look to another in the given time.
]]
---@param from string
---@param to string
---@param time number
function Render.WTFBlendOverrideBlueprint(from, to, time)
end

--[[
    Removes the look set with WTFSetHighOverrideBlueprint.
]]
function Render.WTFClearHighOverrideBlueprint()
end

--[[
    Removes the look set with WTFSetLowOverrideBlueprint.
]]
function Render.WTFClearLowOverrideBlueprint()
end

--[[
    Removes the look set with WTFSetOverrideBlueprint.

    Example (Act_1_Factory.lua):
    ```lua
    Render.WTFClearOverrideBlueprint()
    ```
]]
function Render.WTFClearOverrideBlueprint()
end

--[[
    Turns a "will to fight" node on.
]]
---@param node string
function Render.WTFEnableNode(node)
end

--[[
    Leaves the active "will to fight" portal.

    Example (Hotel_Interior.lua):
    ```lua
    Render.WTFExitActivePortal()
    ```
]]
function Render.WTFExitActivePortal()
end

--[[
    Finishes the running change of an area at once.
]]
function Render.WTFFinishTransition()
end

--[[
    Returns the "will to fight" at a position.
]]
---@param x number # position
---@param y number # position (height)
---@param z number # position
---@return number
function Render.WTFGetInfluence(x, y, z)
end

--[[
    Sets the length of the blast when an area changes.
]]
---@param time number
function Render.WTFOverrideTransitionBlastTime(time)
end

--[[
    Sets the object from which the change of an area spreads.
]]
---@param object string
function Render.WTFOverrideTransitionPosition(object)
end

--[[
    Sets the moment at which an area changes.
]]
---@param time number
function Render.WTFOverrideTransitionSwitchTime(time)
end

--[[
    Sets the look for areas with high will to fight.
]]
---@param blueprint string
function Render.WTFSetHighOverrideBlueprint(blueprint)
end

--[[
    Sets the look for areas with low will to fight.
]]
---@param blueprint string
function Render.WTFSetLowOverrideBlueprint(blueprint)
end

--[[
    Uses this look everywhere, for example "WillToFight_BelleDeNuit_High".

    Example (Act_3_Mission_5.lua):
    ```lua
    Render.WTFSetOverrideBlueprint("WillToFight_INT_WallHall_Main")
    ```
]]
---@param blueprint string
function Render.WTFSetOverrideBlueprint(blueprint)
end
