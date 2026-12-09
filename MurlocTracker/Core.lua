-- MurlocTracker: counts every murloc you (or your group, with your help) kill.

local ADDON = ...
local MT = {}
_G.MurlocTracker = MT

MT.VERSION = "0.1.7"

local ICON = "Interface\\Icons\\INV_Misc_Head_Murloc_01"
local MILESTONES_EVERY = 100

-- Name fragments that identify a murloc (lower case, plain substring match).
local BUILTIN_KEYWORDS = {
    "murloc", "mur'gul", "mrgl",
    "bluegill", "greymist", "mirefin", "torn fin",
}
-- Murlocs whose names contain none of the keywords above (lower case, exact match).
local BUILTIN_NAMES = {
    ["old murk-eye"] = true,
    ["murkdeep"] = true,
}

-- Said in chat on every kill. %s = the murloc's name, %d = your new total.
local SAYINGS = {
    "%s goes mrglgl-OUCH. Murloc #%d down!",
    "That's %d murlocs. Their fish-fry fund is running low.",
    "Mrrgllglgl! (Translation: %s regrets everything.) Total: %d",
    "Another one bites the dust... and the kelp. Murloc #%d.",
    "%s has been sent back to the sea in pieces. #%d",
    "Murloc #%d. The coastline is getting quieter.",
    "Somewhere a murloc mother is gurgling. That was #%d.",
    "%d murlocs and I still can't understand a word they say.",
    "Aaaaughibbrgubugbugrguburgle! ...is what %s said. #%d",
    "Murloc #%d slain. Fishmongers of Azeroth salute me.",
    "No more running into the water and pulling twelve friends, %s. (#%d)",
    "Tally: %d murlocs. Gills: 0.",
    "Murloc #%d tried to gurgle for help. Help did not come.",
    "%s will not be pulling twelve friends ever again. (#%d)",
    "That makes %d. I'm starting to smell like low tide.",
    "%s just found out what the respawn timer is for. #%d",
    "Murloc #%d down. Somewhere, a fishing pole weeps with joy.",
    "%d murlocs. My mailbox is full of angry gurgling letters.",
    "%s said mrgl? I said no. (#%d)",
    "Murloc count: %d. Fin count: considerable.",
    "Rest in kelp, %s. You were #%d.",
    "%d murlocs and I still don't know what they want with all those rocks.",
    "Another fishy fatality. Total: %d.",
    "%s ran into the water. It was not deep enough. #%d",
    "Murloc #%d. I'd say sorry, but I'm not.",
    "%d down. The tide is going out, and so are the murlocs.",
    "%s has been filleted. That's %d.",
    "Mrgl mrgl... gone. Murloc #%d.",
    "%s flopped for the last time. #%d",
    "%d murlocs, zero regrets, mild fish smell.",
    "Murloc #%d. My armor squeaks when I walk now.",
    "%s is sushi now. Murloc #%d.",
    "%d murlocs. The harbor master wants me on the payroll.",
    "Gurgle, gurgle, splat. Murloc #%d.",
    "%s should have stayed in the lake. #%d",
    "That's %d. The seagulls follow me everywhere now.",
    "Murloc #%d. I'm basically a fisherman with extra steps.",
    "%s has left the shoreline. Permanently. #%d",
    "%d murlocs! Somebody get me a towel.",
    "Murloc #%d. Its last words were mrrrrgl. Very moving.",
    "%s: 0. Me: %d.",
    "Murloc #%d slain. The ocean has been notified.",
    "Scales everywhere. That was #%d.",
    "%s won't be stealing any more crates from the dock. #%d",
    "%d murlocs. I should open a fish market.",
    "Murloc #%d. Splish, splash, smash.",
    "%s took a dive it won't come back from. #%d",
    "%d and counting. Their tribal elders are holding an emergency meeting.",
    "Murloc #%d. Fresh catch of the day!",
    "%s gurgled its last gurgle. #%d",
    "%d murlocs. My bags are full of gills.",
    "Murloc #%d. And I didn't even need a fishing license.",
    "%s, you will be remembered. Briefly. #%d",
    "That's %d murlocs. The crabs are relieved.",
    "Murloc #%d down. Bubble, bubble, toil and trouble.",
    "%s is off to the great tide pool in the sky. #%d",
    "%d murlocs. Even the sharks think I've gone too far.",
    "Murloc #%d. That one had a nice spear. Had.",
    "%s should have checked who was fishing today. #%d",
    "%d murlocs. I'm one fishing rod away from going pro.",
    "Murloc #%d, off to the big fish fry.",
    "%s made a splash. A final one. #%d",
}

