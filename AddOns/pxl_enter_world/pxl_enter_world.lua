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

local splash
local tracker
local fadeIn

-- ==========================================
-- 1. FUNCTION TO SHOW THE QUEST
-- ==========================================
local function ShowPxlQuest()
    if (splash and splash:IsShown()) or (tracker and tracker:IsShown()) then return end
    
    if splash then
        splash:SetAlpha(0)
        splash:Show()
        if fadeIn then fadeIn:Play() end
        if SOUNDKIT and SOUNDKIT.IG_QUEST_LIST_OPEN then
            PlaySound(SOUNDKIT.IG_QUEST_LIST_OPEN)
        end
    end
end

-- ==========================================
-- 2. BUILD THE QUEST UI
-- ==========================================
local function BuildUI()
    -- --- TRACKER ---
    tracker = CreateFrame("Frame", "PxlTrackerFrame", UIParent, "BackdropTemplate")
    tracker:SetSize(260, 56)
    tracker:SetPoint("BOTTOMLEFT", ChatFrame1, "TOPLEFT", 0, 20)
    tracker:Hide()

    tracker:SetBackdrop({
        bgFile = "Interface\\ChatFrame\\ChatFrameBackground",
        edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border",
        edgeSize = 14,
        insets = { left = 2, right = 2, top = 2, bottom = 2 }
    })
    tracker:SetBackdropColor(0, 0, 0, 0.7)
    tracker:SetBackdropBorderColor(0.8, 0.7, 0.3, 1)

    local tIconFrame = CreateFrame("Frame", nil, tracker)
    tIconFrame:SetSize(32, 32)
    tIconFrame:SetPoint("LEFT", 12, 0)
    local tIconTex = tIconFrame:CreateTexture(nil, "ARTWORK")
    tIconTex:SetAllPoints()
    tIconTex:SetTexture(iconList[1])

    local tTitle = tracker:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    tTitle:SetPoint("TOPLEFT", tIconFrame, "TOPRIGHT", 10, 0)
    tTitle:SetText("The Most Important Quest")

    local tObj = tracker:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    tObj:SetPoint("BOTTOMLEFT", tIconFrame, "BOTTOMRIGHT", 10, 2)
    tObj:SetText("- 0/1 Cold PXL")

    local completeBtn = CreateFrame("Button", nil, tracker, "UIPanelButtonTemplate")
    completeBtn:SetSize(75, 24)
    completeBtn:SetPoint("RIGHT", -12, 0)
    completeBtn:SetText("Complete!")

    completeBtn:SetScript("OnClick", function()
        tracker:Hide()
        if SOUNDKIT and SOUNDKIT.IG_QUEST_LIST_COMPLETE then
            PlaySound(SOUNDKIT.IG_QUEST_LIST_COMPLETE)
        end
        print("|cffffcc00[Quest Complete]:|r The Most Important Quest. You are ready for raid!")
    end)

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

    -- --- SPLASH (Large panel) ---
    splash = CreateFrame("Frame", "PxlReminderFrame", UIParent)
    splash:SetAllPoints(UIParent)
    splash:SetFrameStrata("FULLSCREEN_DIALOG")
    splash:Hide() 

    local dim = splash:CreateTexture(nil, "BACKGROUND")
    dim:SetAllPoints()
    dim:SetColorTexture(0, 0, 0, 0.78)

    local panel = CreateFrame("Frame", "PxlReminderFramePanel", splash, "BackdropTemplate")
    panel:SetSize(380, 500) 
    panel:SetPoint("CENTER", 0, 20)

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
    title:SetText("The Most Important Quest")
    title:SetTextColor(0, 0, 0) 

    local objHeader = panel:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
    objHeader:SetPoint("TOPLEFT", 30, -75)
    objHeader:SetText("Objective:")
    objHeader:SetTextColor(0, 0, 0)

    local objText = panel:CreateFontString(nil, "OVERLAY", "GameFontBlack")
    objText:SetPoint("TOPLEFT", objHeader, "BOTTOMLEFT", 0, -5)
    objText:SetWidth(320)
    objText:SetJustifyH("LEFT")
    objText:SetText("Retrieve one (1) cold PXL from the fridge before the activity starts.")

    local descHeader = panel:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
    descHeader:SetPoint("TOPLEFT", objText, "BOTTOMLEFT", 0, -20)
    descHeader:SetText("Description:")
    descHeader:SetTextColor(0, 0, 0)

    local descText = panel:CreateFontString(nil, "OVERLAY", "GameFontBlack")
    descText:SetPoint("TOPLEFT", descHeader, "BOTTOMLEFT", 0, -5)
    descText:SetWidth(320)
    descText:SetJustifyH("LEFT")
    descText:SetText('"Hey! You can\'t run completely dry. The logs will look terrible!\n\nRun to the fridge and grab a PXL right now."')

    local rewardHeader = panel:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
    rewardHeader:SetPoint("TOPLEFT", descText, "BOTTOMLEFT", 0, -30)
    rewardHeader:SetText("Rewards:")
    rewardHeader:SetTextColor(0, 0, 0)

    local rewardTextInfo = panel:CreateFontString(nil, "OVERLAY", "GameFontBlack")
    rewardTextInfo:SetPoint("TOPLEFT", rewardHeader, "BOTTOMLEFT", 0, -5)
    rewardTextInfo:SetText("You will receive:")

    local iconFrame = CreateFrame("Frame", "PxlReminderIconFrame", panel)
    iconFrame:SetSize(50, 50)
    iconFrame:SetPoint("TOPLEFT", rewardTextInfo, "BOTTOMLEFT", 10, -15)

    local iconTex = iconFrame:CreateTexture(nil, "ARTWORK")
    iconTex:SetAllPoints()
    iconTex:SetTexture(iconList[1])

    local rewardName = panel:CreateFontString(nil, "OVERLAY", "GameFontBlack")
    rewardName:SetPoint("LEFT", iconFrame, "RIGHT", 15, 0)
    rewardName:SetText("1x Cold PXL")

    local acceptBtn = CreateFrame("Button", "PxlAcceptButton", panel, "UIPanelButtonTemplate")
    acceptBtn:SetSize(130, 26)
    acceptBtn:SetPoint("BOTTOM", 0, 30)
    acceptBtn:SetText("Accept")
    
    acceptBtn:SetScript("OnClick", function()
        local fadeOut = splash:CreateAnimationGroup()
        local alphaOut = fadeOut:CreateAnimation("Alpha")
        alphaOut:SetFromAlpha(splash:GetAlpha())
        alphaOut:SetToAlpha(0)
        alphaOut:SetDuration(0.5)
        fadeOut:SetScript("OnFinished", function()
            splash:Hide()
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
        if currentIconIndex > #iconList then currentIconIndex = 1 end
        iconTex:SetTexture(iconList[currentIconIndex])
    end
    
    splash:SetScript("OnShow", function()
        if not iconTicker then iconTicker = C_Timer.NewTicker(0.8, SwapIcon) end
    end)
    splash:SetScript("OnHide", function()
        if iconTicker then
            iconTicker:Cancel()
            iconTicker = nil
        end
    end)

    fadeIn = splash:CreateAnimationGroup()
    local alphaIn = fadeIn:CreateAnimation("Alpha")
    alphaIn:SetFromAlpha(0)
    alphaIn:SetToAlpha(1)
    alphaIn:SetDuration(1.0) 
    fadeIn:SetScript("OnFinished", function()
        splash:SetAlpha(1)
    end)
end

-- ==========================================
-- 3. BUILT-IN SETTINGS (Interface -> AddOns)
-- ==========================================
local function CreateSettingsMenu()
    -- Instead of a BasicFrame we create a simple panel for the settings menu
    local optionsFrame = CreateFrame("Frame", "PxlOptionsFrame", UIParent)
    optionsFrame.name = "PXL Reminder" -- The name shown in the left menu

    -- Main title in the panel
    local title = optionsFrame:CreateFontString(nil, "ARTWORK", "GameFontNormalLarge")
    title:SetPoint("TOPLEFT", 16, -16)
    title:SetText("PXL Reminder - Settings")

    local desc = optionsFrame:CreateFontString(nil, "ARTWORK", "GameFontHighlight")
    desc:SetPoint("TOPLEFT", title, "BOTTOMLEFT", 0, -8)
    desc:SetText("When should the PXL quest be shown on screen?")

    -- Function to draw the checkboxes in the menu
    local function CreateCheckbox(yOffset, label, settingKey)
        local cb = CreateFrame("CheckButton", nil, optionsFrame, "UICheckButtonTemplate")
        cb:SetPoint("TOPLEFT", 16, yOffset)
        cb.text:SetText(label)
        
        cb:SetScript("OnShow", function(self)
            self:SetChecked(PxlReminderSettings[settingKey])
        end)
        cb:SetScript("OnClick", function(self)
            PxlReminderSettings[settingKey] = self:GetChecked()
        end)
    end

    CreateCheckbox(-80, " When I log in", "showOnLogin")
    CreateCheckbox(-115, " When I enter a Raid", "showOnRaid")
    CreateCheckbox(-150, " When I enter a Battleground", "showOnBG")
    CreateCheckbox(-185, " When I receive a Group Invite", "showOnInvite")

    -- ================================================
    -- REGISTER THE MENU IN WoW (Works for all clients)
    -- ================================================
    local categoryID
    if Settings and Settings.RegisterCanvasLayoutCategory then
        -- Modern clients (Retail, WotLK/Cata Classic, SoD)
        local category = Settings.RegisterCanvasLayoutCategory(optionsFrame, optionsFrame.name)
        Settings.RegisterAddOnCategory(category)
        categoryID = category:GetID()
    else
        -- Older clients / Vanilla fallback
        InterfaceOptions_AddCategory(optionsFrame)
    end

    -- Slash command now provides a shortcut into the settings menu
    SLASH_PXL1 = "/pxl"
    SlashCmdList["PXL"] = function()
        if Settings and Settings.OpenToCategory then
            Settings.OpenToCategory(categoryID)
        else
            -- Legacy API workaround (often required double calls to open correctly)
            InterfaceOptionsFrame_OpenToCategory(optionsFrame)
            InterfaceOptionsFrame_OpenToCategory(optionsFrame)
        end
    end
end

-- ==========================================
-- 4. EVENT HANDLER (Handles when things happen)
-- ==========================================
local eventFrame = CreateFrame("Frame")
eventFrame:RegisterEvent("VARIABLES_LOADED")
eventFrame:RegisterEvent("PLAYER_ENTERING_WORLD")
eventFrame:RegisterEvent("PARTY_INVITE_REQUEST")

local hasLoggedIn = false
local currentInstance = ""

eventFrame:SetScript("OnEvent", function(self, event, ...)
    if event == "VARIABLES_LOADED" then
        PxlReminderSettings = PxlReminderSettings or {
            showOnLogin = false, 
            showOnRaid = true,
            showOnBG = true,
            showOnInvite = true
        }
        BuildUI()
        CreateSettingsMenu()
        print("|cffffcc00[PXL Reminder]|r loaded! Type |cff00ccff/pxl|r or open the AddOn settings to change.")

    elseif event == "PLAYER_ENTERING_WORLD" then
        if not hasLoggedIn then
            hasLoggedIn = true
            if PxlReminderSettings.showOnLogin then
                ShowPxlQuest()
            end
        end

        local inInstance, instanceType = IsInInstance()
        if inInstance then
            local instanceName = GetInstanceInfo()
            
            if currentInstance ~= instanceName then
                currentInstance = instanceName
                
                if instanceType == "raid" and PxlReminderSettings.showOnRaid then
                    ShowPxlQuest()
                elseif (instanceType == "pvp" or instanceType == "arena") and PxlReminderSettings.showOnBG then
                    ShowPxlQuest()
                end
            end
        else
            currentInstance = "" 
        end

    elseif event == "PARTY_INVITE_REQUEST" then
        if PxlReminderSettings.showOnInvite then
            ShowPxlQuest()
        end
    end
end)