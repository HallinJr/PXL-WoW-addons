local PLAYER_ENTERING_WORLD = "PLAYER_ENTERING_WORLD"
local PXL_ICONS = {
    easyMode = "Interface/Icons/can-easy-mode.blp",
    highScore = "Interface/Icons/can-high-score.blp",
    blue = "Interface/Icons/can-insert-coin.blp",
    ospuze = "Interface/Icons/can-ospuze.blp",
    rageMeter = "Interface/Icons/can-rage-meter.blp",
    sonic = "Interface/Icons/can-sonic.blp",
    speedRun = "Interface/Icons/can-speed-run.blp"
}

local iconList = {}
for key, texturePath in pairs(PXL_ICONS) do
    table.insert(iconList, texturePath)
end

local frame = CreateFrame("Frame")
frame:RegisterEvent(PLAYER_ENTERING_WORLD)

frame:SetScript("OnEvent", function()

    -- Toast quest tracker
    local tracker = CreateFrame("Frame", "PxlTrackerFrame", UIParent, "BackdropTemplate")
    tracker:SetSize(280, 56)
    tracker:SetPoint("BOTTOMLEFT", ChatFrame1Tab, "TOPLEFT", 0, 00)
    tracker:Hide()
    tracker:SetBackdrop({
        bgFile = "Interface\\ChatFrame\\ChatFrameBackground",
        edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border",
        edgeSize = 14,
        insets = { left = 2, right = 2, top = 2, bottom = 2 }
    })
    tracker:SetBackdropColor(0, 0, 0, 0.7)
    tracker:SetBackdropBorderColor(0.8, 0.7, 0.3, 1)

    -- Ikon i Trackern
    local tIconFrame = CreateFrame("Frame", nil, tracker)
    tIconFrame:SetSize(32, 32)
    tIconFrame:SetPoint("LEFT", 12, 0)
    
    local tIconTex = tIconFrame:CreateTexture(nil, "ARTWORK")
    tIconTex:SetAllPoints()
    tIconTex:SetTexture(iconList[1])

    -- Texter i Trackern
    local tTitle = tracker:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    tTitle:SetPoint("TOPLEFT", tIconFrame, "TOPRIGHT", 10, 0)
    tTitle:SetText("Det Viktigaste Uppdraget")

    local tObj = tracker:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    tObj:SetPoint("BOTTOMLEFT", tIconFrame, "BOTTOMRIGHT", 10, 2)
    tObj:SetText("- 0/1 Kall PXL")

    -- Slutför-knapp
    local completeBtn = CreateFrame("Button", nil, tracker, "UIPanelButtonTemplate")
    completeBtn:SetSize(75, 24)
    completeBtn:SetPoint("RIGHT", -4, -10)
    completeBtn:SetText("Klar!")

    completeBtn:SetScript("OnClick", function()
        tracker:Hide()
        if SOUNDKIT and SOUNDKIT.IG_QUEST_LIST_COMPLETE then
            PlaySound(SOUNDKIT.IG_QUEST_LIST_COMPLETE)
        end

        print("|cffffcc00[Quest Slutfört]:|r Det Viktigaste Uppdraget. Du är redo för raid!")
    end)

    -- Tracker Pulse Animation
    local tPulse = tIconFrame:CreateAnimationGroup()
    tPulse:SetLooping("REPEAT")
    local tScaleUp = tPulse:CreateAnimation("Scale")
    tScaleUp:SetOrder(1)
    tScaleUp:SetScale(1.15, 1.15)
    tScaleUp:SetDuration(0.5)
    local tScaleDown = tPulse:CreateAnimation("Scale")
    tScaleDown:SetOrder(2)
    tScaleDown:SetScale(0.85, 0.85)
    tScaleDown:SetDuration(0.3)
    tPulse:Play()

    -- Tracker Icon Ticker
    local tTicker = nil
    local tIndex = 1
    tracker:SetScript("OnShow", function()
        if not tTicker then
            tTicker = C_Timer.NewTicker(0.8, function()
                tIndex = tIndex + 1
                if tIndex > #iconList then tIndex = 1 end
                tIconTex:SetTexture(iconList[tIndex])
            end)
        end
    end)
    tracker:SetScript("OnHide", function()
        if tTicker then
            tTicker:Cancel()
            tTicker = nil
        end
    end)

    -- Pxl questFrame
    local splash = CreateFrame("Frame", "PxlReminderFrame", UIParent)
    splash:SetAllPoints(UIParent)
    splash:SetFrameStrata("FULLSCREEN_DIALOG")
    splash:SetAlpha(0)

    local dim = splash:CreateTexture(nil, "BACKGROUND")
    dim:SetAllPoints()
    dim:SetColorTexture(0, 0, 0, 0.78)

    local panel = CreateFrame("Frame", "PxlReminderFramePanel", splash, "BackdropTemplate")
    panel:SetSize(365, 450) 
    panel:SetPoint("LEFT", 0, 110)

    panel:SetBackdrop({
        edgeFile = "Interface\\DialogFrame\\UI-DialogBox-Gold-Border",
        edgeSize = 32,
        insets = { left = 11, right = 12, top = 12, bottom = 11 }
    })

    local parchment = panel:CreateTexture(nil, "BACKGROUND")
    parchment:SetPoint("TOPLEFT", 11, -11)
    parchment:SetPoint("BOTTOMRIGHT", -11, 11)
    parchment:SetColorTexture(0.92, 0.84, 0.71, 1)

    splash:EnableMouse(true)
    panel:EnableMouse(true)

    local title = panel:CreateFontString(nil, "OVERLAY", "QuestTitleFont")
    if not title:GetFont() then title:SetFontObject("GameFontNormalHuge") end 
    title:SetPoint("TOP", 0, -30)
    title:SetText("Det Viktigaste Uppdraget")
    title:SetTextColor(0, 0, 0) 

    local objHeader = panel:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
    objHeader:SetPoint("TOPLEFT", 30, -75)
    objHeader:SetText("Uppdrag:")
    objHeader:SetTextColor(0, 0, 0)

    local objText = panel:CreateFontString(nil, "OVERLAY", "GameFontBlack")
    objText:SetPoint("TOPLEFT", objHeader, "BOTTOMLEFT", 0, -5)
    objText:SetWidth(320)
    objText:SetJustifyH("LEFT")
    objText:SetText("Hämta en kall PXL från kylen innan raiden drar igång.")

    local descHeader = panel:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
    descHeader:SetPoint("TOPLEFT", objText, "BOTTOMLEFT", 0, -20)
    descHeader:SetText("Beskrivning:")
    descHeader:SetTextColor(0, 0, 0)

    local descText = panel:CreateFontString(nil, "OVERLAY", "GameFontBlack")
    descText:SetPoint("TOPLEFT", descHeader, "BOTTOMLEFT", 0, -5)
    descText:SetWidth(320)
    descText:SetJustifyH("LEFT")
    descText:SetText('Hörru! Du kan ju inte dra in i raiden helt torr i strupen. Loggarna kommer ju se bedrövliga ut!\n\nSpring till kylen och hämta en PXL direkt.')

    local rewardHeader = panel:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
    rewardHeader:SetPoint("TOPLEFT", descText, "BOTTOMLEFT", 0, -30)
    rewardHeader:SetText("Belöningar:")
    rewardHeader:SetTextColor(0, 0, 0)

    local rewardTextInfo = panel:CreateFontString(nil, "OVERLAY", "GameFontBlack")
    rewardTextInfo:SetPoint("TOPLEFT", rewardHeader, "BOTTOMLEFT", 0, -5)
    rewardTextInfo:SetText("Du kommer att få:")

    local iconFrame = CreateFrame("Frame", "PxlReminderIconFrame", panel)
    iconFrame:SetSize(50, 50)
    iconFrame:SetPoint("TOPLEFT", rewardTextInfo, "BOTTOMLEFT", 10, -15)

    local iconTex = iconFrame:CreateTexture(nil, "ARTWORK")
    iconTex:SetAllPoints()
    iconTex:SetTexture(iconList[1])

    local rewardName = panel:CreateFontString(nil, "OVERLAY", "GameFontBlack")
    rewardName:SetPoint("LEFT", iconFrame, "RIGHT", 15, 0)
    rewardName:SetText("1x Kall PXL")

    local acceptBtn = CreateFrame("Button", "PxlAcceptButton", panel, "UIPanelButtonTemplate")
    acceptBtn:SetSize(100, 20)
    acceptBtn:SetPoint("BOTTOMRIGHT", -12, 12)
    acceptBtn:SetText("Acceptera")
    
    acceptBtn:SetScript("OnClick", function()
        if SOUNDKIT and SOUNDKIT.IG_QUEST_LIST_OPEN then
            PlaySound(SOUNDKIT.IG_QUEST_LIST_OPEN)
        end

        local fadeOut = splash:CreateAnimationGroup()
        local alphaOut = fadeOut:CreateAnimation("Alpha")
        alphaOut:SetFromAlpha(splash:GetAlpha())
        alphaOut:SetToAlpha(0)
        alphaOut:SetDuration(0.5)
        fadeOut:SetScript("OnFinished", function()
            splash:Hide()
            splash:SetAlpha(0)
            tracker:Show()
        end)
        fadeOut:Play()
    end)

    local pulse = iconFrame:CreateAnimationGroup()
    pulse:SetLooping("REPEAT")
    local scaleUp = pulse:CreateAnimation("Scale")
    scaleUp:SetOrder(1)
    scaleUp:SetScale(1.15, 1.15)
    scaleUp:SetDuration(0.5)
    local scaleDown = pulse:CreateAnimation("Scale")
    scaleDown:SetOrder(2)
    scaleDown:SetScale(0.85, 0.85)
    scaleDown:SetDuration(0.3)
    pulse:Play()

    local iconTicker = nil;
    local currentIconIndex = 1
    local function SwapIcon()
        currentIconIndex = currentIconIndex + 1
        if currentIconIndex > #iconList then
            currentIconIndex = 1
        end
        iconTex:SetTexture(iconList[currentIconIndex])
    end
    
    if not iconTicker then
        iconTicker = C_Timer.NewTicker(0.8, SwapIcon)
    end
    
    iconFrame:SetScript("OnHide", function()
        if iconTicker then
            iconTicker:Cancel()
            iconTicker = nil
        end
    end)

    local fadeIn = splash:CreateAnimationGroup()
    local alphaIn = fadeIn:CreateAnimation("Alpha")
    alphaIn:SetFromAlpha(0)
    alphaIn:SetToAlpha(1)
    alphaIn:SetDuration(1.5) 
    fadeIn:SetScript("OnFinished", function()
        splash:SetAlpha(1)
    end)

    fadeIn:Play()
end)