-- Yelled when you click the counter (or type /murloc brag). %d = your total.
local BRAGS = {
    "BEHOLD! %d MURLOCS HAVE FALLEN BEFORE ME! THE SEA TREMBLES AT MY NAME!",
    "%d MURLOCS SLAIN! Bards will sing of me. Murlocs will gurgle of me. In fear.",
    "I have killed %d murlocs. How many have YOU killed? Exactly. Nobody cares.",
    "%d MURLOCS! I don't fear the pull of twelve. The pull of twelve fears ME.",
    "KNEEL, MORTALS! %d murlocs, and not one of them landed a hit worth mentioning!",
    "%d murlocs down. The coastline has filed a restraining order. Against ME!",
    "Murloc kings tell their tadpoles about me. %d of their kin, gone. LEGENDARY!",
    "%d MURLOCS! My trophy room smells terrible and I've never been prouder!",
    "They run into the water when they see me. Smart. %d of them didn't run fast enough!",
    "%d murlocs and counting! Fishermen weep with gratitude wherever I walk!",
    "Aaaaughibbrgubugbugrguburgle means \"please, not him\". I've heard it %d times!",
    "MRGLGLGL THIS! %d MURLOCS! UNDEFEATED! UNSTOPPABLE! SLIGHTLY DAMP!",
    "I HAVE SLAIN %d MURLOCS! THE OCEAN SENDS ITS APOLOGIES!",
    "%d MURLOCS! Tell your friends. Tell their friends. Tell the murlocs, if any are left!",
    "Fear me, fish-folk! %d of your kind have met my blade!",
    "%d MURLOCS! I don't fish. I CONQUER!",
    "Every lake in Azeroth knows my name. %d murlocs made sure of it!",
    "Bow before the Murloc Slayer! %d and counting!",
    "%d murlocs! The tide doesn't come in anymore. It's too scared!",
    "I have defeated %d murlocs. Yes, I'm available for autographs.",
    "%d MURLOCS DOWN! Somebody build me a statue. Near water, for irony!",
    "They gurgle in terror! %d murlocs have fallen to my might!",
    "%d murlocs! I am the reason they invented the word MRGL!",
    "HEAR ME, AZEROTH! %d MURLOCS! NO FIN SHALL ESCAPE!",
    "%d murlocs slain! My legend grows with every gill!",
    "I've killed %d murlocs. The fishing trainer asked ME for lessons!",
    "%d MURLOCS! I eat aggro for breakfast!",
    "Kneel, peasants! The Scourge of the Shore has %d murloc kills!",
    "%d murlocs! Their oracles foresaw my coming. It did not help!",
    "%d MURLOCS! I don't walk around lakes. The lakes walk around ME!",
    "Legends say I once killed %d murlocs. The legends are CORRECT!",
    "%d murlocs! Their kings send me fruit baskets, begging for peace!",
    "THE COUNT STANDS AT %d MURLOCS! WHO DARES CHALLENGE ME?",
    "%d murlocs, and my boots aren't even wet!",
    "%d MURLOCS! My weapon smells of fish forever, and I'm PROUD of it!",
    "I am the storm on the shore! %d murlocs have felt my wrath!",
    "%d murlocs! Mothers tell tadpoles to eat their kelp or I'll come for them!",
    "%d MURLOCS! The sea is my hunting ground and I am its apex predator!",
    "Behold the champion of the coast! %d murloc kills!",
    "%d murlocs! At this point the beaches should be named after me!",
    "I've slain %d murlocs and never once ran screaming to a guard. Okay, maybe once!",
    "%d MURLOCS! UNSTOPPABLE, UNBEATABLE, AND A LITTLE BIT SALTY!",
    "Bards, take note! %d murlocs! Nothing rhymes with it, so sing it anyway!",
    "%d murlocs! Fish swim away when I walk by, just in case!",
    "SALUTE ME! %d MURLOCS AND NOT ONE CORPSE RUN!",
    "%d murlocs! I put the SLAY in sea slayer. Wait. I'll work on it!",
    "Who is the greatest murloc hunter alive? Me. %d kills. Next question!",
    "%d MURLOCS! The water parts before me like a frightened crowd!",
    "%d murlocs slain! Their warriors flee and their oracles weep!",
    "%d murlocs! I need a bigger trophy room and a stronger air freshener!",
    "THE SHORE IS MINE! %d MURLOCS PAID THE PRICE!",
    "%d murlocs! If gurgles were gold, I'd be the richest hero alive!",
    "%d murlocs and not a scratch! Fine, several scratches. Heroic ones!",
    "Tremble, coastal villages! %d murlocs down! Not you, though. Unless you're murlocs!",
    "%d MURLOCS! They call me the Tidebreaker! Well, I call me the Tidebreaker!",
    "%d murlocs! Mrgl used to mean hello. I made it mean goodbye!",
    "%d murlocs! Every puddle in this land holds very still when I walk past!",
    "I've cleansed %d murlocs from these shores! You're welcome, fishermen!",
    "%d MURLOCS! COUNT THEM! ACTUALLY DON'T, IT TOOK ME FOREVER!",
    "%d murlocs! The murloc high council has declared me a natural disaster!",
    "Look upon my tally, ye mighty, and despair! %d murlocs!",
    "%d MURLOCS! I AM WHY THE SEA IS SALTY! THOSE ARE MURLOC TEARS!",
}
local BRAG_COOLDOWN = 10

