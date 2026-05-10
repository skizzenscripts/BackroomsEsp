local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Camera = workspace.CurrentCamera

local LocalPlayer = Players.LocalPlayer

local TARGET_ITEMS = {
    ["Abyssaloco"] = true,
    ["Flipa Sandala"] = true,
    ["Rubrikiko"] = true,
    ["Glaciator"] = true,
    ["Money Money Puggy"] = true
}

local ESP_COLOR = Color3.fromRGB(255, 50, 50)
local TEXT_COLOR = Color3.fromRGB(255, 255, 255)
local ESP_THICKNESS = 2

local highlights = {}

local function createHighlight(part, name)
    local highlight = Instance.new("Highlight")
    highlight.FillColor = ESP_COLOR
    highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
    highlight.FillTransparency = 0.5
    highlight.OutlineTransparency = 0
    highlight.Adornee = part
    highlight.Parent = part

    local billboard = Instance.new("BillboardGui")
    billboard.AlwaysOnTop = true
    billboard.Size = UDim2.new(0, 150, 0, 40)
    billboard.StudsOffset = Vector3.new(0, 3, 0)
    billboard.Adornee = part
    billboard.Parent = part

    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, 0, 1, 0)
    label.BackgroundTransparency = 1
    label.Text = name
    label.TextColor3 = TEXT_COLOR
    label.TextStrokeTransparency = 0
    label.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
    label.TextScaled = true
    label.Font = Enum.Font.GothamBold
    label.Parent = billboard

    return { highlight = highlight, billboard = billboard }
end

local function removeHighlight(part)
    if highlights[part] then
        highlights[part].highlight:Destroy()
        highlights[part].billboard:Destroy()
        highlights[part] = nil
    end
end

local function scanWorkspace()
    for _, obj in ipairs(workspace:GetDescendants()) do
        if obj:IsA("BasePart") or obj:IsA("Model") then
            local name = obj.Name
            if TARGET_ITEMS[name] then
                local part = obj:IsA("Model") and (obj.PrimaryPart or obj:FindFirstChildWhichIsA("BasePart")) or obj
                if part and not highlights[part] then
                    highlights[part] = createHighlight(part, name)
                end
            end
        end
    end
end

workspace.DescendantRemoving:Connect(function(obj)
    if highlights[obj] then
        removeHighlight(obj)
    end
end)

scanWorkspace()

task.spawn(function()
    while true do
        task.wait(2)
        scanWorkspace()
    end
end)
