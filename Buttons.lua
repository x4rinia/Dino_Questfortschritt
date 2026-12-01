-- Dino_Questfortschritt · Minimap-Button (Türkis-Dino), Questlog-Button & Slash-Befehle
local _, ns = ...

local miniBtn, questLogBtn

local function minimapShape()
    if GetMinimapShape then
        local ok, s = pcall(GetMinimapShape)
        if ok and s then return s end
    end
    return "ROUND"
end

local function placeMinimapButton()
    if not miniBtn or not Minimap then return end
    local deg = (DinoQuestfortschrittDB and DinoQuestfortschrittDB.minimap and DinoQuestfortschrittDB.minimap.angle) or 222
    local angle = math.rad(deg)
    local x, y = math.cos(angle), math.sin(angle)
    local w = (Minimap:GetWidth() or 140) / 2 + 8
    local h = (Minimap:GetHeight() or 140) / 2 + 8
    if minimapShape() == "SQUARE" then
        local m = math.max(math.abs(x), math.abs(y))
        x, y = (x / m) * (w - 2), (y / m) * (h - 2)
    else
        x, y = x * w, y * h
    end
    miniBtn:ClearAllPoints()
    miniBtn:SetPoint("CENTER", Minimap, "CENTER", x, y)
end

local function showMinimapTooltip(owner)
    GameTooltip:SetOwner(owner, "ANCHOR_LEFT")
    GameTooltip:SetText("Dino's Questfortschritt", 0, 0.85, 1)
    GameTooltip:AddLine("WoW Forever · by X4rinia und Dino", 1, 0.82, 0)

    if not ns.scannerReady then
        GameTooltip:AddLine(string.format("Questie-Datenbank lädt (%d/%d)...", ns.scanProgress or 0, ns.scanTotal or 0), 0.8, 0.8, 0.8)
    else
        local vf = ns.GetViewFaction()
        local isH = (vf == "Horde")
        local s = ns.GetFactionSummary(vf)
        GameTooltip:AddLine(" ")
        GameTooltip:AddDoubleLine(
            (isH and (ns.ICON_HORDE .. " " .. ns.HORDE_HEX .. "Horde:|r") or (ns.ICON_ALLIANCE .. " " .. ns.ALLIANCE_HEX .. "Allianz:|r")),
            string.format("%d / %d (%s)", s.done, s.total, ns.FormatPercent(s.done, s.total)),
            1, 1, 1, 1, 1, 1
        )
        GameTooltip:AddDoubleLine(
            "Gebiete auf 100%:",
            string.format("%d / %d", s.zonesComplete, s.zonesTotal),
            0.8, 0.8, 0.8, 0.4, 1, 0.5
        )

        local cz = ns.GetPlayerZoneId()
        local zRec = cz and ns.zones[cz]
        local zs = cz and s.byZone[cz]
        if zRec and zs and zs.total > 0 then
            local col = (zs.done >= zs.total) and ns.GREEN or "|cffffd100"
            GameTooltip:AddDoubleLine(
                zRec.name .. ":",
                string.format("%s%d / %d (%s)|r", col, zs.done, zs.total, ns.FormatPercent(zs.done, zs.total)),
                0.8, 0.8, 0.8, 1, 1, 1
            )
        end
    end

    GameTooltip:AddLine(" ")
    GameTooltip:AddDoubleLine("Linksklick", "Erfolgsfenster öffnen / schließen", 1, 0.82, 0, 1, 1, 1)
    GameTooltip:AddDoubleLine("Rechtsklick", "Aktuelles Gebiet prüfen", 1, 0.82, 0, 1, 1, 1)
    GameTooltip:AddDoubleLine("Shift + Klick", "Quest-Drops öffnen", 1, 0.82, 0, 1, 1, 1)
    GameTooltip:Show()
end

function ns.UpdateMinimapTooltip()
    if miniBtn and GameTooltip:IsOwned(miniBtn) then
        showMinimapTooltip(miniBtn)
    end
end

