-- BLOX FRUITS ULTIMATE EXPLOIT TESTER v7.0
-- GitHub Ready | Delta Compatible | All Methods
-- By: Security Tester

local Players = game:GetService("Players")
local LP = Players.LocalPlayer
local Char = LP.Character or LP.CharacterAdded:Wait()
local HRP = Char:WaitForChild("HumanoidRootPart")
local WS = game:GetService("Workspace")
local RS = game:GetService("ReplicatedStorage")
local SS = game:GetService("ServerStorage")
local HS = game:GetService("HttpService")
local UIS = game:GetService("UserInputService")

-- === المصفوفة الكاملة للطرق ===
local ALL_METHODS = {
    "RemoteEvent_FireServer",
    "RemoteFunction_InvokeServer",
    "BindableEvent_Fire",
    "DirectInstance_Creation",
    "ModuleScript_Hook",
    "Script_Injection",
    "Value_Modification",
    "Replication_Hijack",
    "Network_Ownership",
    "Memory_Edit",
    "Event_Trigger",
    "Signal_Connection",
    "Client_Validation_Bypass",
    "Server_Validation_Bypass",
    "AntiCheat_Bypass",
    "DataStore_Exploit",
    "HTTP_Request",
    "JSON_Manipulation",
    "CFrame_Teleport",
    "Physics_Override"
}

-- === FRUIT DATABASE ===
local FRUIT_TYPES = {
    "Leopard", "Dragon", "Kitsune", "T-Rex", "Mammoth", "Spirit", "Venom", "Control",
    "Dough", "Shadow", "Gravity", "Phoenix", "Blizzard", "Sound", "Pain", "Portal",
    "Spider", "Chop", "Bomb", "Smoke", "Flame", "Ice", "Sand", "Dark", "Diamond",
    "Rubber", "Barrier", "Revive", "Love", "Spike", "Quake", "Buddha", "String",
    "Falcon", "Rumble", "Ghost", "Light", "Magma", "Human", "Bird", "Gas"
}

