-- Keep Mage Tools Forever's own slash-command handling and combat checks.
-- No changes to MTF's source, saved settings, or frame visibility on load.
local _, class = UnitClass("player")
if class ~= "MAGE" then return end

local LDB = LibStub("LibDataBroker-1.1")

local function Run(command)
    local handler = SlashCmdList and SlashCmdList.MAGETOOLSFOREVER
    if type(handler) == "function" then
        handler(command)
    elseif DEFAULT_CHAT_FRAME then
        DEFAULT_CHAT_FRAME:AddMessage("Mage Tools Forever LDB: /mtf is unavailable; check that Mage Tools Forever loaded.")
    end
end

local function OnClick(_, button)
    if button == "LeftButton" then
        Run(IsShiftKeyDown() and "unlock" or "options")
    elseif button == "RightButton" then
        Run(IsShiftKeyDown() and "lock" or "conjure")
    end
end

-- Mage Tools Forever keeps its rank lists private and its status command
-- prints to chat. Count the same conjured ranks directly from carried items.
local ranks = {
    {"Food", 5349,1113,1114,1487,8075,8076,22895},
    {"Water", 5350,2288,2136,3772,8077,8078,8079},
    {"Mana gems", 5514,5513,8007,8008},
}
local function stock(row)
    local total,best = 0
    for i=2,#row do
        local count = C_Item.GetItemCount(row[i])
        if (issecretvalue and issecretvalue(count)) or type(count)~="number" then return "Unknown" end
        total = total + count
        if count>0 then best = row[i] end
    end
    if not best then return "None" end
    local name = C_Item.GetItemNameByID and C_Item.GetItemNameByID(best)
    return name and (total.." total · "..name) or tostring(total)
end

local function OnTooltipShow(tooltip)
    if not tooltip.NumLines or tooltip:NumLines()==0 then tooltip:AddLine("Mage Tools Forever", 0.4, 0.8, 1) end
    if tooltip.AddDoubleLine and C_Item and C_Item.GetItemCount then
        tooltip:AddDoubleLine("Conjured", "In bags · Best rank", .4,.85,1, .4,.85,1)
        for _,row in ipairs(ranks) do
            local value=stock(row)
            tooltip:AddDoubleLine(row[1],value,1,1,1, value=="None" and 1 or .55, value=="None" and .7 or 1,.55)
        end
    end
    tooltip:AddLine("Left-click: Open settings", 1, 1, 1)
    tooltip:AddLine("Right-click: Print conjure status", 1, 1, 1)
    tooltip:AddLine("Shift-left-click: Unlock Dyre's addon frames", 1, 1, 1)
    tooltip:AddLine("Shift-right-click: Lock Dyre's addon frames", 1, 1, 1)
end

LDB:NewDataObject("Mage Tools Forever", {
    type = "launcher",
    label = "Mage Tools Forever",
    text = "Mage Tools",
    icon = "Interface\\Icons\\Spell_Holy_MagicalSentry",
    OnClick = OnClick,
    OnTooltipShow = OnTooltipShow,
})
