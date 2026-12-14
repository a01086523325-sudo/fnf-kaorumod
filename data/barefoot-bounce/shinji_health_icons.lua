-- Use all three frames in images/icons/icon-shinji.png for Barefoot Bounce.
-- Frame 0: Shinji's fainted/losing state; frame 1: foamy default state;
-- frame 2: Kaoru's fainted/losing state.
-- Psych Engine's native HUD updates only frames 0 and 1, so apply our mapping after it.
function onUpdatePost(elapsed)
    local healthPercent = getProperty('healthBar.percent')
    if healthPercent == nil then
        return
    end

    local playerFrame = 1
    if healthPercent < 20 then
        playerFrame = 0
    end

    local opponentFrame = 1
    if healthPercent > 80 then
        opponentFrame = 2
    end

    setProperty('iconP1.animation.curAnim.curFrame', playerFrame)
    setProperty('iconP2.animation.curAnim.curFrame', opponentFrame)
end
