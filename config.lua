---@diagnostic disable: lowercase-global

name = "The Saboteur Lua API"

words = {
    'Actor%.%w+',
    'AttractionPt%.%w+',
    'Checkpoint%.%w+',
    'Cin%.%w+',
    'Combat%.%w+',
    'Damage%.%w+',
    'Filter%.%w+',
    'FocusPt%.%w+',
    'Freeplay%.%w+',
    'HUD%.%w+',
    'Inventory%.%w+',
    'Nav%.%w+',
    'Object%.%w+',
    'Render%.%w+',
    'Sabotage%.%w+',
    'SaveLoad%.%w+',
    'Searchlight%.%w+',
    'Sensory%.%w+',
    'Sound%.%w+',
    'Squad%.%w+',
    'Suspicion%.%w+',
    'Train%.%w+',
    'Trigger%.%w+',
    'Util%.%w+',
    'Vehicle%.%w+',
    'Zone%.%w+'
}

configs = {
    {
        key = "Lua.runtime.version",
        action = "set",
        value = "Lua 5.1"
    }
}

unused_configs = {
    {
        key = "Lua.runtime.builtin.debug",
        action = "set",
        value = "disable"
    },
    {
        key = "Lua.runtime.builtin.io",
        action = "set",
        value = "disable"
    },
    {
        key = "Lua.diagnostics.globals",
        action = "add",
        value = "z_dontRef_types"
    },
    {
        key = "Lua.diagnostics.disable",
        action = "add",
        value = "lowercase-global"
    },
    {
        key = "Lua.type.castNumberToInteger",
        action = "set",
        value = true
    },
    {
        key = "Lua.workspace.checkThirdParty",
        action = "set",
        value = false
    },
    {
        key = "Lua.diagnostics.globals",
        action = "add",
        value = "HUD"
    },
    {
        key = "Lua.diagnostics.globals",
        action = "add",
        value = "Util"
    },
}
