-- MurlocTracker options window. Opened with /murloc, by right-clicking the counter or the
-- minimap button, or from the game's Options > AddOns list.

local ADDON = ...
local MT = MurlocTracker

local WIDTH, HEIGHT = 640, 444
local COL2 = 330  -- x of the right column

local win = CreateFrame("Frame", "MurlocTrackerOptions", UIParent, "BasicFrameTemplateWithInset")
win:SetSize(WIDTH, HEIGHT)
win:SetPoint("CENTER")
win:SetFrameStrata("DIALOG")
win:SetClampedToScreen(true)
win:SetMovable(true)
win:EnableMouse(true)
win:RegisterForDrag("LeftButton")
win:SetScript("OnDragStart", win.StartMoving)
win:SetScript("OnDragStop", win.StopMovingOrSizing)
win:Hide()
tinsert(UISpecialFrames, win:GetName())  -- Escape closes it

local title = win.TitleText or win.title
if not title then
    title = win:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
    title:SetPoint("TOP", 0, -5)
end
title:SetText("MurlocTracker " .. (MT.VERSION or ""))

local refreshers = {}
local function RefreshAll()
    for _, fn in ipairs(refreshers) do fn() end
end

---------------------------------------------------------------------------
-- Widget helpers
---------------------------------------------------------------------------
local function Heading(text, x, y)
    local fs = win:CreateFontString(nil, "ARTWORK", "GameFontNormalLarge")
    fs:SetPoint("TOPLEFT", x, y)
    fs:SetText(text)
    return fs
end

local function Note(text, x, y, width)
    local fs = win:CreateFontString(nil, "ARTWORK", "GameFontHighlightSmall")
    fs:SetPoint("TOPLEFT", x, y)
    fs:SetWidth(width or 280)
    fs:SetJustifyH("LEFT")
    fs:SetText(text)
    return fs
end

local function Label(button, text)
    local fs = button.text or button.Text
    if not fs then
        fs = button:CreateFontString(nil, "ARTWORK", "GameFontHighlight")
        fs:SetPoint("LEFT", button, "RIGHT", 2, 1)
    end
    fs:SetText(text)
    return fs
end

