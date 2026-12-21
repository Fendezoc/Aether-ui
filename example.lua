--// Services
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")

local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

--// Load Fluent Crimson
local Fluent = loadstring(game:HttpGet("https://raw.githubusercontent.com/Fendezoc/Aether-ui/refs/heads/main/Aether-main.lua"))()

--// Small helpers
local function safeNotify(title, content, duration)
    if Fluent and type(Fluent.Notify) == "function" then
        Fluent:Notify({
            Title = title,
            Content = content,
            Duration = duration or 4
        })
    else
        warn("[AETHER] Notify API is unavailable:", title, content)
    end
end

local function callWindowMethod(methodName, ...)
    local method = Window and Window[methodName]
    if type(method) == "function" then
        return method(Window, ...)
    end
    warn("[AETHER] Window method is not available:", methodName)
    return nil
end

--// Create Window
Window = Fluent:CreateWindow({
    Title = "AETHER",
    SubTitle = "Crimson Glass | Full Showcase",
    TabWidth = 160,
    Size = UDim2.fromOffset(650, 480),
    Acrylic = true,
    Theme = "Crimson",
    MinimizeKey = Enum.KeyCode.LeftControl
})

--// Tabs
local Tabs = {
    Home = Window:AddTab({
        Title = "Home",
        Icon = "house"
    }),

    Components = Window:AddTab({
        Title = "Components",
        Icon = "layout-grid"
    }),

    Inputs = Window:AddTab({
        Title = "Inputs",
        Icon = "keyboard"
    }),

    Settings = Window:AddTab({
        Title = "Settings",
        Icon = "settings"
    }),

    About = Window:AddTab({
        Title = "About",
        Icon = "info"
    })
}

--==============================================================
-- HOME TAB
--==============================================================

Tabs.Home:AddSection("Welcome")

local StatusParagraph = Tabs.Home:AddParagraph({
    Title = "AETHER",
    Content = "Welcome! This page demonstrates the main Fluent controls and callbacks."
})

Tabs.Home:AddParagraph({
    Title = "Quick guide",
    Content = "Open Components to test buttons and toggles. Open Inputs to test text, keybinds and color selection. Settings contains window controls."
})

Tabs.Home:AddButton({
    Title = "Show notification",
    Description = "Display a sample information notification",
    Callback = function()
        safeNotify("AETHER", "The notification system is working.", 4)
    end
})

Tabs.Home:AddButton({
    Title = "Update paragraph",
    Description = "Change the home status text",
    Callback = function()
        if StatusParagraph and type(StatusParagraph.SetDesc) == "function" then
            StatusParagraph:SetDesc("Status: paragraph updated successfully.")
        elseif StatusParagraph and type(StatusParagraph.SetContent) == "function" then
            StatusParagraph:SetContent("Status: paragraph updated successfully.")
        else
            safeNotify("Paragraph API", "This build does not expose SetDesc/SetContent for paragraphs.", 5)
        end
    end
})

--==============================================================
-- COMPONENTS TAB
--==============================================================

Tabs.Components:AddSection("Buttons")

Tabs.Components:AddButton({
    Title = "Normal button",
    Description = "Runs a callback when clicked",
    Callback = function()
        print("[AETHER] Normal button clicked")
        safeNotify("Button", "You clicked the normal button.", 3)
    end
})

Tabs.Components:AddButton({
    Title = "Second button",
    Description = "Another independent callback",
    Callback = function()
        print("[AETHER] Second button clicked")
    end
})

Tabs.Components:AddSection("Toggles")

local FeatureEnabled = false

Tabs.Components:AddToggle("ExampleFeature", {
    Title = "Example feature",
    Description = "A basic on/off toggle",
    Default = false,
    Callback = function(Value)
        FeatureEnabled = Value
        print("[AETHER] Example feature:", Value)
        safeNotify("Feature", Value and "Feature enabled." or "Feature disabled.", 2)
    end
})

Tabs.Components:AddToggle("DependentToggle", {
    Title = "Dependent example",
    Description = "Demonstrates a second independent toggle",
    Default = true,
    Callback = function(Value)
        print("[AETHER] Dependent example:", Value)
    end
})

Tabs.Components:AddSection("Slider")

Tabs.Components:AddSlider("VolumeSlider", {
    Title = "Volume",
    Description = "Example slider from 0 to 100",
    Default = 50,
    Min = 0,
    Max = 100,
    Rounding = 0,
    Callback = function(Value)
        print("[AETHER] Slider value:", Value)
    end
})

Tabs.Components:AddSection("Dropdown")

Tabs.Components:AddDropdown("ModeDropdown", {
    Title = "Select mode",
    Description = "Choose one item",
    Values = {"Default", "Performance", "Balanced", "Quality"},
    Multi = false,
    Default = "Default",
    Callback = function(Value)
        print("[AETHER] Selected mode:", Value)
        if StatusParagraph and type(StatusParagraph.SetDesc) == "function" then
            StatusParagraph:SetDesc("Selected mode: " .. tostring(Value))
        end
    end
})

Tabs.Components:AddDropdown("MultiDropdown", {
    Title = "Select multiple items",
    Description = "Multi-select example (if supported by this Fluent build)",
    Values = {"Alpha", "Bravo", "Charlie", "Delta"},
    Multi = true,
    Default = {"Alpha"},
    Callback = function(Values)
        print("[AETHER] Multi selection:", Values)
    end
})

--==============================================================
-- INPUTS TAB
--==============================================================

Tabs.Inputs:AddSection("Text input")

Tabs.Inputs:AddInput("NameInput", {
    Title = "Your text",
    Description = "Enter text and press Enter (or finish editing)",
    Default = "",
    Placeholder = "Type here...",
    Numeric = false,
    Finished = true,
    Callback = function(Value)
        print("[AETHER] Input:", Value)
        safeNotify("Input received", tostring(Value), 3)
    end
})

