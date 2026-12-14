-- Intro dialogue for Barefoot Bounce (Psych Engine 1.0.4)
-- Text-only: the mod contains instrumental audio and no voice stems.

local allowCountdown = false
local cutsceneStarted = false
local cutsceneActive = false
local cutsceneClosing = false
local lineIndex = 0

local dialogue = {
    {speaker = 'SHINJI', color = 'E7D5FF', text = 'W-Wait! I\'m supposed to sing now?!'},
    {speaker = 'KAORU', color = 'FFFFFF', text = 'Yes. The chart is already set.'},
    {speaker = 'SHINJI', color = 'E7D5FF', text = 'I-I thought you were going first...'},
    {speaker = 'KAORU', color = 'FFFFFF', text = 'Just follow the beat. You\'ll be fine.'}
}

local function showLine()
    if not cutsceneActive then return end
    lineIndex = lineIndex + 1
    if lineIndex > #dialogue then
        finishCutscene()
        return
    end

    local line = dialogue[lineIndex]
    setTextString('introSpeaker', line.speaker)
    setTextColor('introSpeaker', line.color)
    setTextString('introLine', line.text)
    runTimer('introDialogueLine', 2.6)
end

function onCreate()
    local w = screenWidth or 1280
    local h = screenHeight or 720
    local panelW = math.min(w - 96, 1120)
    local panelH = 150
    local panelX = (w - panelW) / 2
    local panelY = h - panelH - 42

    makeLuaSprite('introShade', nil, 0, 0)
    makeGraphic('introShade', w, h, '000000')
    setObjectCamera('introShade', 'other')
    setProperty('introShade.alpha', 0.68)
    addLuaSprite('introShade', true)

    makeLuaSprite('introPanel', nil, panelX, panelY)
    makeGraphic('introPanel', panelW, panelH, '201A2A')
    setObjectCamera('introPanel', 'other')
    setProperty('introPanel.alpha', 0.96)
    addLuaSprite('introPanel', true)

    makeLuaSprite('introAccent', nil, panelX, panelY)
    makeGraphic('introAccent', panelW, 5, 'B899E8')
    setObjectCamera('introAccent', 'other')
    addLuaSprite('introAccent', true)

    makeLuaText('introSpeaker', '', panelW - 64, panelX + 32, panelY + 18)
    setTextSize('introSpeaker', 22)
    setTextBorder('introSpeaker', 2, '000000', 'outline')
    setTextAlignment('introSpeaker', 'center')
    setObjectCamera('introSpeaker', 'other')
    addLuaText('introSpeaker')

    makeLuaText('introLine', '', panelW - 64, panelX + 32, panelY + 65)
    setTextSize('introLine', 28)
    setTextBorder('introLine', 2, '000000', 'outline')
    setTextAlignment('introLine', 'center')
    setObjectCamera('introLine', 'other')
    addLuaText('introLine')

    setProperty('introShade.visible', false)
    setProperty('introPanel.visible', false)
    setProperty('introAccent.visible', false)
    setProperty('introSpeaker.visible', false)
    setProperty('introLine.visible', false)
end

function onStartCountdown()
    if allowCountdown then
        return Function_Continue
    end

    if not cutsceneStarted then
        cutsceneStarted = true
        cutsceneActive = true
        setProperty('introShade.visible', true)
        setProperty('introPanel.visible', true)
        setProperty('introAccent.visible', true)
        setProperty('introSpeaker.visible', true)
        setProperty('introLine.visible', true)
        runTimer('introDialogueBegin', 0.25)
    end
    return Function_Stop
end

function finishCutscene()
    if cutsceneClosing then return end
    cutsceneClosing = true
    cutsceneActive = false
    cancelTimer('introDialogueBegin')
    cancelTimer('introDialogueLine')

    doTweenAlpha('introFadeShade', 'introShade', 0, 0.3, 'linear')
    doTweenAlpha('introFadePanel', 'introPanel', 0, 0.3, 'linear')
    doTweenAlpha('introFadeAccent', 'introAccent', 0, 0.3, 'linear')
    doTweenAlpha('introFadeSpeaker', 'introSpeaker', 0, 0.3, 'linear')
    doTweenAlpha('introFadeLine', 'introLine', 0, 0.3, 'linear')
    runTimer('introCountdownResume', 0.36)
end

function onUpdate(elapsed)
    if cutsceneActive and (keyboardJustPressed('SPACE') or keyboardJustPressed('ENTER')) then
        finishCutscene()
    end
end

function onTimerCompleted(tag, loops, loopsLeft)
    if tag == 'introDialogueBegin' or tag == 'introDialogueLine' then
        showLine()
    elseif tag == 'introCountdownResume' then
        allowCountdown = true
        startCountdown()
    end
end
