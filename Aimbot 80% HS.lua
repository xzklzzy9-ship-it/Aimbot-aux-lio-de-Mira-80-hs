local screenWidth, screenHeight = 1080, 1920
local mousePos = {x = screenWidth/2, y = screenHeight/2}

local Targets = {
    {x = 500, y = 800},
    {x = 800, y = 1200},
    {x = 300, y = 600}
}

local Settings = {
    FOV = 300,
    PullStrength = 0.8
}

local function GetClosestTarget()
    local closest = nil
    local minDist = Settings.FOV
    for _, target in pairs(Targets) do
        local dist = math.sqrt((target.x - mousePos.x)^2 + (target.y - mousePos.y)^2)
        if dist < minDist then
            minDist = dist
            closest = target
        end
    end
    return closest
end

local function Update()
    local target = GetClosestTarget()
    if target then
        local dx = target.x - mousePos.x
        local dy = target.y - mousePos.y
        local newMouseX = mousePos.x + dx * Settings.PullStrength
        local newMouseY = mousePos.y + dy * Settings.PullStrength
        mousePos.x, mousePos.y = newMouseX, newMouseY
    end
end

while true do
    Update()
    os.execute("sleep 0.016")
end