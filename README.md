# AETHER UI
### Crimson Glass Edition

AETHER is a customizable Roblox UI library featuring a modern Crimson Glass design, smooth animations, and an intuitive component system.

## ✨ Features

- **Crimson Glass Theme** – Dark transparent surfaces with crimson accents.
- **Modern Interface** – Clean layout with rounded corners and subtle gradients.
- **Smooth Animations** – Minimize, restore, and interactive hover effects.
- **Dock-style Effects** – Smooth scaling animations when hovering over UI elements.
- **Responsive Components** – Designed for PC and mobile layouts.
- **Notifications** – Customizable notification messages.
- **Custom Minimize System** – Minimize in place or animate toward an external button.

## 🧩 Components

| Component | Description |
|---|---|
| Window | Main UI container |
| Tab | Navigation between pages |
| Section | Organize UI elements |
| Paragraph | Display information |
| Button | Execute callbacks |
| Toggle | Enable or disable options |
| Slider | Select numeric values |
| Dropdown | Select one or multiple options |
| Input | Enter text or numbers |
| Keybind | Configure keyboard shortcuts |
| Colorpicker | Select custom colors |

## 🎨 Design

- Theme: Crimson
- Style: Liquid Glass
- Primary color: Crimson Red
- Background: Dark Charcoal
- Animation: Smooth Tween Transitions

## 🚀 Quick Start

```lua
local Fluent = loadstring(game:HttpGet(
    "https://raw.githubusercontent.com/Fendezoc/Aether-ui/refs/heads/main/Aether-main.lua"
))()

local Window = Fluent:CreateWindow({
    Title = "AETHER",
    SubTitle = "Crimson Glass",
    Size = UDim2.fromOffset(650, 480),
    Acrylic = true,
    Theme = "Crimson"
})

local Main = Window:AddTab({
    Title = "Main",
    Icon = "house"
})

Main:AddParagraph({
    Title = "Welcome to AETHER",
    Content = "Welcome to the Crimson Glass interface."
})

Main:AddButton({
    Title = "Test Button",
    Callback = function()
        print("AETHER is working!")
    end
})

Main:AddToggle("ExampleToggle", {
    Title = "Example Toggle",
    Default = false,
    Callback = function(Value)
        print("Toggle:", Value)
    end
})
```

## 🪟 Window Controls

The extended window API can provide:

```lua
Window:Minimize()
Window:Restore()
Window:Toggle()
Window:SetMinimizeTarget(ToggleButton)
```

Availability depends on the implementation in the AETHER source.

## 📌 Project Information

- **Project:** AETHER UI
- **Edition:** Crimson Glass
- **Language:** Luau
- **Platform:** Roblox
- **UI Framework:** Fluent-based

---

* AETHER — A modern interface with a crimson identity.*
