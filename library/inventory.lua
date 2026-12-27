---@meta

--[[
    Weapons, ammunition, items and money.
]]
---@class Inventory
Inventory = {}

--[[
    Makes the person drop an item.

    Example (P1FP_RoofFetch01.lua):
    ```lua
    Inventory.DetachItem(hSab, Handle(gsP1Fetch01 .. "target\\WineBottle"), true)
    ```
]]
---@param actor Handle
---@param item Handle
---@param option? boolean # meaning unknown
function Inventory.DetachItem(actor, item, option)
end

--[[
    Sets whether dead enemies leave ammunition behind.
]]
---@param enable? boolean
function Inventory.EnableAmmoDrops(enable)
end

--[[
    Returns how much ammunition of a kind the person has. "WTF_Token" and other counters work, too.

    Example (Saboteur.lua):
    ```lua
    local nCurrentTokens = Inventory.GetAmmoCount(tSabSelf.hController, "WTF_Token")
    ```
]]
---@param actor Handle
---@param ammo Handle|string
---@return integer
function Inventory.GetAmmoCount(actor, ammo)
end

--[[
    Returns how many items of this kind the person carries.

    Example (Paris_1_Mission_6.lua):
    ```lua
    local dynomites = Inventory.GetCountOfType(hSab, "WP_SAB_DynamiteFuse")
    ```
]]
---@param actor Handle
---@param item string
---@return integer
function Inventory.GetCountOfType(actor, item)
end

--[[
    Returns the item of this kind the person carries.

    Example (Paris_3_Mission_1.lua):
    ```lua
    Inventory.GetItemOfType(hVeronique, "WP_PS_Luger")
    ```
]]
---@param actor Handle
---@param item string
---@return Handle
function Inventory.GetItemOfType(actor, item)
end

--[[
    Returns how much money the player can own.
]]
---@return number
function Inventory.GetMaxDollars()
end

--[[
    Returns how much money (contraband) the player has.

    Example (Connect_P2Papers.lua):
    ```lua
    local nContraband = Inventory.GetMoney()
    ```
]]
---@return number
function Inventory.GetMoney()
end

--[[
    Gives a person ammunition of a kind. Also works with a random object blueprint, which gives all its kinds.

    Example (Saboteur.lua):
    ```lua
    Inventory.GiveAmmo(tSabSelf.hController, "WTF_Token", nNeededTokens)
    ```
]]
---@param actor Handle
---@param ammo Handle|string
---@param amount integer
function Inventory.GiveAmmo(actor, ammo, amount)
end

--[[
    Gives a person an item, for example "WP_GR_StickGrenade". ammo: how much ammunition it comes with.

    Example (P1FP_NaziParty.lua):
    ```lua
    Inventory.GiveItem(self.tAPCPassengers[i], "WP_GR_StickGrenade", false)
    ```
]]
---@param actor Handle
---@param item Handle|string
---@param equip boolean
---@param ammo? integer # how much ammunition it comes with
function Inventory.GiveItem(actor, item, equip, ammo)
end

--[[
    Gives the player money (contraband). Give an amount, or the name of a random object blueprint that decides the amount.

    Example (RewardsManager.lua):
    ```lua
    Inventory.GiveMoney(RewardsManager.RWDList[sMissionName].ContrabandType[1])
    ```
]]
---@param amount number|Handle|string
---@param text? integer|string
function Inventory.GiveMoney(amount, text)
end

--[[
    Returns true if the person has a firearm.

    Example (BelleInteriorSceneManager.lua):
    ```lua
    Inventory.HasAnyGuns(hSab)
    ```
]]
---@param actor Handle
---@return boolean
function Inventory.HasAnyGuns(actor)
end

--[[
    Returns true if the person carries exactly this item.

    Example (P2FP_MadeleineSniper.lua):
    ```lua
    Inventory.HasItem(hSab, Handle("Missions\\freeplay\\p2\\mis_madeleine_sniper\\res_props\\WP_RF_Karbine_Scope"))
    ```
]]
---@param actor Handle
---@param item Handle
---@return boolean
function Inventory.HasItem(actor, item)
end

--[[
    Returns true if the person has a weapon in any of its slots, not only in the hand.
]]
---@param actor Handle
---@return boolean
function Inventory.HasWeapon(actor)
end

--[[
    Makes the person put the weapon away.

    Example (SOE_2_Mission_2.lua):
    ```lua
    Inventory.HolsterWeapons(hSkylar)
    ```
]]
---@param actor Handle
function Inventory.HolsterWeapons(actor)
end

--[[
    Returns a list of all items the person carries.
]]
---@param actor Handle
---@return table
function Inventory.List(actor)
end

--[[
    Returns a list of the items of this kind the person carries.
]]
---@param actor Handle
---@param item string
---@return table
function Inventory.ListOfType(actor, item)
end

--[[
    Takes all weapons and ammunition from a person.

    Example (Act_3_Mission_1.lua):
    ```lua
    Inventory.RemoveAllWeapons(hLuc)
    ```
]]
---@param actor Handle
function Inventory.RemoveAllWeapons(actor)
end

--[[
    Sets how much money the player can own.
]]
---@param maximum number
function Inventory.SetMaxDollars(maximum)
end