-- Chat channel for the saying. SAY/YELL are blocked for addons outside instances,
-- so "say" falls back to an emote out in the world.
local CHAT_MODES = { emote = "EMOTE", say = "SAY", party = "PARTY", guild = "GUILD", self = true, off = false }

local db, char
local engaged = {}  -- [guid] = time our group last hit it
local counted = {}  -- [guid] = true once a death has been recorded
local sessionKills = 0

local function Print(msg)
    DEFAULT_CHAT_FRAME:AddMessage("|cff33ccffMurlocTracker|r: " .. msg)
end

-- Sends a chat message and remembers what sent it, so that if the game blocks the call
-- (ADDON_ACTION_FORBIDDEN fires during it) we can say which feature it was and react.
local sending
function MT.SendChat(msg, channel, source, plain)
    sending = { channel = channel, source = source, text = plain or msg }
    SendChatMessage(msg, channel)
    sending = nil
end

local function OnBlocked(fn)
    local s = sending
    db.blocked = { fn = tostring(fn), source = s and s.source, channel = s and s.channel, at = time() }
    if s and s.source == "kill" then
        -- Automatic kill sayings can't use this channel here: send them to our own window from now on.
        db.blockedChannels[s.channel] = true
        Print(("The game doesn't let addons send automatic messages to %s, so kill sayings will"
            .. " show here instead. You can pick Party or Guild chat in the options (/murloc)."):format(s.channel:lower()))
        Print(s.text)
    elseif s and s.source == "brag" then
        Print("The game blocked the yell. Try again out of combat.")
    else
        Print(("The game blocked a call to |cffffd200%s|r. Please report this."):format(tostring(fn)))
    end
end

local function CharKey()
    return (UnitName("player") or "?") .. "-" .. (GetRealmName() or "?")
end

local function InitDB()
    MurlocTrackerDB = MurlocTrackerDB or {}
    db = MurlocTrackerDB
    db.chars = db.chars or {}
    db.custom = db.custom or {}
    db.ui = db.ui or { shown = true, locked = false }
    if db.announce == nil then db.announce = true end
    if CHAT_MODES[db.chat] == nil then db.chat = "emote" end
    if db.sayEvery ~= 1 and db.sayEvery ~= 10 and db.sayEvery ~= 100 then db.sayEvery = 1 end
    db.blockedChannels = db.blockedChannels or {}
    local key = CharKey()
    db.chars[key] = db.chars[key] or { total = 0, byName = {}, byZone = {} }
    char = db.chars[key]
end

function MT.IsMurloc(name)
    if not name then return false end
    local n = name:lower()
    if BUILTIN_NAMES[n] or db.custom[n] then return true end
    for _, kw in ipairs(BUILTIN_KEYWORDS) do
        if n:find(kw, 1, true) then return true end
    end
    return false
end

local function AccountTotal()
    local sum = 0
    for _, c in pairs(db.chars) do sum = sum + (c.total or 0) end
    return sum
end

