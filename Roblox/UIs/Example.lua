--[[
    By Grok AI
    Element UI Example
    Library: Lunaetheris/sankxCheats → Roblox/UIs/Element.lua
    Toggle key: RightControl
]]

local Element = loadstring(game:HttpGet(
    "https://raw.githubusercontent.com/Lunaetheris/sankxCheats/main/Roblox/UIs/Element.lua"
))()

local ui = Element.init()

-- accent color (optional — defaults to a green if omitted)
local accent = Color3.fromRGB(100, 140, 255) -- soft blue

local window = ui.window("Element Demo", "RightControl", accent)

----------------------------------------------------------------
-- Tab: Home
----------------------------------------------------------------
local home = window.tab("Home")

home.label("Welcome to Element")
home.label("Version " .. (Element.nver or "?"))

home.button("Print Hello").clicked:Connect(function()
    print("[Element] Hello from the demo!")
end)

home.button("Notify in Console").clicked:Connect(function()
    warn("[Element] Button pressed at", os.date("%H:%M:%S"))
end)

----------------------------------------------------------------
-- Tab: Player
----------------------------------------------------------------
local player = window.tab("Player")
local lp = game:GetService("Players").LocalPlayer

player.label("Username · " .. lp.Name)
player.label("Display  · " .. lp.DisplayName)
player.label("UserId   · " .. tostring(lp.UserId))

player.button("Copy UserId").clicked:Connect(function()
    if setclipboard then
        setclipboard(tostring(lp.UserId))
        print("[Element] UserId copied")
    else
        print("[Element] setclipboard not available")
    end
end)

----------------------------------------------------------------
-- Tab: Humanoid
----------------------------------------------------------------
local humanoid = window.tab("Humanoid")

local function getHum()
    local char = lp.Character
    return char and char:FindFirstChildOfClass("Humanoid")
end

humanoid.toggle("Speed Boost").changed:connect(function(on)
    local hum = getHum()
    if hum then
        hum.WalkSpeed = on and 48 or 16
    end
end)

humanoid.toggle("Jump Boost").changed:connect(function(on)
    local hum = getHum()
    if hum then
        hum.JumpHeight = on and 12 or 7.2
    end
end)

humanoid.button("Reset Character").clicked:Connect(function()
    local hum = getHum()
    if hum then
        hum.Health = 0
    end
end)

humanoid.inputbox("Set Health", "100").changed:connect(function(text)
    local value = tonumber(text)
    local hum = getHum()
    if value and hum then
        hum.Health = value
    end
end)

humanoid.inputbox("Set WalkSpeed", "16").changed:connect(function(text)
    local value = tonumber(text)
    local hum = getHum()
    if value and hum then
        hum.WalkSpeed = value
    end
end)

----------------------------------------------------------------
-- Tab: Components (shows every element type)
----------------------------------------------------------------
local components = window.tab("Components")

components.label("— label —")
components.button("— button —").clicked:Connect(function()
    print("[Element] button fired")
end)

local tog = components.toggle("— toggle —")
tog.changed:connect(function(state)
    print("[Element] toggle →", state)
end)

components.inputbox("— inputbox —", "type here").changed:connect(function(value)
    print("[Element] input →", value)
end)

----------------------------------------------------------------
-- Tab: About
----------------------------------------------------------------
local about = window.tab("About")

about.label("Element UI by Lunaetheris")
about.label("Repo · sankxCheats")
about.label("Press RightControl to hide/show")

about.button("Open Color Debug").clicked:Connect(function()
    window.showclrset() -- built-in color scheme inspector
end)

print("[Element] Demo loaded — press RightControl to toggle")