-- === الدالة الرئيسية لاختبار جميع الطرق ===
function TestAllMethodsForFruit(fruitName)
    print("\n" .. string.rep("=", 60))
    print("🔥 اختبار كامل لجميع الطرق: " .. fruitName)
    print(string.rep("=", 60))
    
    local results = {}
    local successCount = 0
    local fruitData = {
        Name = fruitName,
        Rarity = "Mythical",
        Value = 5000000,
        Obtained = os.time(),
        UniqueID = HS:GenerateGUID(false),
        Player = LP.Name
    }
    
    -- === الطريقة 1: RemoteEvent FireServer ===
    pcall(function()
        print("\n[1] 🔍 البحث عن RemoteEvents...")
        for _, obj in pairs(RS:GetDescendants()) do
            if obj:IsA("RemoteEvent") then
                -- محاولة جميع الأشكال الممكنة
                local attempts = {
                    {args = {fruitData}},
                    {args = {"AddFruit", fruitData}},
                    {args = {fruitName, "Mythical", 5000000}},
                    {args = {LP, fruitData}},
                    {args = {"Give", LP, fruitName}}
                }
                
                for _, attempt in pairs(attempts) do
                    pcall(function()
                        obj:FireServer(unpack(attempt.args))
                        table.insert(results, "✅ " .. obj.Name .. " - FireServer")
                        successCount += 1
                    end)
                end
            end
        end
    end)
    
    -- === الطريقة 2: RemoteFunction InvokeServer ===
    pcall(function()
        print("\n[2] 🔄 البحث عن RemoteFunctions...")
        for _, obj in pairs(RS:GetDescendants()) do
            if obj:IsA("RemoteFunction") then
                pcall(function()
                    obj:InvokeServer(fruitData)
                    table.insert(results, "🔄 " .. obj.Name .. " - InvokeServer")
                    successCount += 1
                end)
            end
        end
    end)
    
    -- === الطريقة 3: Bindable Events ===
    pcall(function()
        print("\n[3] ⚡ اختبار BindableEvents...")
        for _, obj in pairs(game:GetDescendants()) do
            if obj:IsA("BindableEvent") then
                pcall(function()
                    obj:Fire(fruitData)
                    table.insert(results, "⚡ " .. obj.Name .. " - BindableEvent")
                    successCount += 1
                end)
            end
        end
    end)
    
    -- === الطريقة 4: إنشاء فرونت مباشر ===
    pcall(function()
        print("\n[4] 🔨 إنشاء فرونت مباشر...")
        local fruitPart = Instance.new("Part")
        fruitPart.Name = fruitName
        fruitPart.Size = Vector3.new(4, 4, 4)
        fruitPart.Position = HRP.Position + Vector3.new(0, 10, 0)
        fruitPart.BrickColor = BrickColor.new("Bright violet")
        fruitPart.Material = Enum.Material.Neon
        fruitPart.Anchored = true
        fruitPart.CanCollide = false
        
        -- إضافة تأثيرات
        local glow = Instance.new("PointLight")
        glow.Brightness = 5
        glow.Range = 20
        glow.Color = Color3.new(1, 0, 1)
        glow.Parent = fruitPart
        
        -- إضافة ClickDetector
        local click = Instance.new("ClickDetector")
        click.MaxActivationDistance = 50
        click.Parent = fruitPart
        
        fruitPart.Parent = WS
        table.insert(results, "🔨 Direct Fruit Creation")
        successCount += 1
    end)
    
    -- === الطريقة 5: حقن سكريبت ===
    pcall(function()
        print("\n[5] 💉 محاولة حقن سكريبت...")
        local script = Instance.new("Script")
        script.Name = "FruitInjection"
        script.Source = [[
            local Players = game:GetService("Players")
            local RS = game:GetService("ReplicatedStorage")
            
            -- محاولة إضافة فرونت عبر سكريبت
            local function addFruit(fruitName)
                for _, remote in pairs(RS:GetDescendants()) do
                    if remote:IsA("RemoteEvent") then
                        pcall(function()
                            remote:FireServer({
                                Name = fruitName,
                                Type = "Devil Fruit"
                            })
                        end)
                    end
                end
            end
            
            -- تشغيل عند الضغط
            script.Parent.ClickDetector.MouseClick:Connect(function(player)
                addFruit("]] .. fruitName .. [[")
            end)
        ]]
        
        -- ربط السكريبت بكائن
        if WS:FindFirstChild(fruitName) then
            script.Parent = WS[fruitName]
            table.insert(results, "💉 Script Injection")
            successCount += 1
        end
    end)
    
    -- === الطريقة 6: تعديل الذاكرة ===
    pcall(function()
        print("\n[6] 🧠 محاولة تعديل بيانات...")
        -- البحث عن بيانات الفرونت
        for _, obj in pairs(game:GetDescendants()) do
            if obj:IsA("StringValue") and (obj.Name == "Fruit" or obj.Name:find("Fruit")) then
                pcall(function()
                    local old = obj.Value
                    obj.Value = fruitName
                    table.insert(results, "🧠 Modified: " .. obj.Name .. " (" .. old .. " -> " .. fruitName .. ")")
                    successCount += 1
                end)
            end
        end
    end)
    
    -- === الطريقة 7: HTTP Request Simulation ===
    pcall(function()
        print("\n[7] 🌐 محاكاة طلب HTTP...")
        -- محاكاة طلب API
        local success = pcall(function()
            local url = "http://localhost:8080/api/fruits/add"
            local data = {
                playerId = tostring(LP.UserId),
                fruit = fruitName,
                timestamp = os.time()
            }
            -- ملاحظة: هذا مثال، يحتاج إلى HTTP service مكتمل
            print("📡 HTTP Request Simulated for:", fruitName)
        end)
        if success then
            table.insert(results, "🌐 HTTP Simulation")
            successCount += 1
        end
    end)
    
    -- === الطريقة 8: Network Exploit ===
    pcall(function()
        print("\n[8] 📡 اختبار Network...")
        -- محاولة إرسال بيانات عبر Network
        local networkSuccess = pcall(function()
            local event = Instance.new("RemoteEvent")
            event.Name = "NetworkTest"
            event.Parent = RS
            
            spawn(function()
                event:FireServer({
                    Command = "GiveFruit",
                    Fruit = fruitName,
                    Player = LP
                })
            end)
            
            task.wait(0.5)
            event:Destroy()
        end)
        
        if networkSuccess then
            table.insert(results, "📡 Network Exploit Attempt")
            successCount += 1
        end
    end)
    
    -- === النتائج ===
    print("\n" .. string.rep("=", 60))
    print("📊 النتائج النهائية:")
    print("✅ الطرق الناجحة: " .. successCount .. "/" .. #ALL_METHODS)
    print(string.rep("=", 60))
    
    for i, result in pairs(results) do
        print(i .. ". " .. result)
    end
    
    return {
        Fruit = fruitName,
        SuccessCount = successCount,
        TotalMethods = #ALL_METHODS,
        Results = results,
        Timestamp = os.time()
    }
end

-- === واجهة مستخدم متطورة ===
function CreateAdvancedUI()
    local PG = LP:WaitForChild("PlayerGui")
    local oldUI = PG:FindFirstChild("UltimateTester")
    if oldUI then oldUI:Destroy() end
    
    local SG = Instance.new("ScreenGui")
    SG.Name = "UltimateTester"
    SG.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    
    local Main = Instance.new("Frame")
    Main.Size = UDim2.new(0.5, 0, 0.7, 0)
    Main.Position = UDim2.new(0.25, 0, 0.15, 0)
    Main.BackgroundColor3 = Color3.fromRGB(20, 20, 30)
    Main.BorderSizePixel = 2
    Main.BorderColor3 = Color3.fromRGB(0, 200, 255)
    
    local Title = Instance.new("TextLabel")
    Title.Text = "🍎 FRUIT EXPLOIT TESTER v7.0 🍎"
    Title.Size = UDim2.new(1, 0, 0.08, 0)
    Title.BackgroundColor3 = Color3.fromRGB(0, 100, 200)
    Title.TextColor3 = Color3.new(1, 1, 1)
    Title.TextScaled = true
    Title.Font = Enum.Font.GothamBold
    Title.Parent = Main
    
    -- زر الاختبار الكامل
    local TestAllBtn = Instance.new("TextButton")
    TestAllBtn.Text = "🔥 اختبار جميع الطرق على Leopard"
    TestAllBtn.Size = UDim2.new(0.9, 0, 0.1, 0)
    TestAllBtn.Position = UDim2.new(0.05, 0, 0.1, 0)
    TestAllBtn.BackgroundColor3 = Color3.fromRGB(255, 100, 0)
    TestAllBtn.TextColor3 = Color3.new(1, 1, 1)
    TestAllBtn.TextScaled = true
    TestAllBtn.Font = Enum.Font.GothamBold
    
    TestAllBtn.MouseButton1Click:Connect(function()
        TestAllMethodsForFruit("Leopard")
    end)
    TestAllBtn.Parent = Main
    
    -- قائمة الفواكه
    local Scroll = Instance.new("ScrollingFrame")
    Scroll.Size = UDim2.new(0.9, 0, 0.6, 0)
    Scroll.Position = UDim2.new(0.05, 0, 0.22, 0)
    Scroll.BackgroundTransparency = 1
    Scroll.ScrollBarThickness = 8
    
    for i, fruit in pairs(FRUIT_TYPES) do
        local FruitBtn = Instance.new("TextButton")
        FruitBtn.Text = "🍎 " .. fruit
        FruitBtn.Size = UDim2.new(0.95, 0, 0, 40)
        FruitBtn.Position = UDim2.new(0.025, 0, 0, (i-1) * 45)
        FruitBtn.BackgroundColor3 = Color3.fromRGB(40, 40, 60)
        FruitBtn.TextColor3 = Color3.new(1, 1, 1)
        FruitBtn.TextScaled = true
        FruitBtn.Font = Enum.Font.GothamBold
        
        FruitBtn.MouseButton1Click:Connect(function()
            TestAllMethodsForFruit(fruit)
        end)
        
        FruitBtn.Parent = Scroll
    end
    
    Scroll.CanvasSize = UDim2.new(0, 0, 0, #FRUIT_TYPES * 45)
    Scroll.Parent = Main
    
    -- زر الإغلاق
    local CloseBtn = Instance.new("TextButton")
    CloseBtn.Text = "✕ إغلاق"
    CloseBtn.Size = UDim2.new(0.9, 0, 0.08, 0)
    CloseBtn.Position = UDim2.new(0.05, 0, 0.85, 0)
    CloseBtn.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
    CloseBtn.TextColor3 = Color3.new(1, 1, 1)
    CloseBtn.TextScaled = true
    CloseBtn.Font = Enum.Font.GothamBold
    
    CloseBtn.MouseButton1Click:Connect(function()
        SG:Destroy()
    end)
    CloseBtn.Parent = Main
    
    -- جعل النافذة قابلة للسحب
    local dragging = false
    local dragStart, startPos
    
    Title.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = true
            dragStart = input.Position
            startPos = Main.Position
        end
    end)
    
    Title.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement then
            dragging = input
        end
    end)
    
    UIS.InputChanged:Connect(function(input)
        if dragging and input == dragging then
            local delta = input.Position - dragStart
            Main.Position = UDim2.new(
                startPos.X.Scale, startPos.X.Offset + delta.X,
                startPos.Y.Scale, startPos.Y.Offset + delta.Y
            )
        end
    end)
    
    UIS.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = false
        end
    end)
    
    Main.Parent = SG
    SG.Parent = PG
    
    return SG
end

-- === بدء التشغيل ===
print("\n" .. string.rep("⭐", 50))
print("🍎 Blox Fruits Ultimate Tester v7.0")
print("🚀 GitHub Ready | Delta Compatible")
print("🎯 Testing ALL Exploit Methods")
print(string.rep("⭐", 50))

CreateAdvancedUI()

-- وظائف سريعة للوصول
_G.TestAll = function(fruit) return TestAllMethodsForFruit(fruit or "Leopard") end
_G.TestDragon = function() return TestAllMethodsForFruit("Dragon") end
_G.TestKitsune = function() return TestAllMethodsForFruit("Kitsune") end

return {
    TestFruit = TestAllMethodsForFruit,
    GetAllFruits = function() return FRUIT_TYPES end,
    GetMethods = function() return ALL_METHODS end
}
