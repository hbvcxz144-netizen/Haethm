-- سكربت التدمير التلقائي (ميثم ابن جهنم)
-- 1) هجوم اوتو: ينقلك لاقرب بناية/سيارة ويضغط زر الهجوم بالنيابة عنك
-- 2) تكسير محلي: يفك المباني والسيارات القريبة وتتطاير (يشوفه بس انت)
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")
local GuiService = game:GetService("GuiService")
local LP = Players.LocalPlayer
local VIM
pcall(function() VIM = game:GetService("VirtualInputManager") end)

if getgenv then
if getgenv().MC_DESTROY then pcall(getgenv().MC_DESTROY) end
end
local alive = true
local CFG = {auto = false, brk = false, radius = 300, rate = 0.15}

-- ===== واجهة =====
local gui = Instance.new("ScreenGui")
gui.Name = "MCDestroy"
gui.ResetOnSpawn = false
gui.DisplayOrder = 999
local okp = pcall(function() gui.Parent = (gethui and gethui()) or game:GetService("CoreGui") end)
if not okp or not gui.Parent then gui.Parent = LP:WaitForChild("PlayerGui") end
local panel = Instance.new("Frame")
panel.Size = UDim2.fromOffset(230, 196)
panel.Position = UDim2.new(0, 12, 0.5, -98)
panel.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
panel.BackgroundTransparency = 0.15
panel.BorderSizePixel = 0
panel.Parent = gui
Instance.new("UICorner", panel).CornerRadius = UDim.new(0, 12)
local stroke = Instance.new("UIStroke", panel)
stroke.Color = Color3.fromRGB(255, 80, 40) stroke.Thickness = 2
local function mk(cls, props, parent)
local o = Instance.new(cls)
for k, v in pairs(props) do o[k] = v end
o.Parent = parent or panel
return o
end
local title = mk("TextLabel", {Size = UDim2.new(1, -40, 0, 28), Position = UDim2.fromOffset(8, 2), BackgroundTransparency = 1,
Text = "💥 تدمير اوتو", TextColor3 = Color3.fromRGB(255, 215, 0), Font = Enum.Font.GothamBlack, TextSize = 16, TextXAlignment = Enum.TextXAlignment.Left})
local function btn(text, y, bg)
local b = mk("TextButton", {Size = UDim2.new(1, -16, 0, 32), Position = UDim2.fromOffset(8, y), BackgroundColor3 = bg,
Text = text, TextColor3 = Color3.new(1, 1, 1), Font = Enum.Font.GothamBold, TextSize = 14})
Instance.new("UICorner", b).CornerRadius = UDim.new(0, 8)
return b
end
local bAuto = btn("⚔ هجوم اوتو: مطفي", 32, Color3.fromRGB(70, 40, 40))
local bBrk = btn("🌪 تكسير محلي: مطفي", 68, Color3.fromRGB(70, 40, 40))
local bPick = btn("🎯 زر الهجوم: ؟", 104, Color3.fromRGB(40, 60, 100))
local status = mk("TextLabel", {Size = UDim2.new(1, -16, 0, 44), Position = UDim2.fromOffset(8, 142), BackgroundTransparency = 1,
Text = "جاهز", TextColor3 = Color3.fromRGB(200, 200, 200), Font = Enum.Font.Gotham, TextSize = 12, TextWrapped = true})
local xb = mk("TextButton", {Size = UDim2.fromOffset(28, 24), Position = UDim2.new(1, -34, 0, 4), BackgroundColor3 = Color3.fromRGB(90, 30, 30),
Text = "x", TextColor3 = Color3.new(1, 1, 1), Font = Enum.Font.GothamBold, TextSize = 14})
Instance.new("UICorner", xb).CornerRadius = UDim.new(0, 6)
-- سحب
do
local drag, ds, sp
title.InputBegan:Connect(function(i)
if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
drag, ds, sp = true, i.Position, panel.Position
end
end)
UIS.InputChanged:Connect(function(i)
if drag and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
local d = i.Position - ds
panel.Position = UDim2.new(sp.X.Scale, sp.X.Offset + d.X, sp.Y.Scale, sp.Y.Offset + d.Y)
end
end)
UIS.InputEnded:Connect(function(i)
if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then drag = false end
end)
end