---------------------------------------------------------------------------
-- Counter frame
---------------------------------------------------------------------------
local frame = CreateFrame("Button", "MurlocTrackerFrame", UIParent,
    BackdropTemplateMixin and "BackdropTemplate" or nil)
frame:SetSize(130, 30)
frame:SetClampedToScreen(true)
frame:SetMovable(true)
frame:EnableMouse(true)
frame:RegisterForDrag("LeftButton")
frame:RegisterForClicks("LeftButtonUp", "RightButtonUp")
if frame.SetBackdrop then
    frame:SetBackdrop({
        bgFile = "Interface\\Tooltips\\UI-Tooltip-Background",
        edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border",
        tile = true, tileSize = 16, edgeSize = 12,
        insets = { left = 3, right = 3, top = 3, bottom = 3 },
    })
    frame:SetBackdropColor(0, 0.1, 0.15, 0.85)
    frame:SetBackdropBorderColor(0.2, 0.7, 0.8, 1)
end

local icon = frame:CreateTexture(nil, "ARTWORK")
icon:SetSize(22, 22)
icon:SetPoint("LEFT", 5, 0)
icon:SetTexture(ICON)
icon:SetTexCoord(0.07, 0.93, 0.07, 0.93)

local label = frame:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
label:SetPoint("LEFT", icon, "RIGHT", 6, 0)
label:SetPoint("RIGHT", -6, 0)
label:SetJustifyH("LEFT")

local function UpdateLabel()
    if not char then return end
    label:SetText(char.total)
    frame:SetWidth(math.max(80, label:GetStringWidth() + 45))
end

local function SavePosition()
    local point, _, relPoint, x, y = frame:GetPoint()
    db.ui.point, db.ui.relPoint, db.ui.x, db.ui.y = point, relPoint, x, y
end

local function ApplyUI()
    frame:ClearAllPoints()
    if db.ui.point then
        frame:SetPoint(db.ui.point, UIParent, db.ui.relPoint, db.ui.x, db.ui.y)
    else
        frame:SetPoint("TOP", UIParent, "TOP", 0, -120)
    end
    frame:SetShown(db.ui.shown)
    UpdateLabel()
end

