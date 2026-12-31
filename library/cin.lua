---@meta

--[[
    Cinematics, conversations, subtitles and movies.
]]
---@class Cin
Cin = {}

--[[
    Moves an object along its spline path, without a full cinematic. loop: start again at the end. resetMotion: give the object its normal physics back afterwards. The callback runs at the end.

    Example (AAManager.lua):
    ```lua
    Cin.ActivateObjectSpline(sSpline, false, false)
    ```
]]
---@param name string
---@param loop? boolean # start again at the end
---@param resetMotion? boolean # give the object its normal physics back afterwards
---@param callback? string # the function to call, as "Module.Function"
---@param self? table # given to your function as its first value
---@param data? table # a list; its values are given to your function at the end
function Cin.ActivateObjectSpline(name, loop, resetMotion, callback, self, data)
end

--[[
    Sets whether enemies may attack during cinematics.

    Example (Paris_1_Mission_1.lua):
    ```lua
    Cin.AllowAttackingDuringCinematics(false)
    ```
]]
---@param allow boolean
function Cin.AllowAttackingDuringCinematics(allow)
end

--[[
    Sets whether people can be hurt during cinematics.

    Example (Paris_1_Mission_1.lua):
    ```lua
    Cin.AllowHumanDamage(false)
    ```
]]
---@param allow boolean
function Cin.AllowHumanDamage(allow)
end

--[[
    Calls your function when the demo movie ends. A leftover of the demo version.
]]
---@param callback string # the function to call, as "Module.Function"
---@param self? table # given to your function as its first value
---@param data? table # a list; its values are given to your function at the end
function Cin.BinkDemoCallback(callback, self, data)
end

--[[
    Plays the demo movie "Sab_20_sec". A leftover of the demo version.
]]
function Cin.BinkDemoPlay()
end

--[[
    Answers a condition a conversation asked a script for.

    Example (__UtilFunctions.lua):
    ```lua
    Cin.ConversationConditionPassed(ConversationID, bCompleted)
    ```
]]
---@param conversation integer
---@param passed boolean
function Cin.ConversationConditionPassed(conversation, passed)
end

--[[
    DOES NOTHING in the released game.

    A debug function. Was meant to teleport the player.
]]
---@deprecated
function Cin.DEBUGTeleportToLocator()
end

--[[
    Stops a movement started with ActivateObjectSpline.
]]
---@param name string
---@param finishLoop? boolean
function Cin.DeactivateObjectSpline(name, finishLoop)
end

--[[
    Returns the number of the conversation the person is in.
]]
---@param actor Handle
---@return integer
function Cin.GetHumanConversationID(actor)
end

--[[
    Returns the text in the player's language, for example for "P2M5_Text.TelephoneWire", or nil if there is none.

    Example (GameTips.lua):
    ```lua
    Cin.GetLocalizedText("tooltips.Suspicionyellowflashtip")
    ```
]]
---@param textId string
---@return string?
function Cin.GetLocalizedText(textId)
end

--[[
    Returns the object a spline cinematic moves, or nil. The option is true by default; the scripts pass false.

    Example (Paris_6_Mission_1.lua):
    ```lua
    self.hZepHandle = Cin.GetSplineObject("CIN_P6M1_MiniZep2", false)
    ```
]]
---@param name string
---@param option? boolean # meaning unknown
---@return Handle?
function Cin.GetSplineObject(name, option)
end

--[[
    Interrupts a conversation, given by its name or its number.

    Example (Paris_1_Mission_1B.lua):
    ```lua
    Cin.InterruptConversation("P1M1_Belle_TaskStart")
    ```
]]
---@param conversation string|integer
function Cin.InterruptConversation(conversation)
end

--[[
    Returns true if the person takes part in a conversation right now.

    Example (Paris_4_Mission_1.lua):
    ```lua
    Cin.IsHumanInConversation(self.hExitSkylar)
    ```
]]
---@param actor Handle|string
---@return boolean
function Cin.IsHumanInConversation(actor)
end

--[[
    Returns true if the player is near the place of a cinematic, given as an object or its name. Height doesn't count.

    Example (Paris_1_Mission_1.lua):
    ```lua
    Cin.IsPlayerCloseToCinematic("Missions\\paris_1\\mission_1\\CineLoc1(11)")
    ```
]]
---@param locator Handle|string
---@return boolean
function Cin.IsPlayerCloseToCinematic(locator)
end

--[[
    Loads a cinematic ahead of time. The callback runs when it is loaded.

    Example (Connect_A3_M6b_BackToParis.lua):
    ```lua
    Cin.LoadCinematic("410_CinA_VallaBoom-FlightTime")
    ```
]]
---@param name string
---@param callback? string # the function to call, as "Module.Function"
---@param self? table # given to your function as its first value
---@param data? table # a list; its values are given to your function at the end
function Cin.LoadCinematic(name, callback, self, data)
end

--[[
    Loads a file with localized texts.
]]
---@param name string
function Cin.LoadGameTextFile(name)
end

--[[
    Pauses a running cinematic.

    Example (Paris_6_Mission_1.lua):
    ```lua
    Cin.PauseCinematic("CIN_P6M1_MiniZep2")
    ```
]]
---@param name string
function Cin.PauseCinematic(name)
end