Tabs.Inputs:AddInput("NumberInput", {
    Title = "Number input",
    Description = "Numeric input example",
    Default = "10",
    Placeholder = "Enter a number",
    Numeric = true,
    Finished = true,
    Callback = function(Value)
        print("[AETHER] Number input:", Value)
    end
})

Tabs.Inputs:AddSection("Keybind")

Tabs.Inputs:AddKeybind("ActionKeybind", {
    Title = "Example keybind",
    Description = "Press the selected key to trigger the callback",
    Mode = "Toggle",
    Default = "RightControl",
    Callback = function(Value)
        print("[AETHER] Keybind state:", Value)
    end
})

Tabs.Inputs:AddSection("Color picker")

Tabs.Inputs:AddColorpicker("AccentColor", {
    Title = "Accent color",
    Description = "Choose an example accent color",
    Default = Color3.fromRGB(190, 35, 65),
    Callback = function(Color)
        print("[AETHER] Selected color:", Color)
    end
})

--==============================================================
-- SETTINGS TAB
--==============================================================

Tabs.Settings:AddSection("Window controls")

Tabs.Settings:AddButton({
    Title = "Minimize at current position",
    Description = "Uses the custom Minimize method if implemented",
    Callback = function()
        callWindowMethod("SetMinimizeTarget", nil)
        callWindowMethod("Minimize")
    end
})

Tabs.Settings:AddButton({
    Title = "Restore window",
    Description = "Show the window again",
    Callback = function()
        callWindowMethod("Restore")
    end
})

Tabs.Settings:AddButton({
    Title = "Toggle window",
    Description = "Switch between minimized and restored states",
    Callback = function()
        callWindowMethod("Toggle")
    end
})

Tabs.Settings:AddButton({
    Title = "Show success notification",
    Callback = function()
        safeNotify("Success", "Example action completed.", 3)
    end
})

Tabs.Settings:AddButton({
    Title = "Show warning notification",
    Callback = function()
        safeNotify("Warning", "This is a sample warning.", 3)
    end
})

Tabs.Settings:AddButton({
    Title = "Show error notification",
    Callback = function()
        safeNotify("Error", "This is a sample error message.", 3)
    end
})

--==============================================================
-- EXTERNAL FLOATING TOGGLE BUTTON
--==============================================================

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "AetherExampleControls"
ScreenGui.ResetOnSpawn = false
ScreenGui.IgnoreGuiInset = true
ScreenGui.Parent = PlayerGui

local ToggleButton = Instance.new("TextButton")
ToggleButton.Name = "AetherToggle"
ToggleButton.AnchorPoint = Vector2.new(0, 0.5)
ToggleButton.Position = UDim2.new(0, 18, 0.5, 0)
ToggleButton.Size = UDim2.fromOffset(52, 52)
ToggleButton.BackgroundColor3 = Color3.fromRGB(105, 20, 38)
ToggleButton.BorderSizePixel = 0
ToggleButton.Text = "B"
ToggleButton.TextColor3 = Color3.fromRGB(255, 255, 255)
ToggleButton.TextSize = 23
ToggleButton.Font = Enum.Font.GothamBold
ToggleButton.Parent = ScreenGui

local ButtonCorner = Instance.new("UICorner")
ButtonCorner.CornerRadius = UDim.new(1, 0)
ButtonCorner.Parent = ToggleButton

local ButtonStroke = Instance.new("UIStroke")
ButtonStroke.Color = Color3.fromRGB(225, 55, 85)
ButtonStroke.Thickness = 1.5
ButtonStroke.Transparency = 0.1
ButtonStroke.Parent = ToggleButton

local ButtonScale = Instance.new("UIScale")
ButtonScale.Scale = 1
ButtonScale.Parent = ToggleButton

ToggleButton.MouseEnter:Connect(function()
    TweenService:Create(
        ButtonScale,
        TweenInfo.new(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
        {Scale = 1.1}
    ):Play()
end)

ToggleButton.MouseLeave:Connect(function()
    TweenService:Create(
        ButtonScale,
        TweenInfo.new(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
        {Scale = 1}
    ):Play()
end)

-- Assign the external button as the fly-to target, if the custom API exists.
callWindowMethod("SetMinimizeTarget", ToggleButton)

ToggleButton.Activated:Connect(function()
    callWindowMethod("Toggle")
end)

--==============================================================
-- ABOUT TAB
--==============================================================

Tabs.About:AddSection("About this example")

Tabs.About:AddParagraph({
    Title = "Fluent Crimson showcase",
    Content = "This is a demonstration file for common Fluent controls. Some optional methods depend on the exact Fluent Crimson source version."
})

Tabs.About:AddParagraph({
    Title = "Keyboard",
    Content = "LeftControl is configured as the window minimize key. The example keybind is configured to RightControl."
})

Tabs.About:AddButton({
    Title = "Print available window methods",
    Description = "Lists common methods that exist on this Window object",
    Callback = function()
        for _, MethodName in ipairs({
            "Minimize",
            "Restore",
            "Toggle",
            "SetMinimizeTarget",
            "AddTab",
            "Destroy"
        }) do
            print(MethodName, type(Window[MethodName]) == "function" and "available" or "not available")
        end
    end
})

--// Optional cleanup helper (call manually if needed)
_G.AetherExampleCleanup = function()
    if ScreenGui then
        ScreenGui:Destroy()
    end

    if Window and type(Window.Destroy) == "function" then
        Window:Destroy()
    end
end

safeNotify("AETHER", "Full example loaded.", 4)
print("[AETHER] Full Fluent Crimson example loaded.")
