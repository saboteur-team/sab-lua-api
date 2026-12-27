---@meta

--[[
    Sound banks, sound events, music and chatter.
]]
---@class Sound
Sound = {}

--[[
    Starts a sound emitter of the world.

    Example (Paris_2_Mission_5.lua):
    ```lua
    Sound.ActivateSoundEmitter(Handle(gsP2M5Dir .. "sound\\P2M5_BoilerExplo"))
    ```
]]
---@param emitter Handle
function Sound.ActivateSoundEmitter(emitter)
end

--[[
    Plays a sound event on an object and returns its handle for StopSoundEvent.

    Example (ScriptSequence.lua):
    ```lua
    Sound.AttachSoundEvent(a_EntitySelf.hController, tCommandParameters[1])
    ```
]]
---@param object Handle
---@param event string
---@return Handle
function Sound.AttachSoundEvent(object, event)
end

--[[
    Stops a sound emitter of the world.

    Example (Paris_2_Mission_5.lua):
    ```lua
    Sound.DeactivateSoundEmitter(Handle(gsP2M5Dir .. "sound\\P2M5_boilerGood_01"))
    ```
]]
---@param emitter Handle
function Sound.DeactivateSoundEmitter(emitter)
end

--[[
    Stops the comments of everyone.

    Example (Connect_P3_M1b_KesslerAtDoppelsieg.lua):
    ```lua
    Sound.DisableAllChatter()
    ```
]]
function Sound.DisableAllChatter()
end

--[[
    Turns the loudspeakers in the streets off.
]]
function Sound.DisableLoudSpeakers()
end

--[[
    Stops Sean's comments.

    Example (Act_1_GetCaught.lua):
    ```lua
    Sound.DisableSeanChatter()
    ```
]]
function Sound.DisableSeanChatter()
end

--[[
    Allows the comments of everyone.

    Example (Act_3_Mission_2.lua):
    ```lua
    Sound.EnableAllChatter()
    ```
]]
function Sound.EnableAllChatter()
end

--[[
    Turns the loudspeakers in the streets on.
]]
function Sound.EnableLoudSpeakers()
end

--[[
    Allows Sean's comments.

    Example (Act_1_GetCaught.lua):
    ```lua
    Sound.EnableSeanChatter()
    ```
]]
function Sound.EnableSeanChatter()
end

--[[
    Loads a sound bank, for example "m_A1M4_planes.bnk". The callback receives the bank's name when it is loaded.

    Example (P3FP_Jardin.lua):
    ```lua
    Sound.LoadSoundBank("m_P3FP_Jardin", "P3FP_Jardin.WhistleDelay", self)
    ```
]]
---@param bank string
---@param callback? string # the function to call, as "Module.Function"
---@param self? table # given to your function as its first value
---@param data? table # a list; its values are given to your function at the end
function Sound.LoadSoundBank(bank, callback, self, data)
end

--[[
    Plays a short piece of music, for example "Success_Stab".

    Example (SabTaskMission.lua):
    ```lua
    Sound.PlayMusicStab("Success_Stab")
    ```
]]
---@param name string
function Sound.PlayMusicStab(name)
end

--[[
    Plays a sound event without a place in the world and returns its handle.

    Example (Paris_6_Mission_1.lua):
    ```lua
    Sound.PlayOwnerlessSoundEvent("prison_break_gate_crash_cameracut")
    ```
]]
---@param event string
---@return Handle
function Sound.PlayOwnerlessSoundEvent(event)
end

--[[
    Speaks a text of the game's text files from an object.
]]
---@param object Handle|string
---@param textId string
function Sound.PlayTextID(object, textId)
end

--[[
    Gives a sound bank free; it is unloaded when nobody uses it any more. With force at once.

    Example (P3FP_RadioSabotage.lua):
    ```lua
    Sound.ReleaseSoundBank("m_P3FP_RadioSabotage.bnk")
    ```
]]
---@param bank string
---@param force? boolean
function Sound.ReleaseSoundBank(bank, force)
end

--[[
    Goes back to the normal music.

    Example (Act_1_BarFight.lua):
    ```lua
    Sound.ResetMusicLocale()
    ```
]]
function Sound.ResetMusicLocale()
end

--[[
    Sets the music for a place or mission, for example "A1M4_Escape", and optionally its state.

    Example (Paris_1_Mission_1B.lua):
    ```lua
    Sound.SetMusicLocale("m_P1M1b_LaVilletteLiberate", "freePrisoners")
    ```
]]
---@param locale string
---@param state? string
function Sound.SetMusicLocale(locale, state)
end

--[[
    Sets a global value (RTPC) of the sound engine.
]]
---@param name string
---@param value number
function Sound.SetParam(name, value)
end

--[[
    Sets a state of the sound engine.
]]
---@param group string
---@param state string
function Sound.SetState(group, state)
end

--[[
    Changes a global value of the sound engine over time.
]]
---@param name string
---@param from number
---@param to number
---@param time number
---@param delay number
function Sound.SetTimedParam(name, from, to, time, delay)
end

--[[
    Stops a sound. With one value it is the handle of a sound without an owner, with two the object and the handle.

    Example (Paris_6_Mission_1.lua):
    ```lua
    Sound.StopSoundEvent(self.hTrucky, self.hSoundSputter)
    ```
]]
---@param objectOrEvent Handle
---@param event? Handle
function Sound.StopSoundEvent(objectOrEvent, event)
end

--[[
    Unloads a sound bank.

    Example (P3FP_BiggerGun.lua):
    ```lua
    Sound.UnloadSoundBank("m_fp_P3FP_PantheonGun.bnk")
    ```
]]
---@param bank string
function Sound.UnloadSoundBank(bank)
end
