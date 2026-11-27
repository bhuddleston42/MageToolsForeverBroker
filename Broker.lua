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

local function OnTooltipShow(tooltip)
    tooltip:AddLine("Mage Tools Forever", 0.4, 0.8, 1)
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
