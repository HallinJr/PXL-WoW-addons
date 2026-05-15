local frame = CreateFrame("Frame")
frame:RegisterEvent("PLAYER_ENTERING_WORLD")

frame:SetScript("OnEvent", function()

    frame:UnregisterEvent("PLAYER_ENTERING_WORLD")

    -- Fullscreen overlay
    local splash = CreateFrame("Frame", nil, UIParent)
    splash:SetAllPoints(UIParent)
    splash:SetFrameStrata("FULLSCREEN_DIALOG")
    splash:SetAlpha(0)

    -- Dark background
    local dim = splash:CreateTexture(nil, "BACKGROUND")
    dim:SetAllPoints()
    dim:SetColorTexture(0, 0, 0, 0.78)

    -- Main panel
    local panel = CreateFrame("Frame", nil, splash, "BackdropTemplate")
    panel:SetSize(560, 290)
    panel:SetPoint("CENTER", 0, 20)

    panel:SetBackdrop({
        bgFile = "Interface\\DialogFrame\\UI-DialogBox-Background-Dark",
        edgeFile = "Interface\\DialogFrame\\UI-DialogBox-Gold-Border",
        tile = true,
        tileSize = 32,
        edgeSize = 32,
        insets = {
            left = 11,
            right = 12,
            top = 12,
            bottom = 11
        }
    })

    panel:SetBackdropColor(0.05, 0.03, 0.01, 0.97)
    panel:SetBackdropBorderColor(1, 0.82, 0.1, 1)

    -- Ensure the panel/splash capture mouse so it won't be dismissed unintentionally
    splash:EnableMouse(true)
    panel:EnableMouse(true)

    -- Glow
    local glow = panel:CreateTexture(nil, "ARTWORK")
    glow:SetTexture("Interface\\DialogFrame\\UI-DialogBox-Gold-Background")
    glow:SetSize(520, 220)
    glow:SetPoint("CENTER", 0, 8)
    glow:SetBlendMode("ADD")
    glow:SetAlpha(0.12)

    -- Top bar
    local topBar = panel:CreateTexture(nil, "OVERLAY")
    topBar:SetTexture("Interface\\Artifacts\\ArtifactFrame-DividerBar")
    topBar:SetSize(500, 18)
    topBar:SetPoint("TOP", 0, -22)
    topBar:SetVertexColor(1, 0.82, 0.1, 0.95)

    -- Icon
    local iconFrame = CreateFrame("Frame", nil, panel)
    iconFrame:SetSize(54, 54)
    iconFrame:SetPoint("TOP", 0, -44)

    local iconTex = iconFrame:CreateTexture(nil, "ARTWORK")
    iconTex:SetAllPoints()
    iconTex:SetTexture("Interface\\Icons\\INV_Drink_27")
    iconTex:SetTexCoord(0.08, 0.92, 0.08, 0.92)

    local iconBorder = iconFrame:CreateTexture(nil, "OVERLAY")
    iconBorder:SetTexture("Interface\\Common\\IconBorder")
    iconBorder:SetAllPoints()
    iconBorder:SetBlendMode("ADD")

    -- Title
    local title = panel:CreateFontString(nil, "OVERLAY", "GameFontNormalHuge")
    title:SetPoint("TOP", iconFrame, "BOTTOM", 0, -10)

    title:SetText("|cffffcc00Eyoooooo  |TInterface/Icons/can-high-score.blp:32:32|t")

    title:SetShadowOffset(2, -2)
    title:SetShadowColor(0, 0, 0, 1)

    -- Divider
    local divider = panel:CreateTexture(nil, "OVERLAY")
    divider:SetTexture("Interface\\Artifacts\\ArtifactFrame-DividerBar")
    divider:SetSize(380, 14)
    divider:SetPoint("TOP", title, "BOTTOM", 0, -10)
    divider:SetVertexColor(0.9, 0.7, 0.1, 0.65)

    -- Message
    local msg = panel:CreateFontString(nil, "OVERLAY", "GameFontHighlightLarge")
    msg:SetPoint("TOP", divider, "BOTTOM", 0, -14)

    msg:SetText("|cfff0e8d0Du har väl inte glömt att fixa\nen kall pxl innan raid?|r")

    msg:SetJustifyH("CENTER")
    msg:SetShadowOffset(1, -1)
    msg:SetShadowColor(0, 0, 0, 1)

    -- Footer
    local footer = panel:CreateFontString(nil, "OVERLAY", "GameFontDisable")
    footer:SetPoint("BOTTOM", panel, "BOTTOM", 0, 22)

    footer:SetText("|cff888866— kvällens viktigaste reminder —|r")

    -- Bottom bar
    local bottomBar = panel:CreateTexture(nil, "OVERLAY")
    bottomBar:SetTexture("Interface\\Artifacts\\ArtifactFrame-DividerBar")
    bottomBar:SetSize(500, 18)
    bottomBar:SetPoint("BOTTOM", panel, "BOTTOM", 0, 28)
    bottomBar:SetVertexColor(1, 0.82, 0.1, 0.95)

    -- Close button
    local closeBtn = CreateFrame("Button", nil, panel, "UIPanelCloseButton")
    closeBtn:SetPoint("TOPRIGHT", panel, "TOPRIGHT", 4, 4)

    closeBtn:SetScript("OnClick", function()

        local fadeOut = splash:CreateAnimationGroup()

        local alphaOut = fadeOut:CreateAnimation("Alpha")
        alphaOut:SetFromAlpha(splash:GetAlpha())
        alphaOut:SetToAlpha(0)
        alphaOut:SetDuration(0.5)

        fadeOut:SetScript("OnFinished", function()
            splash:Hide()
            splash:SetAlpha(0)
        end)

        fadeOut:Play()

    end)

    -- Pulse animation
    local pulse = iconFrame:CreateAnimationGroup()
    pulse:SetLooping("REPEAT")

    local scaleUp = pulse:CreateAnimation("Scale")
    scaleUp:SetOrder(1)
    scaleUp:SetScale(1.1, 1.1)
    scaleUp:SetDuration(1.4)

    local scaleDown = pulse:CreateAnimation("Scale")
    scaleDown:SetOrder(2)
    scaleDown:SetScale(0.91, 0.91)
    scaleDown:SetDuration(1.4)

    pulse:Play()

    -- Fade in
    local fadeIn = splash:CreateAnimationGroup()

    local alphaIn = fadeIn:CreateAnimation("Alpha")
    alphaIn:SetFromAlpha(0)
    alphaIn:SetToAlpha(1)
    alphaIn:SetDuration(3)
    fadeIn:SetScript("OnFinished", function()
            splash:SetAlpha(1)
        end)

    fadeIn:Play()

end)