-- Yell the count. Must run from a click or typed command: WoW only lets addons
-- yell outside instances in response to a key press or mouse click.
local lastBrag, lastBragTime = nil, 0
function MT.Brag()
    local now = GetTime()
    if now - lastBragTime < BRAG_COOLDOWN then
        Print(("Catch your breath! You can brag again in %d seconds.")
            :format(math.ceil(BRAG_COOLDOWN - (now - lastBragTime))))
        return
    end
    lastBragTime = now
    local i
    repeat i = math.random(#BRAGS) until i ~= lastBrag or #BRAGS == 1
    lastBrag = i
    MT.SendChat(BRAGS[i]:format(char.total), "YELL", "brag")
end

local dragged = false
frame:SetScript("OnMouseDown", function() dragged = false end)
frame:SetScript("OnDragStart", function(self)
    if not db.ui.locked then
        dragged = true
        self:StartMoving()
    end
end)
frame:SetScript("OnDragStop", function(self)
    self:StopMovingOrSizing()
    SavePosition()
end)
frame:SetScript("OnClick", function(_, button)
    if button == "RightButton" then
        MT.OpenOptions()
    elseif dragged then
        dragged = false  -- releasing a drag isn't a brag
    else
        MT.Brag()
    end
end)

local function SortedTop(map, n)
    local list = {}
    for k, v in pairs(map) do list[#list + 1] = { k, v } end
    table.sort(list, function(a, b) return a[2] > b[2] end)
    for i = n + 1, #list do list[i] = nil end
    return list
end

local function AddStatsToTooltip()
    GameTooltip:AddLine("MurlocTracker")
    GameTooltip:AddDoubleLine("This character", char.total, 1, 1, 1, 1, 1, 1)
    GameTooltip:AddDoubleLine("This session", sessionKills, 1, 1, 1, 1, 1, 1)
    GameTooltip:AddDoubleLine("All characters", AccountTotal(), 1, 1, 1, 1, 1, 1)
    local top = SortedTop(char.byName, 5)
    if #top > 0 then
        GameTooltip:AddLine(" ")
        GameTooltip:AddLine("Most killed")
        for _, e in ipairs(top) do GameTooltip:AddDoubleLine(e[1], e[2], 0.8, 0.8, 0.8, 1, 1, 1) end
    end
    local zones = SortedTop(char.byZone, 3)
    if #zones > 0 then
        GameTooltip:AddLine(" ")
        GameTooltip:AddLine("Top zones")
        for _, e in ipairs(zones) do GameTooltip:AddDoubleLine(e[1], e[2], 0.8, 0.8, 0.8, 1, 1, 1) end
    end
    GameTooltip:AddLine(" ")
end

frame:SetScript("OnEnter", function(self)
    GameTooltip:SetOwner(self, "ANCHOR_BOTTOM")
    AddStatsToTooltip()
    GameTooltip:AddLine("Click to yell your count!", 0.2, 1, 0.2)
    if not db.ui.locked then GameTooltip:AddLine("Drag to move", 0.5, 0.5, 0.5) end
    GameTooltip:AddLine("Right-click for options", 0.5, 0.5, 0.5)
    GameTooltip:Show()
end)
frame:SetScript("OnLeave", function() GameTooltip:Hide() end)

---------------------------------------------------------------------------
-- Minimap button
---------------------------------------------------------------------------
local mini = CreateFrame("Button", "MurlocTrackerMinimapButton", Minimap)
mini:SetSize(31, 31)
mini:SetFrameStrata("MEDIUM")
mini:SetFrameLevel(8)
mini:RegisterForClicks("LeftButtonUp", "RightButtonUp")
mini:RegisterForDrag("LeftButton")
mini:SetHighlightTexture("Interface\\Minimap\\UI-Minimap-ZoomButton-Highlight")

local miniBg = mini:CreateTexture(nil, "BACKGROUND")
miniBg:SetSize(20, 20)
miniBg:SetPoint("TOPLEFT", 7, -5)
miniBg:SetTexture("Interface\\Minimap\\UI-Minimap-Background")

local miniIcon = mini:CreateTexture(nil, "ARTWORK")
miniIcon:SetSize(18, 18)
miniIcon:SetPoint("TOPLEFT", 7, -6)
miniIcon:SetTexture(ICON)
miniIcon:SetTexCoord(0.07, 0.93, 0.07, 0.93)

local miniBorder = mini:CreateTexture(nil, "OVERLAY")
miniBorder:SetSize(53, 53)
miniBorder:SetPoint("TOPLEFT")
miniBorder:SetTexture("Interface\\Minimap\\MiniMap-TrackingBorder")

local function PlaceMinimapButton()
    local angle = math.rad(db.ui.minimapAngle or 225)
    local r = (Minimap:GetWidth() / 2) + 10
    mini:ClearAllPoints()
    mini:SetPoint("CENTER", Minimap, "CENTER", math.cos(angle) * r, math.sin(angle) * r)
end

local function ApplyMinimap()
    PlaceMinimapButton()
    mini:SetShown(not db.ui.minimapHidden)
end

local function FollowCursor()
    local mx, my = Minimap:GetCenter()
    local px, py = GetCursorPosition()
    local scale = Minimap:GetEffectiveScale()
    db.ui.minimapAngle = math.deg(math.atan2(py / scale - my, px / scale - mx)) % 360
    PlaceMinimapButton()
end

local miniDragged = false
mini:SetScript("OnMouseDown", function() miniDragged = false end)
mini:SetScript("OnDragStart", function(self)
    miniDragged = true
    GameTooltip:Hide()
    self:SetScript("OnUpdate", FollowCursor)
end)
mini:SetScript("OnDragStop", function(self)
    self:SetScript("OnUpdate", nil)
end)
mini:SetScript("OnClick", function(_, button)
    if miniDragged then
        miniDragged = false
    elseif button == "RightButton" then
        MT.OpenOptions()
    else
        MT.Brag()
    end
end)
mini:SetScript("OnEnter", function(self)
    GameTooltip:SetOwner(self, "ANCHOR_LEFT")
    AddStatsToTooltip()
    GameTooltip:AddLine("Click to yell your count!", 0.2, 1, 0.2)
    GameTooltip:AddLine("Right-click for options", 0.5, 0.5, 0.5)
    GameTooltip:AddLine("Drag to move this button", 0.5, 0.5, 0.5)
    GameTooltip:Show()
end)
mini:SetScript("OnLeave", function() GameTooltip:Hide() end)

---------------------------------------------------------------------------
-- Kill tracking
---------------------------------------------------------------------------
local lastSaying
local function SayKill(name, total)
    local mode = db.chat
    if mode == "off" then return end
    if total % (db.sayEvery or 1) ~= 0 then return end

    local i
    repeat i = math.random(#SAYINGS) until i ~= lastSaying or #SAYINGS == 1
    lastSaying = i
    local fmt = SAYINGS[i]
    local text
    if fmt:find("%%s") then
        -- Keep the argument order matching the placeholders' order.
        if fmt:find("%%d") < fmt:find("%%s") then
            text = fmt:gsub("%%s", name, 1):format(total)
        else
            text = fmt:format(name, total)
        end
    else
        text = fmt:format(total)
    end

    local channel = CHAT_MODES[mode]
    if channel == "SAY" and not IsInInstance() then channel = "EMOTE" end
    if channel == "PARTY" and not IsInGroup() then channel = true end
    if channel == "GUILD" and not IsInGuild() then channel = true end

    -- A channel the game blocked for automatic messages before goes to our own window.
    if channel ~= true and db.blockedChannels[channel] then channel = true end

    if channel == true then
        Print(text)
    else
        MT.SendChat(channel == "EMOTE" and (": " .. text) or text, channel, "kill", text)
    end
end

local function RecordKill(guid, name)
    if counted[guid] then return end
    counted[guid] = true
    engaged[guid] = nil

    char.total = char.total + 1
    sessionKills = sessionKills + 1
    char.byName[name] = (char.byName[name] or 0) + 1
    local zone = GetRealZoneText() or "Unknown"
    if zone == "" then zone = "Unknown" end
    char.byZone[zone] = (char.byZone[zone] or 0) + 1
    local now = time()
    char.firstKill = char.firstKill or now
    char.lastKill = now
    UpdateLabel()
    SayKill(name, char.total)

    if char.total == 1 then
        Print("Your first murloc! Mrglglglgl!")
    elseif db.announce and char.total % MILESTONES_EVERY == 0 then
        Print(("|cffffd100%d murlocs slain!|r Mrrrggglll!"):format(char.total))
    end
end

local function IsNPC(guid)
    return guid and (guid:find("^Creature") or guid:find("^Vehicle")) ~= nil
end

-- This client doesn't let addons read the combat log (registering for it is forbidden),
-- so we watch the murlocs we can see as units: nameplates, target, focus and mouseover.
-- A murloc counts when it dies after we saw it in combat with tap rights for you or your
-- group (its name isn't grey).
local function CheckUnit(unit)
    if not UnitExists(unit) or UnitIsPlayer(unit) then return end
    local guid = UnitGUID(unit)
    if not IsNPC(guid) or counted[guid] then return end
    local name = UnitName(unit)
    if not MT.IsMurloc(name) then return end

    if UnitIsDead(unit) then
        if engaged[guid] and not UnitIsTapDenied(unit) then RecordKill(guid, name) end
    elseif UnitAffectingCombat(unit) and UnitCanAttack("player", unit) and not UnitIsTapDenied(unit) then
        engaged[guid] = GetTime()
    end
end

local function SafeCheck(unit)
    -- Some unit info can be hidden from addons in some places; never let that spam errors.
    pcall(CheckUnit, unit)
end

local WATCHED = { target = true, focus = true, mouseover = true, softenemy = true }
local function IsWatchedUnit(unit)
    return unit and (WATCHED[unit] or unit:find("^nameplate%d") ~= nil)
end

local function CheckAll()
    for unit in pairs(WATCHED) do SafeCheck(unit) end
    for i = 1, 40 do
        local unit = "nameplate" .. i
        if UnitExists(unit) then SafeCheck(unit) end
    end
end

-- Forget murlocs we saw fighting but never saw die (evaded, killed out of sight...).
local function Prune()
    local cutoff = GetTime() - 600
    for guid, t in pairs(engaged) do
        if t < cutoff then engaged[guid] = nil end
    end
end

---------------------------------------------------------------------------
-- Events
---------------------------------------------------------------------------
local events = CreateFrame("Frame")
local function TryRegister(event)
    -- An event this client doesn't have raises an error; skip it instead.
    pcall(events.RegisterEvent, events, event)
end
TryRegister("ADDON_LOADED")
TryRegister("PLAYER_LOGIN")
TryRegister("ADDON_ACTION_FORBIDDEN")
TryRegister("ADDON_ACTION_BLOCKED")

local UNIT_EVENTS = {
    UNIT_HEALTH = true, UNIT_FLAGS = true, UNIT_THREAT_LIST_UPDATE = true,
    NAME_PLATE_UNIT_ADDED = true, NAME_PLATE_UNIT_REMOVED = true,
}

events:SetScript("OnEvent", function(self, event, arg1, arg2)
    if UNIT_EVENTS[event] then
        if IsWatchedUnit(arg1) then SafeCheck(arg1) end
    elseif event == "PLAYER_TARGET_CHANGED" then
        SafeCheck("target")
    elseif event == "UPDATE_MOUSEOVER_UNIT" then
        SafeCheck("mouseover")
    elseif event == "PLAYER_REGEN_DISABLED" then
        CheckAll()
    elseif event == "PLAYER_REGEN_ENABLED" then
        CheckAll()
        Prune()
    elseif event == "ADDON_ACTION_FORBIDDEN" or event == "ADDON_ACTION_BLOCKED" then
        if arg1 == ADDON and db then OnBlocked(arg2) end
    elseif event == "ADDON_LOADED" and arg1 == ADDON then
        InitDB()
        self:UnregisterEvent("ADDON_LOADED")
    elseif event == "PLAYER_LOGIN" then
        ApplyUI()
        ApplyMinimap()
        for e in pairs(UNIT_EVENTS) do TryRegister(e) end
        TryRegister("PLAYER_TARGET_CHANGED")
        TryRegister("UPDATE_MOUSEOVER_UNIT")
        TryRegister("PLAYER_REGEN_DISABLED")
        TryRegister("PLAYER_REGEN_ENABLED")
    end
end)

---------------------------------------------------------------------------
-- Settings API (used by the options window in Options.lua)
---------------------------------------------------------------------------
MT.Print = Print
MT.CHAT_ORDER = {
    { key = "emote", label = "Emote (players near you)" },
    { key = "say", label = "Say (emote outside dungeons and raids)" },
    { key = "party", label = "Party chat" },
    { key = "guild", label = "Guild chat" },
    { key = "self", label = "Only my chat window" },
    { key = "off", label = "Off" },
}
MT.MILESTONES_EVERY = MILESTONES_EVERY

function MT.GetDB() return db end

function MT.SetCounterShown(shown)
    db.ui.shown = shown and true or false
    frame:SetShown(db.ui.shown)
end

function MT.SetLocked(locked)
    db.ui.locked = locked and true or false
end

function MT.SetMinimapShown(shown)
    db.ui.minimapHidden = not shown
    mini:SetShown(shown and true or false)
end

function MT.SetChatMode(mode)
    if CHAT_MODES[mode] == nil then return end
    db.chat = mode
    db.blockedChannels = {}  -- picking a channel again retries it
end

MT.SAY_EVERY = {
    { value = 1, label = "Every kill" },
    { value = 10, label = "Every 10" },
    { value = 100, label = "Every 100" },
}

function MT.SetSayEvery(n)
    if n == 1 or n == 10 or n == 100 then db.sayEvery = n end
end

function MT.SetAnnounce(on)
    db.announce = on and true or false
end

function MT.AddCustom(name)
    name = name and name:gsub("^%s+", ""):gsub("%s+$", "")
    if not name or name == "" then return false end
    db.custom[name:lower()] = true
    return true, name
end

function MT.RemoveCustom(name)
    db.custom[name] = nil
end

function MT.CustomNames()
    local names = {}
    for n in pairs(db.custom) do names[#names + 1] = n end
    table.sort(names)
    return names
end

function MT.ResetCharacter()
    db.chars[CharKey()] = { total = 0, byName = {}, byZone = {} }
    char = db.chars[CharKey()]
    sessionKills = 0
    UpdateLabel()
    Print("Count reset.")
end

function MT.Stats()
    return char.total, sessionKills, AccountTotal()
end

---------------------------------------------------------------------------
-- Slash commands: /murloc opens the options window.
---------------------------------------------------------------------------
SLASH_MURLOCTRACKER1 = "/murloc"
SLASH_MURLOCTRACKER2 = "/mt"
SlashCmdList.MURLOCTRACKER = function(msg)
    local cmd = ((msg or ""):match("^%s*(%S*)") or ""):lower()
    if cmd == "brag" then
        MT.Brag()
    else
        MT.OpenOptions()
    end
end