--[[
    Plays a Bink movie from the game's Bink folder.
]]
---@param name string
---@param option1? boolean # meaning unknown
---@param option2? boolean # meaning unknown
function Cin.PlayBinkMovie(name, option1, option2)
end

--[[
    Plays a cinematic. loop may be left out: the callback can follow the name directly. The callback runs when the cinematic ends. quickTransition uses a very short fade (0.1 seconds). musicLocale is the music that plays with it.

    Example (P2FP_RadioSwap.lua):
    ```lua
    Cin.PlayCinematic("WTF_FP_PlayMyMusic", false, "P2FP_RadioSwap.DoCleanup", self, {2}, false, "")
    ```
]]
---@param name string
---@param loop? boolean
---@param callback? string # the function to call, as "Module.Function"
---@param self? table # given to your function as its first value
---@param data? table # a list; its values are given to your function at the end
---@param quickTransition? boolean
---@param musicLocale? string # the music that plays with it
---@overload fun(name: string, callback?: string, self?: table, data?: table, quickTransition?: boolean, musicLocale?: string)
function Cin.PlayCinematic(name, loop, callback, self, data, quickTransition, musicLocale)
end

--[[
    Plays a sequence of animations with text and sound. The table can have the fields Target1, Target2 (handles), Text1, Text2, Sound1, Sound2, Anim1 and Anim2 (names).
]]
---@param actor Handle
---@param name string
---@param values table
function Cin.PlayComplexAnim(actor, name, values)
end

--[[
    Plays a conversation. The callback runs when it ends. waitForHud: it starts only after a screen that stops the game is closed.

    Example (Act_3_Mission_1.lua):
    ```lua
    Cin.PlayConversation(a_sConvFile, "Act_3_Mission_1.CueConvPlayer", self, {a_sConvFile2, a_sConvFile3, a_Delay})
    ```
]]
---@param name string
---@param callback? string # the function to call, as "Module.Function"
---@param self? table # given to your function as its first value
---@param data? table # a list; its values are given to your function at the end
---@param waitForHud? boolean # it starts only after a screen that stops the game is closed
function Cin.PlayConversation(name, callback, self, data, waitForHud)
end

--[[
    Plays a conversation with certain people: speakers is a list of handles for "Speaker1", "Speaker2" and so on.

    Example (P1FP_Traitor.lua):
    ```lua
    Cin.PlayConversationWith("P1FP_Traitor_SnitchConvo2", {self.hSnitch}, "P1FP_Traitor.GameChanger", self, {true})
    ```
]]
---@param name string
---@param speakers table
---@param callback? string # the function to call, as "Module.Function"
---@param self? table # given to your function as its first value
---@param data? table # a list; its values are given to your function at the end
function Cin.PlayConversationWith(name, speakers, callback, self, data)
end

--[[
    Prepares a cinematic, so that it can start without delay.
]]
---@param name string
function Cin.PrePlayCinematic(name)
end

--[[
    Releases a text file loaded with LoadGameTextFile.
]]
---@param name string
function Cin.ReleaseGameTextFile(name)
end

--[[
    DOES NOTHING in the released game.

    Was meant to turn streaming for cinematics on or off.

    Example (P3FP_FountainSniper.lua):
    ```lua
    Cin.SetCinematicStreaming(true)
    ```
]]
---@deprecated
---@param enable? boolean
function Cin.SetCinematicStreaming(enable)
end

--[[
    Sets the music for the start of the next cinematic.
]]
---@param locale string
---@param intensity string
---@param trigger string
---@param stop string
function Cin.SetEnterMusicOverride(locale, intensity, trigger, stop)
end

--[[
    Sets the music for the end of the next cinematic.

    Example (Act_1_Race.lua):
    ```lua
    Cin.SetExitMusicOverride("cin_116_CinB_FollowD", "Cinematic", "In", "Cinematic")
    ```
]]
---@param locale string
---@param intensity string
---@param trigger string
---@param stop string
function Cin.SetExitMusicOverride(locale, intensity, trigger, stop)
end

--[[
    DOES NOTHING in the released game.

    Was meant to set the weight of a speaker.
]]
---@deprecated
function Cin.SetSpeakerWeight()
end

--[[
    Stops the Bink movie.
]]
function Cin.StopBinkMovie()
end

--[[
    Stops a cinematic. With finishLoop it plays the current loop to its end first.

    Example (CinematicSpawner.lua):
    ```lua
    Cin.StopCinematic(self.SMEDTable.sCinematic, self.SMEDTable.bImmediateDespawn)
    ```
]]
---@param name string
---@param finishLoop? boolean
function Cin.StopCinematic(name, finishLoop)
end

--[[
    Stops a conversation, given by its name or its number.

    Example (Paris_4_Mission_1.lua):
    ```lua
    Cin.StopConversation("P4M1_Escape_TruckDam_Skylar_Heavily")
    ```
]]
---@param conversation string|integer
function Cin.StopConversation(conversation)
end

--[[
    DOES NOTHING in the released game.

    Was meant to turn subtitles on or off.

    Example (P1FP_Traitor.lua):
    ```lua
    Cin.SubtitlesOn(false)
    ```
]]
---@deprecated
---@param on? boolean
function Cin.SubtitlesOn(on)
end