local function Check(text, x, y, get, set)
    local cb = CreateFrame("CheckButton", nil, win, "UICheckButtonTemplate")
    cb:SetSize(26, 26)
    cb:SetPoint("TOPLEFT", x, y)
    Label(cb, text)
    cb:SetScript("OnClick", function(self)
        set(self:GetChecked() and true or false)
        RefreshAll()
    end)
    refreshers[#refreshers + 1] = function() cb:SetChecked(get() and true or false) end
    return cb
end

local function Button(text, width, anchorFn, onClick)
    local b = CreateFrame("Button", nil, win, "UIPanelButtonTemplate")
    b:SetSize(width, 24)
    anchorFn(b)
    b:SetText(text)
    b:SetScript("OnClick", onClick)
    return b
end

---------------------------------------------------------------------------
-- Stats line
---------------------------------------------------------------------------
local stats = win:CreateFontString(nil, "ARTWORK", "GameFontHighlight")
stats:SetPoint("TOPLEFT", 18, -34)
stats:SetPoint("TOPRIGHT", -18, -34)
stats:SetJustifyH("LEFT")
refreshers[#refreshers + 1] = function()
    local mine, session, all = MT.Stats()
    stats:SetText(("|cff33ccff%d|r murlocs on this character   |cff33ccff%d|r this session   "
        .. "|cff33ccff%d|r on all characters"):format(mine, session, all))
end

---------------------------------------------------------------------------
-- Left column: display and kill sayings
---------------------------------------------------------------------------
Heading("Display", 18, -62)
Check("Show the kill counter", 16, -84,
    function() return MT.GetDB().ui.shown end, MT.SetCounterShown)
Check("Lock the counter in place", 16, -110,
    function() return MT.GetDB().ui.locked end, MT.SetLocked)
Check("Show the minimap button", 16, -136,
    function() return not MT.GetDB().ui.minimapHidden end, MT.SetMinimapShown)

Heading("Kill sayings", 18, -174)
Note("A funny line with your new total, shown only to you. Click the counter to yell your count to everyone.", 18, -196)

local radios = {}
for i, mode in ipairs(MT.SHOW_ORDER) do
    local r = CreateFrame("CheckButton", nil, win, "UIRadioButtonTemplate")
    r:SetSize(18, 18)
    r:SetPoint("TOPLEFT", 22, -226 - (i - 1) * 22)
    Label(r, mode.label)
    r:SetScript("OnClick", function()
        MT.SetSayShow(mode.key)
        RefreshAll()
    end)
    radios[mode.key] = r
end
refreshers[#refreshers + 1] = function()
    local current = MT.GetDB().sayShow
    for key, r in pairs(radios) do r:SetChecked(key == current) end
end

Note("How often:", 18, -318)
local everyRadios = {}
for i, opt in ipairs(MT.SAY_EVERY) do
    local r = CreateFrame("CheckButton", nil, win, "UIRadioButtonTemplate")
    r:SetSize(18, 18)
    r:SetPoint("TOPLEFT", 22 + (i - 1) * 100, -336)
    Label(r, opt.label)
    r:SetScript("OnClick", function()
        MT.SetSayEvery(opt.value)
        RefreshAll()
    end)
    everyRadios[opt.value] = r
end
refreshers[#refreshers + 1] = function()
    local db = MT.GetDB()
    for value, r in pairs(everyRadios) do
        r:SetChecked(value == db.sayEvery)
        if db.sayShow == "off" then r:Disable() else r:Enable() end
    end
end

Check(("Announce every %d kills"):format(MT.MILESTONES_EVERY), 16, -364,
    function() return MT.GetDB().announce end, MT.SetAnnounce)

---------------------------------------------------------------------------
-- Right column: custom murloc names
---------------------------------------------------------------------------
Heading("Extra murlocs", COL2, -62)
Note("MurlocTracker knows most murlocs by name. If one isn't counted, add its name here.",
    COL2, -84, 290)

local input = CreateFrame("EditBox", nil, win, "InputBoxTemplate")
input:SetSize(170, 22)
input:SetPoint("TOPLEFT", COL2 + 6, -116)
input:SetAutoFocus(false)
input:SetMaxLetters(60)

local function AddName(name)
    local ok, added = MT.AddCustom(name)
    if ok then
        MT.Print('"' .. added .. '" now counts as a murloc.')
        input:SetText("")
        input:ClearFocus()
        RefreshAll()
    end
    return ok
end

input:SetScript("OnEnterPressed", function(self) AddName(self:GetText()) end)
input:SetScript("OnEscapePressed", function(self) self:ClearFocus() end)

Button("Add", 70, function(b) b:SetPoint("LEFT", input, "RIGHT", 6, 0) end,
    function() AddName(input:GetText()) end)

local addTarget = Button("Add my target", 140, function(b) b:SetPoint("TOPLEFT", COL2, -144) end,
    function()
        if not AddName(UnitName("target")) then MT.Print("Target the mob first.") end
    end)
refreshers[#refreshers + 1] = function()
    if UnitExists("target") and not UnitIsPlayer("target") then addTarget:Enable() else addTarget:Disable() end
end

-- The list of added names, in a scrolling box.
local listBg = CreateFrame("Frame", nil, win, BackdropTemplateMixin and "BackdropTemplate" or nil)
listBg:SetPoint("TOPLEFT", COL2, -176)
listBg:SetSize(290, 180)
if listBg.SetBackdrop then
    listBg:SetBackdrop({
        bgFile = "Interface\\Tooltips\\UI-Tooltip-Background",
        edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border",
        tile = true, tileSize = 16, edgeSize = 12,
        insets = { left = 3, right = 3, top = 3, bottom = 3 },
    })
    listBg:SetBackdropColor(0, 0, 0, 0.5)
end

local scroll = CreateFrame("ScrollFrame", nil, listBg, "UIPanelScrollFrameTemplate")
scroll:SetPoint("TOPLEFT", 6, -6)
scroll:SetPoint("BOTTOMRIGHT", -28, 6)
local content = CreateFrame("Frame", nil, scroll)
content:SetSize(250, 1)
scroll:SetScrollChild(content)

local empty = listBg:CreateFontString(nil, "ARTWORK", "GameFontDisableSmall")
empty:SetPoint("CENTER")
empty:SetText("No extra murlocs yet.")

local ROW_H = 22
local rows = {}
local function GetRow(i)
    local row = rows[i]
    if row then return row end
    row = CreateFrame("Frame", nil, content)
    row:SetSize(250, ROW_H)
    row:SetPoint("TOPLEFT", 0, -(i - 1) * ROW_H)
    row.name = row:CreateFontString(nil, "ARTWORK", "GameFontHighlight")
    row.name:SetPoint("LEFT", 4, 0)
    row.name:SetPoint("RIGHT", -74, 0)
    row.name:SetJustifyH("LEFT")
    row.remove = CreateFrame("Button", nil, row, "UIPanelButtonTemplate")
    row.remove:SetSize(70, 20)
    row.remove:SetPoint("RIGHT")
    row.remove:SetText("Remove")
    row.remove:SetScript("OnClick", function()
        MT.RemoveCustom(row.key)
        RefreshAll()
    end)
    rows[i] = row
    return row
end

refreshers[#refreshers + 1] = function()
    local names = MT.CustomNames()
    for i, key in ipairs(names) do
        local row = GetRow(i)
        row.key = key
        -- Stored lower case; show it with each word capitalised.
        row.name:SetText((key:gsub("(%a)([%w']*)", function(a, b) return a:upper() .. b end)))
        row:Show()
    end
    for i = #names + 1, #rows do rows[i]:Hide() end
    content:SetHeight(math.max(1, #names * ROW_H))
    empty:SetShown(#names == 0)
end

---------------------------------------------------------------------------
-- Bottom buttons
---------------------------------------------------------------------------
StaticPopupDialogs.MURLOCTRACKER_RESET = {
    text = "Reset this character's murloc count to 0?\nThis can't be undone.",
    button1 = YES or "Yes",
    button2 = NO or "No",
    OnAccept = function()
        MT.ResetCharacter()
        RefreshAll()
    end,
    timeout = 0,
    whileDead = true,
    hideOnEscape = true,
    preferredIndex = 3,
}

Button("Yell my count!", 150, function(b) b:SetPoint("BOTTOMLEFT", 16, 14) end,
    function() MT.Brag() end)
Button("Reset this character's count", 210, function(b) b:SetPoint("BOTTOMRIGHT", -16, 14) end,
    function() StaticPopup_Show("MURLOCTRACKER_RESET") end)

win:SetScript("OnShow", RefreshAll)
win:SetScript("OnEvent", function() if win:IsShown() then RefreshAll() end end)
win:RegisterEvent("PLAYER_TARGET_CHANGED")

---------------------------------------------------------------------------
-- Opening
---------------------------------------------------------------------------
function MT.OpenOptions()
    if win:IsShown() then
        RefreshAll()
    else
        win:Show()
    end
end

function MT.ToggleOptions()
    win:SetShown(not win:IsShown())
end

-- An entry in the game's Options > AddOns list that opens this window.
local stub = CreateFrame("Frame")
stub:Hide()
local stubTitle = stub:CreateFontString(nil, "ARTWORK", "GameFontNormalLarge")
stubTitle:SetPoint("TOPLEFT", 16, -16)
stubTitle:SetText("MurlocTracker")
local stubButton = CreateFrame("Button", nil, stub, "UIPanelButtonTemplate")
stubButton:SetSize(200, 26)
stubButton:SetPoint("TOPLEFT", stubTitle, "BOTTOMLEFT", 0, -12)
stubButton:SetText("Open MurlocTracker options")
stubButton:SetScript("OnClick", function()
    if SettingsPanel and SettingsPanel:IsShown() then pcall(HideUIPanel, SettingsPanel) end
    if InterfaceOptionsFrame and InterfaceOptionsFrame:IsShown() then pcall(HideUIPanel, InterfaceOptionsFrame) end
    MT.OpenOptions()
end)

if Settings and Settings.RegisterCanvasLayoutCategory and Settings.RegisterAddOnCategory then
    local category = Settings.RegisterCanvasLayoutCategory(stub, "MurlocTracker")
    Settings.RegisterAddOnCategory(category)
elseif InterfaceOptions_AddCategory then
    stub.name = "MurlocTracker"
    InterfaceOptions_AddCategory(stub)
end