function ns.UpdateMinimapButton()
    if not miniBtn then return end
    if DinoQuestfortschrittDB and DinoQuestfortschrittDB.minimap and DinoQuestfortschrittDB.minimap.hide then
        miniBtn:Hide()
    else
        miniBtn:Show()
    end
end

function ns.SetupMinimapButton()
    if miniBtn or not Minimap then return end
    local b = CreateFrame("Button", "DinoQuestfortschrittMinimapButton", Minimap)
    miniBtn = b
    b:SetSize(32, 32)
    b:SetFrameStrata("MEDIUM")
    b:SetFrameLevel(8)
    b:EnableMouse(true)
    b:SetMovable(true)
    b:RegisterForClicks("LeftButtonUp", "RightButtonUp")
    b:RegisterForDrag("LeftButton", "RightButton")

    local bg = b:CreateTexture(nil, "BACKGROUND")
    bg:SetTexture("Interface\\Minimap\\UI-Minimap-Background")
    bg:SetSize(22, 22)
    bg:SetPoint("CENTER")

    local icon = b:CreateTexture(nil, "ARTWORK")
    icon:SetTexture(ns.DINO_ICON)
    icon:SetSize(20, 20)
    icon:SetPoint("CENTER")
    icon:SetTexCoord(0.06, 0.94, 0.06, 0.94)
    b.icon = icon

    pcall(function()
        local m = b:CreateMaskTexture()
        m:SetTexture("Interface\\CharacterFrame\\TempPortraitAlphaMask", "CLAMPTOBLACKADDITIVE", "CLAMPTOBLACKADDITIVE")
        m:SetAllPoints(icon)
        icon:AddMaskTexture(m)
    end)

    local border = b:CreateTexture(nil, "OVERLAY")
    border:SetTexture("Interface\\Minimap\\MiniMap-TrackingBorder")
    border:SetSize(54, 54)
    border:SetPoint("TOPLEFT")
    b:SetHighlightTexture("Interface\\Minimap\\UI-Minimap-ZoomButton-Highlight")

    b:SetScript("OnMouseDown", function(self) self.icon:SetPoint("CENTER", 1, -1) end)
    b:SetScript("OnMouseUp", function(self) self.icon:SetPoint("CENTER", 0, 0) end)
    b:SetScript("OnClick", function(self, button)
        if self.dragging then return end
        if IsShiftKeyDown() and DinoQuestfortschrittDB and DinoQuestfortschrittDB.settings.showQuestDrops then
            ns.ShowUI("drops")
        elseif button == "RightButton" then
            local cz = ns.GetPlayerZoneId()
            ns.ShowUI("zone")
            if cz then ns.JumpToZone(cz) end
        else
            ns.ToggleUI()
        end
    end)
    b:SetScript("OnDragStart", function(self)
        self.dragging = true
        GameTooltip:Hide()
        self:SetScript("OnUpdate", function()
            local mx, my = Minimap:GetCenter()
            local px, py = GetCursorPosition()
            local scale = Minimap:GetEffectiveScale()
            px, py = px / scale, py / scale
            DinoQuestfortschrittDB.minimap.angle = math.deg(math.atan2(py - my, px - mx)) % 360
            placeMinimapButton()
        end)
    end)
    b:SetScript("OnDragStop", function(self)
        self:SetScript("OnUpdate", nil)
        ns.After(0.05, function() self.dragging = false end)
    end)
    b:SetScript("OnEnter", function(self)
        if not self.dragging then showMinimapTooltip(self) end
    end)
    b:SetScript("OnLeave", GameTooltip_Hide)

    placeMinimapButton()
    ns.UpdateMinimapButton()
end

function DinoQuestfortschritt_OnCompartmentClick(_, button)
    if button == "RightButton" then
        local cz = ns.GetPlayerZoneId()
        ns.ShowUI("zone")
        if cz then ns.JumpToZone(cz) end
    else
        ns.ToggleUI()
    end
end

function DinoQuestfortschritt_OnCompartmentEnter(_, owner)
    showMinimapTooltip(owner or UIParent)
end