-- ===== الاهداف =====
local targets = {}       -- {p = part}
local black = {}         -- part -> وقت الانتهاء
local hits = {}          -- part -> عدد الضربات
local broken = {}
local function charSet()
local s = {}
for _, p in ipairs(Players:GetPlayers()) do if p.Character then s[#s + 1] = p.Character end end
return s
end
local function isChar(part, chars)
for _, c in ipairs(chars) do if part:IsDescendantOf(c) then return true end end
return false
end
local function refresh()
local chars = charSet()
local list, n = {}, 0
for _, d in ipairs(workspace:GetDescendants()) do
if d:IsA("BasePart") then
local s = d.Size
local mx = math.max(s.X, s.Y, s.Z)
local flatBig = s.Y < 4 and s.X * s.Z > 2500
if mx >= 5 and mx < 500 and not flatBig and d.Transparency < 0.95 and not isChar(d, chars) then
list[#list + 1] = d
end
end
n = n + 1
if n % 600 == 0 then task.wait() end
end
targets = list
end
task.spawn(function()
while alive do
pcall(refresh)
for _ = 1, 40 do if not alive then return end task.wait(0.25) end
end
end)

local function hrp()
local c = LP.Character
return c and c:FindFirstChild("HumanoidRootPart")
end
local function nearest(myPos)
local best, bd = nil, CFG.radius
local now = os.clock()
for _, p in ipairs(targets) do
if p.Parent and not (black[p] and black[p] > now) then
local d = (p.Position - myPos).Magnitude
if d < bd then best, bd = p, d end
end
end
return best, bd
end

-- ===== زر الهجوم =====
local cands, ci = {}, 1
local function visible(o)
local x = o
while x and x ~= game do
if x:IsA("GuiObject") and not x.Visible then return false end
if x:IsA("ScreenGui") and not x.Enabled then return false end
x = x.Parent
end
return true
end
local function scanButtons()
cands = {}
local cam = workspace.CurrentCamera
local vs = cam and cam.ViewportSize or Vector2.new(1280, 720)
local pg = LP:FindFirstChildOfClass("PlayerGui")
if not pg then return end
for _, d in ipairs(pg:GetDescendants()) do
if (d:IsA("ImageButton") or d:IsA("TextButton")) and d:IsDescendantOf(pg) and not d:IsDescendantOf(gui) then
local a, p = d.AbsoluteSize, d.AbsolutePosition
local cx, cy = p.X + a.X / 2, p.Y + a.Y / 2
if a.X >= 45 and a.Y >= 45 and cx > vs.X * 0.55 and cy > vs.Y * 0.3 and visible(d) then
cands[#cands + 1] = d
end
end
end
table.sort(cands, function(x, y) return x.AbsoluteSize.X * x.AbsoluteSize.Y > y.AbsoluteSize.X * y.AbsoluteSize.Y end)
for i = #cands, 7, -1 do cands[i] = nil end
ci = 1
end
local function pickText()
local b = cands[ci]
bPick.Text = b and ("🎯 زر الهجوم: " .. ci .. "/" .. #cands .. " (" .. b.Name:sub(1, 10) .. ")") or "🎯 زر الهجوم: ما لكيت"
end
pcall(scanButtons) pickText()
bPick.MouseButton1Click:Connect(function()
pcall(scanButtons)
ci = (ci % math.max(1, #cands)) + 1
pickText()
local b = cands[ci]
if b then
local o = b.BackgroundTransparency
pcall(function() local s = Instance.new("UIStroke", b) s.Color = Color3.fromRGB(255, 0, 0) s.Thickness = 4 task.delay(1.2, function() s:Destroy() end) end)
end
end)
local function tap(b)
if firesignal then
pcall(firesignal, b.MouseButton1Down)
pcall(firesignal, b.MouseButton1Click)
pcall(firesignal, b.Activated)
pcall(firesignal, b.MouseButton1Up)
end
if VIM then
local inset = GuiService:GetGuiInset()
local a, p = b.AbsoluteSize, b.AbsolutePosition
local x, y = p.X + a.X / 2, p.Y + a.Y / 2 + inset.Y
pcall(function() VIM:SendTouchEvent(7, 0, x, y) end)
pcall(function() VIM:SendTouchEvent(7, 2, x, y) end)
end
end
local function attack()
local c = LP.Character
local tool = c and c:FindFirstChildOfClass("Tool")
if tool then pcall(function() tool:Activate() end) end
local b = cands[ci]
if b and b.Parent then tap(b) end
end

-- ===== حلقة الهجوم اوتو =====
local nHit = 0
task.spawn(function()
while alive do
task.wait(CFG.rate)
if CFG.auto then
local r = hrp()
if r then
local t, d = nearest(r.Position)
if t then
local s = t.Size
local rad = math.max(s.X, s.Z) / 2 + 10
local dir = Vector3.new(r.Position.X - t.Position.X, 0, r.Position.Z - t.Position.Z)
if dir.Magnitude < 1 then dir = Vector3.new(1, 0, 0) end
dir = dir.Unit
local base = t.Position.Y - s.Y / 2
local y = math.clamp(r.Position.Y, base + 3, base + math.min(s.Y, 30))
local stand = Vector3.new(t.Position.X, y, t.Position.Z) + dir * rad
r.CFrame = CFrame.new(stand, Vector3.new(t.Position.X, y, t.Position.Z))
pcall(function() r.AssemblyLinearVelocity = Vector3.zero end)
attack()
nHit = nHit + 1
hits[t] = (hits[t] or 0) + 1
if hits[t] >= 8 then black[t] = os.clock() + 10 hits[t] = 0 end
status.Text = "الهدف: " .. t.Name:sub(1, 14) .. "  |  ضربات: " .. nHit
else
status.Text = "ماكو هدف قريب"
end
end
end
end
end)

-- ===== تكسير محلي =====
task.spawn(function()
while alive do
task.wait(0.25)
if CFG.brk then
local r = hrp()
if r then
local n = 0
for _, p in ipairs(targets) do
if p.Parent and not broken[p] and (p.Position - r.Position).Magnitude < 160 and (p.Position - r.Position).Magnitude > 10 then
broken[p] = true
n = n + 1
pcall(function()
p.Anchored = false
p.CanCollide = true
local dir = (p.Position - r.Position)
dir = (dir.Magnitude > 0) and dir.Unit or Vector3.new(0, 1, 0)
p.AssemblyLinearVelocity = dir * math.random(30, 90) + Vector3.new(0, math.random(20, 70), 0)
p.AssemblyAngularVelocity = Vector3.new(math.random(-8, 8), math.random(-8, 8), math.random(-8, 8))
end)
if n >= 45 then break end
end
end
if n > 0 then status.Text = "تكسير محلي: " .. n .. " قطعة" end
end
end
end
end)

local function setBtn(b, on, label)
b.Text = label .. (on and ": شغال" or ": مطفي")
b.BackgroundColor3 = on and Color3.fromRGB(30, 120, 50) or Color3.fromRGB(70, 40, 40)
end
bAuto.MouseButton1Click:Connect(function()
CFG.auto = not CFG.auto
setBtn(bAuto, CFG.auto, "⚔ هجوم اوتو")
if CFG.auto then pcall(scanButtons) pickText() end
end)
bBrk.MouseButton1Click:Connect(function()
CFG.brk = not CFG.brk
setBtn(bBrk, CFG.brk, "🌪 تكسير محلي")
end)
local function stop()
alive = false
CFG.auto, CFG.brk = false, false
pcall(function() gui:Destroy() end)
end
xb.MouseButton1Click:Connect(stop)
if getgenv then getgenv().MC_DESTROY = stop end
