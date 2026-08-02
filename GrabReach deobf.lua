local Rayfield = loadstring(game:HttpGet("https://sirius.menu/rayfield"))()

local Window = Rayfield:CreateWindow({
    Name = "reach grab",
    ConfigurationSaving = {
        Enabled = true,
        FolderName = "ReachGrab",
        FileName = "Settings"
    }
})

local MainTab = Window:CreateTab("main", 4483365558)

MainTab:CreateParagraph({
    Title = "reenable toggle if don't works",
    Content = "Credits : #ggwhq0917 on dc"
})

local reachValue = 10
local reachEnabled = false
local oldNamecall = nil
local metatable = nil

local function setReach(enabled)
    reachEnabled = enabled
    if enabled then
        metatable = getrawmetatable(game)
        oldNamecall = metatable.__namecall
        setreadonly(metatable, false)
        metatable.__namecall = newcclosure(function(self, ...)
            local method = getnamecallmethod()
            local args = {...}
            if (method == "FindPartOnRay" or method == "Raycast") and not checkcaller() then
                if args[2] then
                    args[2] = args[2].Unit * reachValue
                    return oldNamecall(self, unpack(args))
                end
            end
            return oldNamecall(self, ...)
        end)
        setreadonly(metatable, true)
    else
        if metatable and oldNamecall then
            setreadonly(metatable, false)
            metatable.__namecall = oldNamecall
            setreadonly(metatable, true)
        end
    end
end

MainTab:CreateSlider({
    Name = "Reach Distance",
    Range = {1, 30},
    Increment = 1,
    Suffix = " studs",
    CurrentValue = 10,
    Flag = "ReachDistance",
    Callback = function(value)
        reachValue = value
        if reachEnabled then
            setReach(false)
            setReach(true)
        end
    end
})

MainTab:CreateToggle({
    Name = "Enable Reach",
    CurrentValue = false,
    Flag = "ReachEnabled",
    Callback = function(value)
        setReach(value)
    end
})

Rayfield:Notify({
    Title = "Loaded",
    Content = "Reach grab ready",
    Duration = 2
})