function DinoQuestfortschritt_OnCompartmentLeave()
    GameTooltip:Hide()
end

function ns.UpdateMapButtons()
    if not questLogBtn then return end
    local show = DinoQuestfortschrittDB and DinoQuestfortschrittDB.settings and DinoQuestfortschrittDB.settings.showMapButton
    questLogBtn:SetShown(show and true or false)
end

function ns.SetupMapButtons()
    if questLogBtn then return end
    local border = (WorldMapFrame and WorldMapFrame.BorderFrame) or WorldMapFrame or QuestLogFrame
    if not border then return end

    local b = CreateFrame("Button", "DinoQuestfortschrittQuestLogBtn", border, "UIPanelButtonTemplate")
    questLogBtn = b
    b:SetSize(112, 18)
    b:SetFrameLevel((border:GetFrameLevel() or 1) + 10)

    -- Direkt oben in die Titelleiste links neben den Maximieren-/Schließen-Button setzen (verdeckt weder Suche noch Questzähler!)
    local maxMin = WorldMapFrame and WorldMapFrame.BorderFrame and WorldMapFrame.BorderFrame.MaximizeMinimizeFrame
    local closeBtn = (WorldMapFrame and WorldMapFrame.BorderFrame and WorldMapFrame.BorderFrame.CloseButton) or WorldMapFrameCloseButton
    if maxMin then
        b:SetPoint("RIGHT", maxMin, "LEFT", -6, 0)
    elseif closeBtn then
        b:SetPoint("RIGHT", closeBtn, "LEFT", -28, 0)
    else
        b:SetPoint("TOPRIGHT", border, "TOPRIGHT", -52, -3)
    end

    local ico = b:CreateTexture(nil, "ARTWORK")
    ico:SetSize(13, 13)
    ico:SetPoint("LEFT", 5, 0)
    ico:SetTexture(ns.DINO_ICON)
    ico:SetTexCoord(0.08, 0.92, 0.08, 0.92)
    b:SetText("   Fortschritt")

    b:SetScript("OnClick", function() ns.ToggleUI() end)
    b:SetScript("OnEnter", function(self) showMinimapTooltip(self) end)
    b:SetScript("OnLeave", GameTooltip_Hide)

    ns.UpdateMapButtons()
end

-- ------------------------------------------------------------------ Slash-Befehle
SLASH_DINOQUESTFORTSCHRITT1 = "/dqf"
SLASH_DINOQUESTFORTSCHRITT2 = "/dinoquest"
SLASH_DINOQUESTFORTSCHRITT3 = "/questfortschritt"

SlashCmdList["DINOQUESTFORTSCHRITT"] = function(msg)
    local cmd = ns.norm(msg or "")
    if cmd == "drops" or cmd == "drop" then
        if DinoQuestfortschrittDB then DinoQuestfortschrittDB.settings.showQuestDrops = true end
        ns.ShowUI("drops")
    elseif cmd == "gebiete" or cmd == "zone" or cmd == "zones" then
        ns.ShowUI("zone")
    elseif cmd == "settings" or cmd == "config" or cmd == "optionen" then
        ns.ShowUI("settings")
    elseif cmd == "allianz" or cmd == "alliance" then
        ns.SetViewFaction("Alliance")
        ns.ShowUI()
    elseif cmd == "horde" then
        ns.SetViewFaction("Horde")
        ns.ShowUI()
    elseif cmd == "pvp" then
        if DinoQuestfortschrittDB then
            DinoQuestfortschrittDB.settings.hidePvP = not DinoQuestfortschrittDB.settings.hidePvP
            ns.InvalidateStats()
            ns.RefreshUI()
            ns.Print("PvP-Quests ausblenden: " .. (DinoQuestfortschrittDB.settings.hidePvP and "AKTIV" or "INAKTIV"))
        end
    elseif cmd == "sync" then
        local added = ns.SyncCompletedQuests()
        ns.InvalidateStats()
        ns.RefreshUI()
        ns.Print(string.format("Synchronisiert (%d neue Quests erkannt).", added))
    else
        ns.ToggleUI()
    end
end
