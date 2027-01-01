local UN = UDim2.new
local CR = Color3.fromRGB
local UO = UDim2.fromOffset
local IN = Instance.new
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local SoundService = game:GetService("SoundService")
local HttpService = game:GetService("HttpService")
local LP = Players.LocalPlayer
local CLEAR_EVERY = 60
local PING_EVERY = 10
local ACTIVE_TIMEOUT = 28
local MAX_BYTES = 44
local FIREBASE_URL = "https://tofan-921b2-default-rtdb.firebaseio.com"
local ASSETS_URL = "https://raw.githubusercontent.com/hbvcxz144-netizen/Haethm/main/Metham_intro8a_pack.txt"
local STICKERS_URL = "https://raw.githubusercontent.com/hbvcxz144-netizen/Haethm/main/Metham_stickers2.txt"
local SONGS = {
{"علي تحني~مصري", 124123680327164},
{"سب~وكر العصفور", 94943308357738},
{"انشوده", 8093760774721},
{"مدري", 129025981942810},
{"فونك روسي", 114339730158889},
{"مدري ", 112632165384502},
{"انشوده ", 128146983730820},
{"اغنيه عراقيه ردح", 99988554071618},
}
local WHITE = Color3.new(1, 1, 1)
local BLACK = Color3.new(0, 0, 0)
local function getParent()
local ok, ui = pcall(function() return gethui and gethui() end)
if ok and ui then return ui end
local ok2, core = pcall(function() return game:GetService("CoreGui") end)
if ok2 and core then return core end
return LP:WaitForChild("PlayerGui")
end
local old = getParent():FindFirstChild("MethamGui")
if old then old:Destroy() end
local gui = IN("ScreenGui")
gui.Name = "MethamGui"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.DisplayOrder = 999999
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.Parent = getParent()
local function corner(o, r)
local c = IN("UICorner")
c.CornerRadius = UDim.new(0, r or 8)
c.Parent = o
return c
end
local function label(parent, text, size, color, bold)
local l = IN("TextLabel")
l.BackgroundTransparency = 1
l.Text = text
l.TextSize = size or 14
l.TextColor3 = color or WHITE
l.Font = bold and Enum.Font.GothamBold or Enum.Font.Gotham
l.TextWrapped = true
l.Parent = parent
return l
end
local animated = {}
local function animate(parent, seq, speed)
local g = IN("UIGradient")
g.Color = seq
g.Parent = parent
table.insert(animated, {g = g, speed = speed or 90})
return g
end
local SEQ_BW = ColorSequence.new({
ColorSequenceKeypoint.new(0, CR(255, 255, 255)),
ColorSequenceKeypoint.new(0.25, CR(30, 30, 30)),
ColorSequenceKeypoint.new(0.5, CR(255, 255, 255)),
ColorSequenceKeypoint.new(0.75, CR(30, 30, 30)),
ColorSequenceKeypoint.new(1, CR(255, 255, 255)),
})
local SEQ_TEXT = SEQ_BW
local colorsOn = true
local eyeOn = false
local eyeFrame
local hb = RunService.Heartbeat:Connect(function(dt)
if not colorsOn then return end
for _, a in ipairs(animated) do
if a.g.Parent then
a.g.Rotation = (a.g.Rotation + a.speed * dt) % 360
end
end
end)
local loading = IN("Frame")
loading.Size = UDim2.fromScale(1, 1)
loading.BackgroundColor3 = BLACK
loading.BorderSizePixel = 0
loading.ZIndex = 100
loading.Parent = gui
local skipped = false
local skipBtn = IN("TextButton")
skipBtn.AnchorPoint = Vector2.new(1, 1)
skipBtn.Position = UN(1, -14, 1, -14)
skipBtn.Size = UO(70, 30)
skipBtn.BackgroundColor3 = BLACK
skipBtn.BackgroundTransparency = 0.3
skipBtn.Text = "تخطي"
skipBtn.TextSize = 14
skipBtn.Font = Enum.Font.GothamBold
skipBtn.TextColor3 = WHITE
skipBtn.ZIndex = 110
skipBtn.Parent = loading
corner(skipBtn, 8)
local skipStroke = IN("UIStroke")
skipStroke.Color = WHITE
skipStroke.Thickness = 1
skipStroke.Parent = skipBtn
skipBtn.MouseButton1Click:Connect(function() skipped = true end)
local FRAMES, FPS = 300, 15
local gca = getcustomasset or get_custom_asset or getsynasset
local DBG = {}
local function httpTry(url, tries)
local lastErr = "?"
for i = 1, tries or 3 do
local ok, t = pcall(function() return game:HttpGet(url) end)
if ok and type(t) == "string" and #t > 1000 then return t end
lastErr = ok and ("حجم " .. tostring(type(t) == "string" and #t or type(t))) or tostring(t)
if i < (tries or 3) then task.wait(2) end
end
return nil, lastErr
end
local function b64decode(s)
local map = {}
local alphabet = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
for i = 1, #alphabet do map[alphabet:byte(i)] = i - 1 end
local out, buf = {}, {}
for i = 1, #s - 3, 4 do
local a, b, c, d = s:byte(i, i + 3)
local v = map[a] * 262144 + map[b] * 4096 + (map[c] or 0) * 64 + (map[d] or 0)
buf[#buf + 1] = string.char(math.floor(v / 65536), math.floor(v / 256) % 256, v % 256)
if #buf >= 4000 then out[#out + 1] = table.concat(buf) buf = {} end
if i % 80000 == 1 then task.wait() end
end
out[#out + 1] = table.concat(buf)
local res = table.concat(out)
local pad = s:sub(-2) == "==" and 2 or (s:sub(-1) == "=" and 1 or 0)
return res:sub(1, #res - pad)
end
pcall(function()
DBG.fast = (crypt and crypt.base64decode) or (crypt and crypt.base64 and crypt.base64.decode) or base64_decode or base64decode
or (syn and syn.crypt and syn.crypt.base64 and syn.crypt.base64.decode)
end)
DBG.b64 = function(s)
if DBG.fast then
local ok, r = pcall(DBG.fast, s)
if ok and type(r) == "string" and #r >= #s * 0.7 then return r end
end
return b64decode(s)
end
local MID_FILES = {}
for i = 1, FRAMES do MID_FILES[#MID_FILES + 1] = string.format("mc8_f_%03d.jpg", i) end
MID_FILES[#MID_FILES + 1] = "mc8_intro.ogg"
local function exists(n)
local ok, e = pcall(isfile, n)
return ok and e
end
local function allExist(names)
for _, n in ipairs(names) do
if not exists(n) then return false end
end
return true
end
local function playIntro()
local lack = {}
if not isfile then lack[#lack + 1] = "isfile" end
if not writefile then lack[#lack + 1] = "writefile" end
if not gca then lack[#lack + 1] = "getcustomasset" end
if #lack > 0 then return false, "المنفذ ما يدعم: " .. table.concat(lack, " , ") end
local framePat, audioName = "mc8_f_%03d.jpg", "mc8_intro.ogg"
if ASSETS_URL ~= "" and writefile and not allExist(MID_FILES) then
local st = label(loading, "جاري تحميل المقدمة (أول مرة بس)...", 16, WHITE, true)
st.AnchorPoint = Vector2.new(0.5, 0.5)
st.Position = UDim2.fromScale(0.5, 0.5)
st.Size = UO(420, 30)
st.ZIndex = 101
local urls = {ASSETS_URL, "https://raw.githubusercontent.com/hbvcxz144-netizen/Haethm/main/Metham_intro8b_pack.txt"}
for ui, url in ipairs(urls) do
if skipped then break end
st.Text = "جاري تحميل المقدمة (اول مرة بس) - الجزء " .. ui .. "/" .. #urls
local txt, derr = httpTry(url, 3)
if not txt then DBG[#DBG + 1] = "المقدمة " .. ui .. ": " .. tostring(derr) end
if txt and #txt > 1000 then
local total = 0
for _ in txt:gmatch("[^\r\n]+") do total = total + 1 end
local n = 0
for line in txt:gmatch("[^\r\n]+") do
if skipped then break end
local name, b = line:match("^([%w_%.]+)|([%w%+/=]+)$")
if name and not exists(name) then pcall(function() writefile(name, DBG.b64(b)) end) end
n = n + 1
if n % 3 == 0 then
st.Text = "جاري تحميل المقدمة (اول مرة بس) - الجزء " .. ui .. "/" .. #urls .. "  " .. n .. "/" .. total
task.wait()
end
end
end
end
st:Destroy()
end
if not (exists(string.format(framePat, 1)) and exists(string.format(framePat, FRAMES)) and exists(audioName)) then
return false, "ملفات المقدمة ناقصة، حط رابط ASSETS_URL"
end
local holder, snd
local ok, perr = pcall(function()
holder = IN("Frame")
holder.AnchorPoint = Vector2.new(0.5, 0.5)
holder.Position = UDim2.fromScale(0.5, 0.5)
holder.Size = UDim2.fromScale(1, 1)
holder.BackgroundTransparency = 1
holder.ZIndex = 101
local ar = IN("UIAspectRatioConstraint")
ar.AspectRatio = 704 / 396
ar.AspectType = Enum.AspectType.FitWithinMaxSize
ar.DominantAxis = Enum.DominantAxis.Height
ar.Parent = holder
holder.Parent = loading
local labels = {}
local AHEAD = 36
local function mk(i)
if i > FRAMES or labels[i] then return end
local l = IN("ImageLabel")
l.BackgroundTransparency = 1
l.BorderSizePixel = 0
l.Size = UDim2.fromScale(1, 1)
l.ImageTransparency = 0
l.ZIndex = FRAMES - i + 1
l.Image = gca(string.format(framePat, i))
l.Parent = holder
labels[i] = l
end
for i = 1, AHEAD do mk(i) end
snd = IN("Sound")
snd.Name = "MethamIntroSound"
snd.SoundId = gca(audioName)
snd.Volume = 1
snd.Parent = gui
local t = os.clock()
while os.clock() - t < 8 and not skipped do
if labels[1].IsLoaded and labels[AHEAD].IsLoaded and snd.IsLoaded then break end
task.wait(0.1)
end
if not labels[1].IsLoaded then
warn("[ميثم] IsLoaded=false للصور، نكمل على أي حال")
end
snd:Play()
local t0 = os.clock()
local cur = 1
while not skipped do
local el = os.clock() - t0
local idx = math.floor(el * FPS) + 1
if idx > FRAMES then break end
local left = FRAMES / FPS - el
if left < 0.6 then snd.Volume = math.max(left / 0.6, 0) end
if idx ~= cur then
for k = cur, idx - 1 do
if labels[k] then labels[k].ZIndex = 0 end
if labels[k - 3] then labels[k - 3]:Destroy() labels[k - 3] = nil end
end
cur = idx
end
for k = idx, math.min(idx + AHEAD, FRAMES) do mk(k) end
RunService.Heartbeat:Wait()
end
pcall(function() snd:Stop() end)
end)
if snd then pcall(function() snd:Destroy() end) end
if holder then pcall(function() holder:Destroy() end) end
return ok, perr
end
local introOk, introErr = playIntro()
if not introOk and not skipped then
warn("[ميثم] " .. tostring(introErr))
local lt = label(loading, "يتم تحميل سكربت ميثم ابن جهنم...", 26, WHITE, true)
lt.AnchorPoint = Vector2.new(0.5, 0.5)
lt.Position = UDim2.fromScale(0.5, 0.45)
lt.Size = UO(380, 50)
lt.ZIndex = 101
animate(lt, SEQ_TEXT, 120)
local barBg = IN("Frame")
barBg.AnchorPoint = Vector2.new(0.5, 0.5)
barBg.Position = UDim2.fromScale(0.5, 0.55)
barBg.Size = UO(280, 6)
barBg.BackgroundColor3 = CR(40, 40, 40)
barBg.BorderSizePixel = 0
barBg.ZIndex = 101
barBg.Parent = loading
corner(barBg, 3)
local bar = IN("Frame")
bar.Size = UDim2.fromScale(0, 1)
bar.BackgroundColor3 = WHITE
bar.BorderSizePixel = 0
bar.ZIndex = 102
bar.Parent = barBg
corner(bar, 3)
animate(bar, SEQ_BW, 200)
local missing = string.find(tostring(introErr), "ناقصة", 1, true) ~= nil
if not missing then
local why = label(loading, "سبب فشل الفيديو: " .. tostring(introErr), 13, CR(255, 120, 120))
why.AnchorPoint = Vector2.new(0.5, 0)
why.Position = UDim2.fromScale(0.5, 0.65)
why.Size = UN(0.9, 0, 0, 60)
why.ZIndex = 101
end
TweenService:Create(bar, TweenInfo.new(3, Enum.EasingStyle.Quad), {Size = UDim2.fromScale(1, 1)}):Play()
task.wait(missing and 3.2 or 7)
end
local UI_URL = "https://raw.githubusercontent.com/hbvcxz144-netizen/Haethm/main/Metham_ui_pack.txt"
local function goodFile(n)
if not exists(n) then return false end
local ok, d = pcall(readfile, n)
return ok and type(d) == "string" and #d > 1000
end
if writefile and isfile and not (goodFile("mc_bg.jpg") and goodFile("mc_btn.jpg")) then
pcall(function()
local txt, uerr = httpTry(UI_URL, 3)
if not txt then DBG[#DBG + 1] = "الخلفية: " .. tostring(uerr) txt = "" end
for line in txt:gmatch("[^\r\n]+") do
local name, b = line:match("^([%w_%.]+)|([%w%+/=]+)$")
if name then pcall(writefile, name, b64decode(b)) end
end
end)
end
local function uiAsset(n)
if gca and exists(n) then
local ok, a = pcall(gca, n)
if ok then return a end
end
return nil
end
local BG_IMG, BTN_IMG = uiAsset("mc_bg.jpg"), uiAsset("mc_btn.jpg")
local main = IN("Frame")
main.Name = "Main"
main.Size = UO(560, 340)
main.Position = UN(0.5, -280, 0.5, -170)
main.BackgroundColor3 = CR(0, 0, 0)
main.BorderSizePixel = 0
main.Visible = false
main.Parent = gui
corner(main, 12)
if BG_IMG then
local bgImg = IN("ImageLabel")
bgImg.Name = "Bg"
bgImg.Size = UDim2.fromScale(1, 1)
bgImg.BackgroundTransparency = 1
bgImg.Image = BG_IMG
bgImg.ScaleType = Enum.ScaleType.Crop
bgImg.ImageTransparency = 0.5
bgImg.ZIndex = 0
bgImg.Parent = main
corner(bgImg, 12)
end
local stroke = IN("UIStroke")
stroke.Color = WHITE
stroke.Thickness = 2
stroke.Parent = main
animate(stroke, SEQ_BW, 120)
local top = IN("Frame")
top.Size = UN(1, 0, 0, 44)
top.BackgroundColor3 = CR(0, 0, 0)
top.BorderSizePixel = 0
top.Parent = main
corner(top, 12)
local title = label(top, "سكربت شات ميثم ابن جهنم", 18, WHITE, true)
title.Size = UN(1, -110, 0, 24)
title.Position = UO(10, 2)
animate(title, SEQ_TEXT, 100)
local sub = label(top, "تم تطويره من قبل ميثم ابن جهنم", 11, CR(170, 170, 170))
sub.Size = UN(1, -110, 0, 16)
sub.Position = UO(10, 25)
local function topBtn(text, xOff, bg, fg)
local b = IN("TextButton")
b.Size = UO(30, 30)
b.Position = UN(1, xOff, 0, 7)
b.BackgroundColor3 = bg
b.Text = text
b.TextSize = 18
b.Font = Enum.Font.GothamBold
b.TextColor3 = fg
b.Parent = top
corner(b, 8)
return b
end
local closeBtn = topBtn("✕", -38, BLACK, WHITE)
if BTN_IMG then
closeBtn.Text = ""
local ci = IN("ImageLabel")
ci.Size = UDim2.fromScale(1, 1)
ci.BackgroundTransparency = 1
ci.Image = BTN_IMG
ci.ScaleType = Enum.ScaleType.Crop
ci.ZIndex = 2
ci.Parent = closeBtn
corner(ci, 8)
local cx = label(closeBtn, "✕", 18, WHITE, true)
cx.Size = UDim2.fromScale(1, 1)
cx.ZIndex = 3
local cxs = IN("UIStroke")
cxs.Color = BLACK
cxs.Thickness = 2
cxs.Parent = cx
end
animate(closeBtn, SEQ_BW, 150)
local hideBtn = topBtn("-", -74, CR(50, 50, 50), WHITE)
local eyeBtn = topBtn("👁", -110, CR(50, 50, 50), WHITE)
eyeBtn.TextSize = 16
eyeBtn.Visible = false
eyeBtn.MouseButton1Click:Connect(function()
eyeOn = not eyeOn
if eyeFrame then eyeFrame.Visible = eyeOn end
eyeBtn.Text = eyeOn and "👁" or "🙈"
eyeBtn.BackgroundColor3 = eyeOn and CR(50, 50, 50) or CR(120, 120, 120)
end)
title.Size = UN(1, -150, 0, 24)
sub.Size = UN(1, -150, 0, 16)
local fab = IN("TextButton")
fab.Size = UO(BTN_IMG and 60 or 80, BTN_IMG and 60 or 38)
fab.Position = UN(0, 12, 0.5, -30)
fab.BackgroundColor3 = BLACK
fab.Text = "ميثم"
fab.TextSize = 18
fab.Font = Enum.Font.GothamBold
fab.TextColor3 = WHITE
fab.Visible = false
fab.Parent = gui
corner(fab, BTN_IMG and 30 or 10)
local UR = {n = 0}
do
local bd = IN("TextLabel")
bd.Size = UO(24, 24)
bd.Position = UN(1, -16, 0, -8)
bd.BackgroundColor3 = CR(220, 30, 40)
bd.TextColor3 = WHITE
bd.Font = Enum.Font.GothamBold
bd.TextSize = 13
bd.Text = "0"
bd.Visible = false
bd.ZIndex = 50
bd.Parent = fab
corner(bd, 12)
UR.bd = bd
function UR.upd()
UR.bd.Visible = UR.n > 0
UR.bd.Text = (UR.n > 99) and "99+" or tostring(UR.n)
end
main:GetPropertyChangedSignal("Visible"):Connect(function()
if main.Visible then UR.n = 0 UR.upd() end
end)
end
if BTN_IMG then
fab.Text = ""
local fi = IN("ImageLabel")
fi.Size = UDim2.fromScale(1, 1)
fi.BackgroundTransparency = 1
fi.Image = BTN_IMG
fi.ScaleType = Enum.ScaleType.Crop
fi.ZIndex = 2
fi.Parent = fab
corner(fi, 30)
end
local fabStroke = IN("UIStroke")
fabStroke.Color = WHITE
fabStroke.Thickness = 2
fabStroke.Parent = fab
animate(fabStroke, SEQ_BW, 120)
hideBtn.MouseButton1Click:Connect(function() main.Visible = false fab.Visible = true end)
do
local uis = game:GetService("UserInputService")
local lockB = IN("TextButton")
lockB.Size = UO(24, 24)
lockB.Position = UN(1, -16, 0, -8)
lockB.BackgroundColor3 = BLACK
lockB.Text = "🔓"
lockB.TextSize = 12
lockB.Font = Enum.Font.GothamBold
lockB.TextColor3 = WHITE
lockB.ZIndex = 20
lockB.Parent = fab
corner(lockB, 12)
local ls = IN("UIStroke")
ls.Color = Color3.fromRGB(255, 215, 0)
ls.Thickness = 1.5
ls.Parent = lockB
local locked, drag, dragged, startM, startP = false, false, false, nil, nil
lockB.MouseButton1Click:Connect(function()
locked = not locked
lockB.Text = locked and "🔒" or "🔓"
end)
fab.InputBegan:Connect(function(i)
if (i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch) and not locked then
drag, dragged, startM, startP = true, false, i.Position, fab.Position
end
end)
uis.InputChanged:Connect(function(i)
if drag and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
local d = i.Position - startM
if d.Magnitude > 6 then dragged = true end
if dragged then
fab.Position = UDim2.new(startP.X.Scale, startP.X.Offset + d.X, startP.Y.Scale, startP.Y.Offset + d.Y)
end
end
end)
uis.InputEnded:Connect(function(i)
if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then drag = false end
end)
fab.MouseButton1Click:Connect(function()
if dragged then dragged = false return end
main.Visible = true
fab.Visible = false
end)
end
do
local dragging, startPos, startInput
top.InputBegan:Connect(function(i)
if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
dragging = true
startPos = main.Position
startInput = i.Position
i.Changed:Connect(function()
if i.UserInputState == Enum.UserInputState.End then dragging = false end
end)
end
end)
UserInputService.InputChanged:Connect(function(i)
if dragging and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
local d = i.Position - startInput
main.Position = UN(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
end
end)
end
local chatPage = IN("Frame")
chatPage.Position = UO(8, 52)
chatPage.Size = UN(0.6, -12, 1, -60)
chatPage.BackgroundTransparency = 1
chatPage.Parent = main
local songsPage = IN("Frame")
songsPage.Position = UN(0.6, 4, 0, 52)
songsPage.Size = UN(0.4, -12, 1, -60)
songsPage.BackgroundTransparency = 1
songsPage.Parent = main
local eyes = IN("Frame")
eyes.Name = "Eyes"
eyes.Size = UDim2.fromScale(1, 1)
eyes.BackgroundTransparency = 1
eyes.ZIndex = 0
eyes.Parent = main
eyeFrame = eyes
eyes.Visible = false
local function makeEye(px, py, size)
local eye = IN("Frame")
eye.AnchorPoint = Vector2.new(0.5, 0.5)
eye.Position = UDim2.fromScale(px, py)
eye.Size = UO(size, size)
eye.BackgroundColor3 = WHITE
eye.BackgroundTransparency = 0.95
eye.BorderSizePixel = 0
eye.ClipsDescendants = true
eye.ZIndex = 0
eye.Parent = eyes
corner(eye, size / 2)
local es = IN("UIStroke")
es.Color = WHITE
es.Thickness = 3
es.Transparency = 0.82
es.Parent = eye
local iris = IN("Frame")
iris.AnchorPoint = Vector2.new(0.5, 0.5)
iris.Position = UDim2.fromScale(0.5, 0.5)
iris.Size = UO(size * 0.6, size * 0.6)
iris.BackgroundColor3 = WHITE
iris.BackgroundTransparency = 0.88
iris.BorderSizePixel = 0
iris.ZIndex = 0
iris.Parent = eye
corner(iris, size * 0.3)
local pupil = IN("Frame")
pupil.AnchorPoint = Vector2.new(0.5, 0.5)
pupil.Position = UDim2.fromScale(0.5, 0.5)
pupil.Size = UO(size * 0.28, size * 0.28)
pupil.BackgroundColor3 = BLACK
pupil.BorderSizePixel = 0
pupil.BackgroundTransparency = 0.7
pupil.ZIndex = 0
pupil.Parent = iris
corner(pupil, size * 0.14)
local shine = IN("Frame")
shine.Position = UDim2.fromScale(0.15, 0.15)
shine.Size = UDim2.fromScale(0.28, 0.28)
shine.BackgroundColor3 = WHITE
shine.BorderSizePixel = 0
shine.BackgroundTransparency = 0.8
shine.ZIndex = 0
shine.Parent = pupil
corner(shine, size * 0.04)
task.spawn(function()
local ti = TweenInfo.new(0.2, Enum.EasingStyle.Quad)
local tiSlow = TweenInfo.new(0.35, Enum.EasingStyle.Quad)
task.wait(math.random(0, 20) / 10)
while gui.Parent do
while not eyeOn and gui.Parent do task.wait(0.3) end
local dx = math.random(-math.floor(size * 0.16), math.floor(size * 0.16))
local dy = math.random(-math.floor(size * 0.08), math.floor(size * 0.08))
TweenService:Create(iris, tiSlow, {Position = UN(0.5, dx, 0.5, dy)}):Play()
task.wait(math.random(15, 35) / 10)
if not gui.Parent then break end
TweenService:Create(eye, ti, {Size = UO(size, 8)}):Play()
task.wait(0.7)
TweenService:Create(eye, ti, {Size = UO(size, size)}):Play()
task.wait(0.3)
end
end)
end
makeEye(0.30, 0.62, 118)
makeEye(0.70, 0.62, 118)
makeEye(0.50, 0.30, 76)
local info = IN("Frame")
info.Size = UN(1, 0, 0, 26)
info.BackgroundColor3 = CR(20, 20, 20)
info.BorderSizePixel = 0
info.Parent = chatPage
corner(info, 8)
local activeLbl = label(info, "النشطين: 1", 13, WHITE, true)
activeLbl.Size = UN(1, 0, 1, 0)
animate(activeLbl, SEQ_BW, 110)
local msgs = IN("ScrollingFrame")
msgs.Position = UO(0, 32)
msgs.Size = UN(1, 0, 1, -76)
msgs.BackgroundColor3 = CR(0, 0, 0)
msgs.BackgroundTransparency = 0.55
msgs.BorderSizePixel = 0
msgs.ScrollBarThickness = 3
msgs.CanvasSize = UN()
msgs.AutomaticCanvasSize = Enum.AutomaticSize.Y
msgs.Parent = chatPage
corner(msgs, 8)
local lay = IN("UIListLayout")
lay.Padding = UDim.new(0, 4)
lay.Parent = msgs
local pad = IN("UIPadding")
pad.PaddingTop = UDim.new(0, 4) pad.PaddingLeft = UDim.new(0, 6) pad.PaddingRight = UDim.new(0, 6)
pad.Parent = msgs
local input = IN("TextBox")
input.Position = UN(0, 0, 1, -38)
input.Size = UN(1, -114, 0, 36)
input.BackgroundColor3 = CR(20, 20, 20)
input.BackgroundTransparency = 0.3
input.PlaceholderText = "اكتب رسالة... (اضغط صورة اللاعب للخاص)"
input.Text = ""
input.TextColor3 = WHITE
input.PlaceholderColor3 = CR(130, 130, 130)
input.TextSize = 14
input.Font = Enum.Font.Gotham
input.ClearTextOnFocus = false
input.Parent = chatPage
corner(input, 8)
do
local nl = IN("TextLabel")
nl.Position = UN(0, 0, 1, -66)
nl.Size = UN(1, 0, 0, 26)
nl.BackgroundColor3 = CR(40, 32, 0)
nl.BackgroundTransparency = 0.25
nl.TextColor3 = CR(255, 215, 0)
nl.TextSize = 13
nl.Font = Enum.Font.GothamBold
nl.TextWrapped = true
nl.TextXAlignment = Enum.TextXAlignment.Left
nl.Text = ""
nl.Visible = false
nl.ZIndex = 5
nl.Parent = chatPage
corner(nl, 8)
function UR.setNote(t)
t = tostring(t or "")
if t == "" then
nl.Visible = false
msgs.Size = UN(1, 0, 1, -76)
else
nl.Text = "  📌 ملاحظة: " .. t
nl.Visible = true
msgs.Size = UN(1, 0, 1, -106)
end
end
end
local sendBtn = IN("TextButton")
sendBtn.Position = UN(1, -64, 1, -38)
sendBtn.Size = UO(64, 36)
sendBtn.BackgroundColor3 = WHITE
sendBtn.Text = "إرسال"
sendBtn.TextSize = 14
sendBtn.Font = Enum.Font.GothamBold
sendBtn.TextColor3 = BLACK
sendBtn.Parent = chatPage
corner(sendBtn, 8)
animate(sendBtn, SEQ_BW, 150)
local pmTarget = nil
local pmHist = {}
local pmPanel = IN("Frame")
pmPanel.Name = "PmPanel"
pmPanel.Size = UN(1, 0, 1, 0)
pmPanel.BackgroundColor3 = BLACK
pmPanel.BackgroundTransparency = 0.05
pmPanel.Visible = false
pmPanel.ZIndex = 20
pmPanel.Parent = chatPage
corner(pmPanel, 10)
local pmStroke = IN("UIStroke")
pmStroke.Color = WHITE
pmStroke.Thickness = 2
pmStroke.Parent = pmPanel
local pmTitle = label(pmPanel, "", 14, WHITE, true)
pmTitle.Position = UO(10, 4)
pmTitle.Size = UN(1, -150, 0, 26)
pmTitle.TextXAlignment = Enum.TextXAlignment.Left
pmTitle.ZIndex = 21
local pmExit = IN("TextButton")
pmExit.Position = UN(1, -136, 0, 4)
pmExit.Size = UO(130, 26)
pmExit.BackgroundColor3 = CR(200, 200, 200)
pmExit.Text = "خروج من الخاص"
pmExit.TextColor3 = BLACK
pmExit.TextSize = 12
pmExit.Font = Enum.Font.GothamBold
pmExit.ZIndex = 21
pmExit.Parent = pmPanel
corner(pmExit, 6)
local pmMsgs = IN("ScrollingFrame")
pmMsgs.Position = UO(6, 34)
pmMsgs.Size = UN(1, -12, 1, -78)
pmMsgs.BackgroundTransparency = 1
pmMsgs.BorderSizePixel = 0
pmMsgs.ScrollBarThickness = 3
pmMsgs.AutomaticCanvasSize = Enum.AutomaticSize.Y
pmMsgs.CanvasSize = UDim2.new()
pmMsgs.ZIndex = 21
pmMsgs.Parent = pmPanel
local pmLay = IN("UIListLayout")
pmLay.Padding = UDim.new(0, 4)
pmLay.Parent = pmMsgs
local pmInput = IN("TextBox")
pmInput.Position = UN(0, 6, 1, -40)
pmInput.Size = UN(1, -96, 0, 34)
pmInput.BackgroundColor3 = CR(25, 25, 25)
pmInput.PlaceholderText = "اكتب رسالة خاصة..."
pmInput.Text = ""
pmInput.TextColor3 = WHITE
pmInput.PlaceholderColor3 = CR(130, 130, 130)
pmInput.TextSize = 14
pmInput.Font = Enum.Font.Gotham
pmInput.ClearTextOnFocus = false
pmInput.ZIndex = 21
pmInput.Parent = pmPanel
corner(pmInput, 8)
local pmSendB = IN("TextButton")
pmSendB.Position = UN(1, -84, 1, -40)
pmSendB.Size = UO(78, 34)
pmSendB.BackgroundColor3 = CR(220, 220, 220)
pmSendB.Text = "إرسال"
pmSendB.TextColor3 = BLACK
pmSendB.TextSize = 14
pmSendB.Font = Enum.Font.GothamBold
pmSendB.ZIndex = 21
pmSendB.Parent = pmPanel
corner(pmSendB, 8)
local function pmLine(nm, text, mine)
local l = IN("TextLabel")
l.BackgroundTransparency = 1
l.Size = UN(1, 0, 0, 0)
l.AutomaticSize = Enum.AutomaticSize.Y
l.TextWrapped = true
l.RichText = true
l.TextXAlignment = Enum.TextXAlignment.Left
l.Font = Enum.Font.Gotham
l.TextSize = 14
l.TextColor3 = WHITE
l.ZIndex = 21
local safe = text:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;")
l.Text = string.format('<font color="%s"><b>%s</b></font>: %s', mine and "#ffffff" or "#aaaaaa", nm, safe)
l.Parent = pmMsgs
task.defer(function() pmMsgs.CanvasPosition = Vector2.new(0, 1e6) end)
end
local function pmPush(uid, nm, text, mine)
local h = pmHist[uid]
if not h then h = {} pmHist[uid] = h end
h[#h + 1] = {nm, text, mine}
if #h > 60 then table.remove(h, 1) end
if pmTarget and pmTarget.uid == uid and pmPanel.Visible then pmLine(nm, text, mine) end
end
local function pmOpen(uid, name, display)
pmTarget = {uid = uid, name = name, display = display}
for _, c in ipairs(pmMsgs:GetChildren()) do
if c:IsA("TextLabel") then c:Destroy() end
end
pmTitle.Text = "خاص مع " .. display
pmPanel.Visible = true
for _, e in ipairs(pmHist[uid] or {}) do pmLine(e[1], e[2], e[3]) end
end
pmExit.MouseButton1Click:Connect(function()
pmPanel.Visible = false
pmTarget = nil
end)
local card = IN("Frame")
card.Name = "PlayerCard"
card.AnchorPoint = Vector2.new(0.5, 0.5)
card.Position = UN(0.5, 0, 0.5, 0)
card.Size = UO(250, 250)
card.BackgroundColor3 = CR(10, 10, 10)
card.Visible = false
card.ZIndex = 60
card.Parent = main
corner(card, 14)
local cst = IN("UIStroke")
cst.Color = WHITE
cst.Thickness = 2
cst.Parent = card
local cAv = IN("ImageLabel")
cAv.Size = UO(84, 84)
cAv.Position = UN(0.5, -42, 0, 12)
cAv.BackgroundColor3 = CR(30, 30, 30)
cAv.ZIndex = 61
cAv.Parent = card
corner(cAv, 42)
local cName = label(card, "", 16, WHITE, true)
cName.Position = UO(10, 100)
cName.Size = UN(1, -20, 0, 22)
cName.ZIndex = 61
local cUser = label(card, "", 12, CR(170, 170, 170), false)
cUser.Position = UO(10, 122)
cUser.Size = UN(1, -20, 0, 18)
cUser.ZIndex = 61
local cInfo = label(card, "", 12, CR(200, 200, 200), false)
cInfo.Position = UO(10, 142)
cInfo.Size = UN(1, -20, 0, 16)
cInfo.ZIndex = 61
local cUid, cUname = nil, nil
local function cBtn(text, y, bg, fg)
local b = IN("TextButton")
b.Position = UO(14, y)
b.Size = UN(1, -28, 0, 30)
b.BackgroundColor3 = bg
b.Text = text
b.TextSize = 14
b.Font = Enum.Font.GothamBold
b.TextColor3 = fg
b.ZIndex = 61
b.Parent = card
corner(b, 8)
return b
end
local cCopy = cBtn("نسخ الاسم", 164, WHITE, BLACK)
local cPm = cBtn("رسالة خاص", 198, CR(45, 45, 45), WHITE)
local cClose = IN("TextButton")
cClose.Position = UN(1, -30, 0, 4)
cClose.Size = UO(26, 26)
cClose.BackgroundTransparency = 1
cClose.Text = "X"
cClose.TextSize = 16
cClose.Font = Enum.Font.GothamBold
cClose.TextColor3 = WHITE
cClose.ZIndex = 62
cClose.Parent = card
cClose.MouseButton1Click:Connect(function() card.Visible = false end)
cCopy.MouseButton1Click:Connect(function()
local nm = cUname or cName.Text
local cb = setclipboard or toclipboard or set_clipboard
if cb then
pcall(cb, nm)
cInfo.Text = "تم نسخ الاسم"
else
cInfo.Text = "المنفذ ما يدعم النسخ: " .. nm
end
end)
cPm.MouseButton1Click:Connect(function()
local nm = cUname or cName.Text
if cUid == LP.UserId then cInfo.Text = "ما تكدر ترسل لنفسك" return end
card.Visible = false
pmOpen(cUid, nm, cName.Text)
pcall(function() pmInput:CaptureFocus() end)
end)
local function openCard(uid)
uid = tonumber(uid)
if not uid then return end
cUid, cUname = uid, nil
local plr = Players:GetPlayerByUserId(uid)
cName.Text = (plr and plr.DisplayName or "...") .. ((plr and plr.Name == DEV_NAME) and " ✔" or "")
cUser.Text = ""
cInfo.Text = ""
cAv.Image = ""
card.Visible = true
task.spawn(function()
local okn, un = pcall(function() return Players:GetNameFromUserIdAsync(uid) end)
if cUid ~= uid then return end
if okn then cUname = un cUser.Text = "@" .. un end
if not plr then cName.Text = okn and un or "؟" end
local okt, img = pcall(function() return Players:GetUserThumbnailAsync(uid, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size150x150) end)
if okt and cUid == uid then cAv.Image = img end
end)
end
local function addMsg(name, text, mine, uid)
if not mine and name ~= "النظام" and not main.Visible then
UR.n = UR.n + 1
UR.upd()
end
local l = IN("TextButton")
l.AutoButtonColor = false
l.Name = "Msg"
l.BackgroundTransparency = 1
l.Size = UN(1, 0, 0, 0)
l.AutomaticSize = Enum.AutomaticSize.Y
l.TextWrapped = true
l.RichText = true
l.TextXAlignment = Enum.TextXAlignment.Left
l.Font = Enum.Font.Gotham
l.TextSize = 14
l.TextColor3 = WHITE
local nameColor = mine and "#ffffff" or "#aaaaaa"
local safe = text:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;")
local vp = uid and Players:GetPlayerByUserId(tonumber(uid) or 0)
if vp and vp.Name == DEV_NAME then name = name .. ' <font color="#2E9BFF">✔</font>' end
l.Text = string.format('<font color="%s"><b>%s</b></font>: %s', nameColor, name, safe)
if uid and name ~= "النظام" then
local wf = IN("Frame")
wf.Name = "Msg"
wf.BackgroundTransparency = 1
wf.Size = UN(1, 0, 0, 0)
wf.AutomaticSize = Enum.AutomaticSize.Y
wf.Parent = msgs
local av = IN("ImageButton")
av.Size = UO(28, 28)
av.Position = UO(2, 2)
av.BackgroundColor3 = CR(30, 30, 38)
av.BorderSizePixel = 0
av.Parent = wf
corner(av, 14)
av.MouseButton1Click:Connect(function() openCard(uid) end)
l.Position = UO(34, 0)
l.Size = UN(1, -34, 0, 0)
l.Parent = wf
UR.th = UR.th or {}
task.spawn(function()
local img = UR.th[uid]
if not img then
local okt, im = pcall(function() return Players:GetUserThumbnailAsync(uid, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size100x100) end)
if okt and im then img = im UR.th[uid] = im end
end
if img and av.Parent then av.Image = img end
end)
else
l.Parent = msgs
end
if type(name) == "string" and name:find("[المطور]", 1, true) == 1 then
task.spawn(function()
local t0 = os.clock()
while l:IsDescendantOf(msgs) do
local c = Color3.fromHSV(((os.clock() - t0) * 0.5) % 1, 0.9, 1)
l.Text = string.format('<font color="#%s"><b>%s</b></font>: %s', c:ToHex(), name, safe)
task.wait(0.1)
end
end)
end
if uid then l.MouseButton1Click:Connect(function() openCard(uid) end) end
task.defer(function() msgs.CanvasPosition = Vector2.new(0, 1e6) end)
return l
end
local function clearMsgs()
for _, c in ipairs(msgs:GetChildren()) do
if c.Name == "Msg" then c:Destroy() end
end
end
task.spawn(function()
while gui.Parent do
task.wait(120)
if gui.Parent then
local pl = addMsg("النظام", "x", false)
if pl then
pl.RichText = false
pl.Text = "📢 لا تنسون متابعة المطور على تيك توك h_lony 🥰❤️"
pl.Font = Enum.Font.GothamBlack
pl.TextSize = 17
task.spawn(function()
local t0 = os.clock()
while pl.Parent do
pl.TextColor3 = Color3.fromHSV(((os.clock() - t0) * 4) % 1, 1, 1)
task.wait()
end
end)
end
end
end
end)
local STK_COUNT = 0
local function stkFile(i) return string.format("mst_%03d.png", i) end
local function stkReady()
if not isfile or not readfile then return false end
pcall(function() if isfile("mst_count.txt") then STK_COUNT = tonumber(readfile("mst_count.txt")) or 0 end end)
if STK_COUNT < 1 then return false end
for i = 1, STK_COUNT do
local ok, e = pcall(isfile, stkFile(i))
if not (ok and e) then return false end
end
return true
end
local function stkAsset(i)
local g = getcustomasset or get_custom_asset or getsynasset
if not g then return nil end
local ok, a = pcall(g, stkFile(i))
return ok and a or nil
end
local function addStickerMsg(name, idx, mine, uid)
local f = IN("Frame")
f.Name = "Msg"
f.BackgroundTransparency = 1
f.Size = UN(1, 0, 0, 78)
local nm = label(f, name, 13, mine and WHITE or CR(170, 170, 170), true)
nm.Position = UO(80, 0)
nm.Size = UN(1, -84, 1, 0)
nm.TextXAlignment = Enum.TextXAlignment.Left
if type(name) == "string" and name:find("[المطور]", 1, true) == 1 then
task.spawn(function()
local t0 = os.clock()
while nm.Parent do
nm.TextColor3 = Color3.fromHSV(((os.clock() - t0) * 0.5) % 1, 0.9, 1)
task.wait(0.1)
end
end)
end
if uid then
local nb = IN("TextButton")
nb.BackgroundTransparency = 1
nb.Text = ""
nb.Position = nm.Position
nb.Size = nm.Size
nb.Parent = f
nb.MouseButton1Click:Connect(function() openCard(uid) end)
end
local img = IN("ImageLabel")
img.Size = UO(72, 72)
img.Position = UO(2, 3)
img.BackgroundTransparency = 1
img.Image = stkAsset(idx) or ""
img.Parent = f
f.Parent = msgs
task.defer(function() msgs.CanvasPosition = Vector2.new(0, 1e6) end)
end
task.spawn(function()
if STICKERS_URL == "" or not writefile or stkReady() then return end
local txt, serr = httpTry(STICKERS_URL, 3)
if not txt then addMsg("النظام", "فشل تحميل الملصقات: " .. tostring(serr), false) return end
for line in txt:gmatch("[^\r\n]+") do
local name, b = line:match("^([%w_%.]+)|([%w%+/=]+)$")
if name then pcall(function() writefile(name, b64decode(b)) end) end
task.wait()
end
if stkReady() then addMsg("النظام", "تم تحميل الملصقات", false) else addMsg("النظام", "الملصقات انحملت بس ما انحفظت (writefile)", false) end
end)
task.delay(4, function()
local ex = "؟"
pcall(function() ex = identifyexecutor() end)
local bg = (BG_IMG ~= nil) and "✓" or "✗"
local sk = (stkReady and stkReady()) and "✓" or "✗"
if bg == "✗" or sk == "✗" or #DBG > 0 then
addMsg("النظام", "تشخيص [" .. tostring(ex) .. "]: خلفية " .. bg .. " ملصقات " .. sk .. (#DBG > 0 and (" | " .. table.concat(DBG, " | ")) or ""), false)
end
end)
local function notifyJoin(name)
pcall(function()
local toast = IN("Frame")
toast.AnchorPoint = Vector2.new(0.5, 0)
toast.Position = UN(0.5, 0, 0, -60)
toast.Size = UO(300, 44)
toast.BackgroundColor3 = CR(10, 10, 10)
toast.BorderSizePixel = 0
toast.ZIndex = 300
toast.Parent = gui
corner(toast, 10)
local st = IN("UIStroke")
st.Color = WHITE
st.Thickness = 2
st.Parent = toast
animate(st, SEQ_BW, 160)
local tl = label(toast, name .. " دخل الشات", 16, WHITE, true)
tl.Size = UDim2.fromScale(1, 1)
tl.ZIndex = 301
tl.TextScaled = true
local pd = IN("UIPadding")
pd.PaddingLeft = UDim.new(0, 10) pd.PaddingRight = UDim.new(0, 10)
pd.PaddingTop = UDim.new(0, 6) pd.PaddingBottom = UDim.new(0, 6)
pd.Parent = tl
TweenService:Create(toast, TweenInfo.new(0.35, Enum.EasingStyle.Back), {Position = UN(0.5, 0, 0, 14)}):Play()
task.delay(3.5, function()
local t = TweenService:Create(toast, TweenInfo.new(0.35), {Position = UN(0.5, 0, 0, -60)})
t:Play()
t.Completed:Wait()
toast:Destroy()
end)
end)
end
local BUBBLE_SECONDS = 5
local function showBubble(text, plr, stk)
pcall(function()
local ch = (plr or LP).Character
local head = ch and ch:FindFirstChild("Head")
if not head then return end
local oldB = head:FindFirstChild("MethamBubble")
if oldB then oldB:Destroy() end
local bb = IN("BillboardGui")
bb.Name = "MethamBubble"
bb.Adornee = head
bb.AlwaysOnTop = true
bb.Size = UO(220, 60)
bb.StudsOffset = Vector3.new(0, 3.8, 0)
bb.Parent = head
if stk then
bb.Size = UO(110, 110)
local il = IN("ImageLabel")
il.Size = UDim2.fromScale(1, 1)
il.BackgroundTransparency = 1
il.Image = stkAsset(stk) or ""
il.Parent = bb
task.delay(BUBBLE_SECONDS, function()
if bb.Parent then
TweenService:Create(il, TweenInfo.new(0.4), {ImageTransparency = 1}):Play()
task.wait(0.45)
bb:Destroy()
end
end)
return
end
local bl = IN("TextLabel")
bl.Size = UDim2.fromScale(1, 1)
bl.BackgroundColor3 = CR(10, 10, 10)
bl.BackgroundTransparency = 0.2
bl.TextColor3 = WHITE
bl.Font = Enum.Font.GothamBold
bl.TextSize = 18
bl.TextWrapped = true
bl.Text = text
bl.Parent = bb
corner(bl, 10)
local bs = IN("UIStroke")
bs.Color = WHITE
bs.Thickness = 2
bs.Parent = bl
animate(bs, SEQ_BW, 160)
task.delay(BUBBLE_SECONDS, function()
if bb.Parent then
TweenService:Create(bl, TweenInfo.new(0.4), {BackgroundTransparency = 1, TextTransparency = 1}):Play()
TweenService:Create(bs, TweenInfo.new(0.4), {Transparency = 1}):Play()
task.wait(0.45)
bb:Destroy()
end
end)
end)
end
local DEV_NAME = "Haethm_H"
local function keyHash(t)
local b = {("MH#" .. t):byte(1, -1)}
local h1, h2 = 5381, 52711
for r = 0, 199 do
for i = 1, #b do
h1 = (h1 * 131 + b[i] + r) % 4294967291
h2 = (h2 * 257 + b[i] * 7 + h1) % 4294967279
end
end
return h1 .. "-" .. h2
end
local devId = (LP.Name == DEV_NAME) and LP.UserId or nil
task.spawn(function()
if not devId then
local okI, idI = pcall(function() return Players:GetUserIdFromNameAsync(DEV_NAME) end)
if okI then devId = idI end
end
end)
local ranks = {}
local function rankOf(uid)
uid = tonumber(uid)
if uid and devId and uid == devId then return "المطور" end
local e = uid and ranks[tostring(uid)]
if type(e) == "table" and type(e.r) == "string" and e.r ~= "" then return e.r end
return "عضو"
end
local function nameOf(n, u)
local r = rankOf(u)
return (r ~= "عضو" and ("[" .. r .. "] ") or "") .. tostring(n or "؟")
end
local rankTags = {}
local GOLD = CR(255, 215, 0)
local function applyTag(uid)
local plr = Players:GetPlayerByUserId(uid)
local head = plr and plr.Character and plr.Character:FindFirstChild("Head")
if not head then return end
local r = rankOf(uid)
local old = head:FindFirstChild("MethamRank")
if old then
if old:GetAttribute("r") == r then return end
old:Destroy()
end
local bb = IN("BillboardGui")
bb.Name = "MethamRank"
bb:SetAttribute("r", r)
bb.Adornee = head
bb.AlwaysOnTop = true
local isV = plr.Name == DEV_NAME
bb.Size = UO(isV and 184 or 150, 26)
bb.StudsOffset = Vector3.new(0, 2.2, 0)
bb.Parent = head
local tl = IN("TextLabel")
tl.Size = isV and UDim2.new(0, 150, 1, 0) or UDim2.fromScale(1, 1)
tl.BackgroundColor3 = BLACK
tl.BackgroundTransparency = 0.25
tl.Text = r
if isV then
local vb = IN("TextLabel")
vb.Size = UO(26, 26)
vb.Position = UO(156, 0)
vb.BackgroundColor3 = CR(46, 155, 255)
vb.Text = "✔"
vb.TextColor3 = WHITE
vb.Font = Enum.Font.GothamBlack
vb.TextSize = 16
vb.Parent = bb
corner(vb, 13)
local vs = IN("UIStroke")
vs.Color = WHITE
vs.Thickness = 1.5
vs.Parent = vb
end
local rc = (r == "المطور") and GOLD or ((r ~= "عضو") and CR(120, 200, 255) or WHITE)
tl.TextColor3 = rc
tl.Font = Enum.Font.GothamBold
tl.TextSize = 16
tl.Parent = bb
corner(tl, 8)
local ts = IN("UIStroke")
ts.Color = rc
ts.Thickness = 1.5
ts.Parent = tl
if r == "المطور" then
task.spawn(function()
local t0 = os.clock()
while bb.Parent do
local c = Color3.fromHSV(((os.clock() - t0) * 0.5) % 1, 0.9, 1)
tl.TextColor3 = c
ts.Color = Color3.fromHSV(((os.clock() - t0) * 0.5 + 0.5) % 1, 1, 1)
task.wait()
end
end)
end
rankTags[uid] = bb
end
local function removeTag(uid)
local t = rankTags[uid]
if t then pcall(function() t:Destroy() end) rankTags[uid] = nil end
end
task.spawn(function()
while gui.Parent do
pcall(applyTag, LP.UserId)
task.wait(3)
end
end)
local active = {}
local conns = {hb}
local lastPing = 0
local function refreshActive()
local n = 1
local now = os.clock()
for uid, t in pairs(active) do
if now - t <= ACTIVE_TIMEOUT and uid ~= LP.UserId and Players:GetPlayerByUserId(uid) then n += 1 end
end
activeLbl.Text = "النشطين: " .. n
end
conns[#conns + 1] = Players.PlayerRemoving:Connect(function(p) active[p.UserId] = nil refreshActive() end)
local useFB = false
local SRV = "/mc/s" .. (game.JobId ~= "" and game.JobId or "studio")
local reqFn = request or http_request or (syn and syn.request) or (http and http.request)
local ADM = {s = nil}
pcall(function()
if LP.Name == DEV_NAME and isfile and readfile and isfile("mc_admin.txt") then
local t = readfile("mc_admin.txt"):gsub("%s+", "")
if #t > 10 then ADM.s = t end
end
end)
ADM.prot = {"/mc/music", "/mc/cmd", "/mc/bans", "/mc/announce", "/mc/ranks", "/mc/dragon", "/mc/roar", "/mc/abuse", "/mc/note", "/mc/abspd"}
local function fbCall(method, path, bodyTable, query)
if ADM.s and method ~= "GET" then
for _, p in ipairs(ADM.prot) do
if path:sub(1, #p) == p then
query = (query and (query .. "&") or "?") .. "auth=" .. ADM.s
break
end
end
end
local url = (FIREBASE_URL:gsub("/+$", "")) .. path .. ".json" .. (query or "")
local ok, res = pcall(reqFn, {
Url = url,
Method = method,
Headers = {["Content-Type"] = "application/json"},
Body = bodyTable ~= nil and HttpService:JSONEncode(bodyTable) or nil,
})
if not ok or not res then return false, tostring(res) end
local code = res.StatusCode or res.status_code
if code and (code < 200 or code >= 300) then
return false, "HTTP " .. tostring(code) .. " " .. tostring(res.Body)
end
local data
if res.Body and res.Body ~= "" then
pcall(function() data = HttpService:JSONDecode(res.Body) end)
end
return true, data
end
local CMD
local FXM = {api = nil, f = "", m = 0, d = nil, btn = nil}
local RO = {set = {}, ok = (LP.Name == DEV_NAME)}
local DR = {api = nil, ride = false, set = {}, ok = (LP.Name == DEV_NAME), btn = nil, t0 = title.Size, s0 = sub.Size}
function DR.ensure()
local isDev = (LP.Name == DEV_NAME)
local x = -146
local ROk = RO and RO.ok
if DR.ok and not DR.btn and not isDev then
DR.btn = topBtn("🐉", x, CR(50, 50, 50), GOLD)
DR.btn.MouseButton1Click:Connect(function()
if DR.api then DR.api.toggle() else addMsg("النظام", "التنين لسه ينحمل، جرب بعد شوي.", true) end
end)
elseif not DR.ok and DR.btn then
pcall(function() DR.btn:Destroy() end)
DR.btn = nil
if DR.api then pcall(DR.api.stop) end
end
if DR.btn then x = x - 36 end
if ROk and not DR.rbtn and not isDev then
DR.rbtn = topBtn("🦁", x, CR(50, 50, 50), GOLD)
DR.rbtn.MouseButton1Click:Connect(function() RO.fire() end)
elseif not ROk and DR.rbtn then
pcall(function() DR.rbtn:Destroy() end)
DR.rbtn = nil
end
if DR.rbtn then DR.rbtn.Position = UN(1, x, 0, 6) x = x - 36 end
if DR.ok and not FXM.btn and not isDev then
FXM.btn = topBtn("✨", x, CR(50, 50, 50), GOLD)
FXM.btn.MouseButton1Click:Connect(function()
if FXM.api then FXM.api.toggle() else addMsg("النظام", "المؤثرات لسه تنحمل، جرب بعد شوي.", true) end
end)
elseif not DR.ok and FXM.btn then
pcall(function() FXM.btn:Destroy() end)
FXM.btn = nil
if FXM.api then pcall(FXM.api.cleanupMe) end
end
if FXM.btn then FXM.btn.Position = UN(1, x, 0, 6) end
local n = (DR.btn and 1 or 0) + (DR.rbtn and 1 or 0) + (FXM.btn and 1 or 0) + (isDev and 2 or 0)
local w = (isDev and -154 or -154) - 36 * n + 0
if n == 0 then title.Size = DR.t0 sub.Size = DR.s0
else title.Size = UN(1, w, 0, 24) sub.Size = UN(1, w, 0, 16) end
end
local function presenceBeat()
return fbCall("PUT", SRV .. "/presence/" .. LP.UserId, {n = LP.DisplayName, t = {[".sv"] = "timestamp"}, d = DR.ride and 1 or nil, f = (FXM.f ~= "" and FXM.f or nil), m = (FXM.m ~= 0 and FXM.m or nil), x = FXM.d and 1 or nil, k = FXM.k, ks = FXM.ks})
end
function DR.setRider(on)
DR.ride = on
if on and FXM.api then pcall(FXM.api.stopMonster) end
task.spawn(presenceBeat)
end
task.spawn(function()
local ok, f = pcall(function() return loadstring(game:HttpGet("https://raw.githubusercontent.com/hbvcxz144-netizen/Haethm/main/Metham_dragon4.lua"))() end)
if ok and type(f) == "function" then
local ok2, api = pcall(f, {LP = LP, Players = Players, RunService = RunService, Tween = TweenService, corner = corner, gui = gui, main = main, UIS = game:GetService("UserInputService"), setRider = DR.setRider})
if ok2 and type(api) == "table" then DR.api = api end
end
DR.ensure()
end)
CMD = {}
function CMD.run(a, from)
local ch = LP.Character
local hum = ch and ch:FindFirstChildOfClass("Humanoid")
local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
if not (hum and hrp) then return end
local names = {kill = "قتل", hit = "ضرب", launch = "رمي للسما", float = "تطيير مؤقت"}
addMsg("النظام", "المطور استخدم عليك أمر: " .. (names[a] or a), false)
if a == "kill" then
hum.Health = 0
elseif a == "hit" then
hrp.AssemblyLinearVelocity = hrp.CFrame.LookVector * -90 + Vector3.new(0, 45, 0)
hum:TakeDamage(25)
elseif a == "launch" then
hrp.AssemblyLinearVelocity = Vector3.new(0, 220, 0)
elseif a == "float" then
local bv = Instance.new("BodyVelocity")
bv.MaxForce = Vector3.new(1e6, 1e6, 1e6)
bv.Velocity = Vector3.new(0, 28, 0)
bv.Parent = hrp
task.delay(3, function() pcall(function() bv.Velocity = Vector3.new(0, 0, 0) end) end)
task.delay(15, function() pcall(function() bv:Destroy() end) end)
end
end
function CMD.banner(name, uid, text)
CMD.q = CMD.q or {}
table.insert(CMD.q, {name, uid, text})
if CMD.busy then return end
CMD.busy = true
task.spawn(function()
while #CMD.q > 0 and gui.Parent do
local it = table.remove(CMD.q, 1)
pcall(function()
local f = Instance.new("Frame")
f.AnchorPoint = Vector2.new(0.5, 0)
f.Size = UDim2.new(0.92, 0, 0, 74)
f.Position = UDim2.new(0.5, 0, 0, -90)
f.BackgroundColor3 = Color3.new(0, 0, 0)
f.BackgroundTransparency = 0.45
f.BorderSizePixel = 0
f.ZIndex = 300
f.Parent = gui
local img = Instance.new("ImageLabel")
img.Size = UDim2.fromOffset(64, 64)
img.Position = UDim2.fromOffset(8, 5)
img.BackgroundTransparency = 1
img.ZIndex = 301
img.Parent = f
pcall(function()
img.Image = Players:GetUserThumbnailAsync(it[2], Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size100x100)
end)
local cols = {Color3.fromRGB(253, 41, 67), Color3.fromRGB(1, 162, 255), Color3.fromRGB(2, 184, 87), Color3.fromRGB(107, 50, 124), Color3.fromRGB(218, 133, 65), Color3.fromRGB(245, 205, 48), Color3.fromRGB(232, 186, 200), Color3.fromRGB(215, 197, 154)}
local h = 0
for i = 1, #it[1] do h = (h * 31 + it[1]:byte(i)) % 997 end
local l = Instance.new("TextLabel")
l.Size = UDim2.new(1, -90, 1, -8)
l.Position = UDim2.fromOffset(82, 4)
l.BackgroundTransparency = 1
l.RichText = true
l.TextWrapped = true
l.TextScaled = true
l.TextXAlignment = Enum.TextXAlignment.Left
l.Font = Enum.Font.GothamBlack
l.TextColor3 = Color3.new(1, 1, 1)
l.TextStrokeTransparency = 0.2
l.ZIndex = 302
local c = cols[(h % #cols) + 1]
local function esc(s) return (s:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;")) end
l.Text = string.format('<font color="rgb(%d,%d,%d)">%s</font> : %s', c.R * 255, c.G * 255, c.B * 255, esc(it[1]), esc(it[3]))
l.Parent = f
local tw = game:GetService("TweenService")
tw:Create(f, TweenInfo.new(0.4, Enum.EasingStyle.Back), {Position = UDim2.new(0.5, 0, 0, 12)}):Play()
task.wait(8)
tw:Create(f, TweenInfo.new(0.4), {Position = UDim2.new(0.5, 0, 0, -90)}):Play()
task.wait(0.5)
f:Destroy()
end)
end
CMD.busy = false
end)
end
function CMD.banned()
pcall(function() gui:Destroy() end)
pcall(function()
local g = Instance.new("ScreenGui")
g.Name = "MethamBan"
g.ResetOnSpawn = false
g.Parent = (gethui and gethui()) or LP:WaitForChild("PlayerGui")
local l = Instance.new("TextLabel")
l.Size = UDim2.fromOffset(300, 40)
l.Position = UDim2.new(0.5, -150, 0, 10)
l.BackgroundColor3 = Color3.new(0, 0, 0)
l.TextColor3 = Color3.new(1, 1, 1)
l.Text = "تم حظرك من السكربت"
l.TextSize = 18
l.Font = Enum.Font.GothamBold
l.Parent = g
task.delay(8, function() g:Destroy() end)
end)
end
task.spawn(function()
local tick = 0
while gui.Parent do
local okc, c = fbCall("GET", "/mc/cmd/" .. LP.UserId)
if okc and type(c) == "table" and c.a then
fbCall("DELETE", "/mc/cmd/" .. LP.UserId)
local iss = Players:GetPlayerByUserId(tonumber(c.f) or 0)
if iss and iss.Name == DEV_NAME and math.abs(os.time() - (tonumber(c.t) or 0)) < 120 and LP.Name ~= DEV_NAME then
pcall(CMD.run, c.a, iss)
end
end
tick = tick + 1
if tick % 2 == 0 then
local oka, a = fbCall("GET", "/mc/announce")
if oka and type(a) == "table" and a.id and a.id ~= CMD.lastAnn then
local first = (CMD.lastAnn == nil)
CMD.lastAnn = a.id
if math.abs(os.time() - (tonumber(a.t) or 0)) < 60 then
pcall(CMD.banner, tostring(a.n or "؟"), tonumber(a.u) or 1, tostring(a.m or ""))
end
end
end
if tick % 2 == 1 and CMD.musicSync then
local okm, st = fbCall("GET", "/mc/music")
if okm and type(st) == "table" then pcall(CMD.musicSync, st) end
end
do
local oka2, ab2 = fbCall("GET", "/mc/abuse")
if oka2 and type(ab2) == "table" and ab2.s and ab2.s ~= CMD.lastAbu then
CMD.lastAbu = ab2.s
if math.abs(os.time() - (tonumber(ab2.t) or 0)) < 25 and FXM.api and FXM.api.abuse then
local kk = tonumber(ab2.k) or 1
if kk == 0 then
if CMD.evStop then CMD.evStop() end
end
pcall(FXM.api.abuse, kk, tonumber(ab2.u) or 0, tostring(ab2.c or ""), ab2.s, tonumber(ab2.sk) or 0, {c2 = tostring(ab2.c2 or ""), z = tonumber(ab2.z) or 100, sp = tonumber(ab2.sp) or 1})
end
end
local oks, spv = fbCall("GET", "/mc/abspd")
if oks and type(spv) == "table" and spv.s then
if CMD.lastSpd == nil then
CMD.lastSpd = spv.s
elseif spv.s ~= CMD.lastSpd then
CMD.lastSpd = spv.s
if FXM.api and FXM.api.setSpeed then pcall(FXM.api.setSpeed, tonumber(spv.v) or 1) end
end
end
if tick % 3 == 2 then
local okn, nt = fbCall("GET", "/mc/note")
if okn then UR.setNote(type(nt) == "table" and nt.m or "") end
end
end
if tick % 3 == 1 then
local okb, b = fbCall("GET", "/mc/bans/" .. LP.UserId)
if okb and type(b) == "table" and LP.Name ~= DEV_NAME and (b.u == 0 or (tonumber(b.u) or 0) > os.time()) then
CMD.banned()
return
end
end
task.wait(1.5)
end
end)
task.spawn(function()
local ok, f = pcall(function() return loadstring(game:HttpGet("https://raw.githubusercontent.com/hbvcxz144-netizen/Haethm/main/Metham_fx28.lua"))() end)
if ok and type(f) == "function" then
local ok2, api = pcall(f, {LP = LP, Players = Players, RunService = RunService, Tween = TweenService, corner = corner, gui = gui, main = main, UIS = game:GetService("UserInputService"),
asset = uiAsset, b64 = b64decode,
hide = function() main.Visible = false fab.Visible = true end,
isDev = (LP.Name == DEV_NAME),
pubSpd = function(v) task.spawn(function() fbCall("PUT", "/mc/abspd", {v = v, s = os.time() .. math.random(10, 99)}) end) end,
stopAll = function() task.spawn(function() fbCall("PUT", "/mc/abuse", {k = 0, u = LP.UserId, c = "", s = tostring(os.time()) .. tostring(math.random(100, 999)), t = os.time(), sk = 0}) end) end,
isUser = function(uid) return active[uid] ~= nil end,
kill = function(uid)
local seq = tostring(os.time()) .. tostring(math.random(100, 999))
FXM.k, FXM.ks = uid, seq
task.spawn(presenceBeat)
task.delay(5, function()
if FXM.ks == seq then FXM.k, FXM.ks = nil, nil task.spawn(presenceBeat) end
end)
return seq
end,
push = function(fx, mo, dn)
FXM.f, FXM.m, FXM.d = fx or "", mo or 0, dn and true or nil
task.spawn(presenceBeat)
end,
onRide = function(on)
if on and DR.ride and DR.api then pcall(DR.api.stop) end
end})
if ok2 and type(api) == "table" then FXM.api = api end
end
end)
if FIREBASE_URL == "" then
addMsg("النظام", "حط رابط Firebase بالسكربت (FIREBASE_URL) حتى توصل رسايلك للناس اللي مفعلين السكربت.", true)
else
if not reqFn then
addMsg("النظام", "المنفذ ما يدعم request، الشات ما يشتغل.", true)
else
local okp, errp = presenceBeat()
if okp then
useFB = true
MAX_BYTES = 300
else
addMsg("النظام", "فشل الاتصال بـ Firebase: " .. tostring(errp), true)
end
end
end
if useFB then
local seen, known = {}, {}
do
local RURL = "https://raw.githubusercontent.com/hbvcxz144-netizen/Haethm/main/Metham_roar_pack.txt"
if writefile and isfile and not goodFile("mc_roar1.ogg") then
pcall(function()
local txt = game:HttpGet(RURL)
for line in txt:gmatch("[^\r\n]+") do
local name, b = line:match("^([%w_%.]+)|([%w%+/=]+)$")
if name then pcall(writefile, name, b64decode(b)) end
end
end)
end
function RO.fire()
RO.play()
if RO.send then RO.send("R:713042376-2047836936") end
end
function RO.play()
pcall(function()
local a = uiAsset("mc_roar1.ogg")
if not a then return end
local snd = Instance.new("Sound")
snd.SoundId = a
snd.Volume = 10
snd.Parent = SoundService
snd:Play()
snd.Ended:Connect(function() snd:Destroy() end)
task.delay(8, function() pcall(function() snd:Destroy() end) end)
end)
end
end
local firstChat, firstPres = true, true
task.spawn(function()
while gui.Parent and useFB do
local ok, data = fbCall("GET", SRV .. "/chat", '?orderBy=%22%24key%22&limitToLast=30')
if ok and type(data) == "table" then
local keys = {}
for k in pairs(data) do keys[#keys + 1] = k end
table.sort(keys)
for _, k in ipairs(keys) do
if not seen[k] then
seen[k] = true
local m = data[k]
if not firstChat and type(m) == "table" and m.u ~= LP.UserId and type(m.m) == "string" and (m.to == nil or tonumber(m.to) == LP.UserId) then
local plr = Players:GetPlayerByUserId(tonumber(m.u) or 0)
local rk = m.m:match("^R:(.+)$")
if rk then
if rk == "713042376-2047836936" then RO.play() end
else
local sid = m.m:match("^S:(%d+)$")
if sid then
local idx = tonumber(sid)
if stkReady() then
addStickerMsg(nameOf(m.n, m.u), idx, false, m.u)
showBubble("", plr, idx)
else
addMsg(nameOf(m.n, m.u), "[ملصق]", false, m.u)
end
else
if m.to then
pmPush(tonumber(m.u), nameOf(m.n, m.u), m.m, false)
if not (pmTarget and pmTarget.uid == tonumber(m.u) and pmPanel.Visible) then
addMsg("[خاص] " .. nameOf(m.n, m.u), m.m, false, m.u)
end
else
addMsg(nameOf(m.n, m.u), m.m, false, m.u)
showBubble(m.m, plr)
end
end
end
end
end
end
firstChat = false
end
task.wait(0.6)
end
end)
task.spawn(function()
local lastBeat = os.clock()
while gui.Parent and useFB do
if os.clock() - lastBeat >= PING_EVERY then
presenceBeat()
lastBeat = os.clock()
end
local ok, data = fbCall("GET", SRV .. "/presence")
if ok and type(data) == "table" then
local maxT = 0
for _, v in pairs(data) do
if type(v) == "table" and type(v.t) == "number" and v.t > maxT then maxT = v.t end
end
for uidStr, v in pairs(data) do
local uid = tonumber(uidStr)
if uid and uid ~= LP.UserId and type(v) == "table" and type(v.t) == "number" then
local alive = (maxT - v.t) <= ACTIVE_TIMEOUT * 1000
if alive then
active[uid] = os.clock()
pcall(applyTag, uid)
if DR.api then pcall(DR.api.sync, uid, v.d == 1) end
if FXM.api then pcall(FXM.api.sync, uid, v.f, v.m, v.x == 1) if v.k and v.ks then pcall(FXM.api.onKill, uid, tonumber(v.k), v.ks, not firstPres) end end
if not known[uid] then
known[uid] = true
if not firstPres then
local nm = tostring(v.n or "؟")
notifyJoin(nm)
addMsg("النظام", nm .. " دخل الشات", false)
end
end
else
if DR.api then pcall(DR.api.sync, uid, false) end
if FXM.api then pcall(FXM.api.sync, uid, "", 0, false) end
known[uid] = nil
removeTag(uid)
active[uid] = nil
end
end
end
firstPres = false
refreshActive()
end
local okR, rd = fbCall("GET", "/mc/ranks")
if okR then
ranks = (type(rd) == "table") and rd or {}
for us in pairs(ranks) do pcall(applyTag, tonumber(us)) end
for tu in pairs(rankTags) do
if not ranks[tostring(tu)] and not active[tu] and tu ~= LP.UserId and tu ~= devId then removeTag(tu) end
end
end
local okD, dd = fbCall("GET", "/mc/dragon")
if okD then DR.set = (type(dd) == "table") and dd or {} end
DR.ok = (LP.Name == DEV_NAME) or (DR.set[tostring(LP.UserId)] ~= nil)
local okR, rr = fbCall("GET", "/mc/roar")
if okR then RO.set = (type(rr) == "table") and rr or {} end
RO.ok = (LP.Name == DEV_NAME) or (RO.set[tostring(LP.UserId)] ~= nil)
DR.ensure()
task.wait(4)
end
end)
end
local function findPlayer(q)
q = q:lower()
local part
for _, p in ipairs(Players:GetPlayers()) do
local a, b = p.Name:lower(), p.DisplayName:lower()
if a == q or b == q then return p end
if not part and (a:find(q, 1, true) or b:find(q, 1, true)) then part = p end
end
return part
end
local function transportSend(text, to)
if useFB then
local ok = fbCall("POST", SRV .. "/chat", {u = LP.UserId, n = LP.DisplayName, m = text, t = os.time(), to = to})
return ok
end
return false
end
RO.send = transportSend
function CMD.chunks(text)
local out, i, n = {}, 1, #text
while i <= n do
local j = math.min(n, i + 1499)
if j < n then
while j > i do
local b = text:byte(j + 1)
if b and b >= 128 and b < 192 then j = j - 1 else break end
end
end
out[#out + 1] = text:sub(i, j)
i = j + 1
end
if #out == 0 then out[1] = text end
return out
end
local function sendMessage()
local text = input.Text:gsub("^%s+", ""):gsub("%s+$", "")
if text == "" then return end
if keyHash(text) == "713042376-2047836936" then
input.Text = ""
RO.fire()
return
end
local c1, nm, bd = text:match("^/(%S+)%s+(%S+)%s+(.+)$")
local tp
if c1 == "w" or c1 == "خاص" then
tp = findPlayer(nm)
if not tp or tp == LP then
addMsg("النظام", "اللاعب مو بالسيرفر", true)
return
end
text = bd
end
local parts = CMD.chunks(text)
local toU = tp and tp.UserId or nil
for _, pt in ipairs(parts) do
if tp then
addMsg("[خاص ← " .. tp.DisplayName .. "] " .. nameOf(LP.DisplayName, LP.UserId), pt, true, tp.UserId)
else
addMsg(nameOf(LP.DisplayName, LP.UserId), pt, true, LP.UserId)
end
end
if not tp then showBubble(parts[1]) end
input.Text = ""
task.spawn(function()
for _, pt in ipairs(parts) do
if not transportSend(pt, toU) then
addMsg("النظام", "فشل الإرسال، تأكد من رابط Firebase والإنترنت.", true)
break
end
end
end)
end
sendBtn.MouseButton1Click:Connect(sendMessage)
input.FocusLost:Connect(function(enter) if enter then sendMessage() end end)
local function pmSend()
local text = pmInput.Text:gsub("^%s+", ""):gsub("%s+$", "")
if text == "" or not pmTarget then return end
local uid = pmTarget.uid
if not Players:GetPlayerByUserId(uid) then
pmPush(uid, "النظام", "اللاعب مو بالسيرفر", true)
return
end
local parts = CMD.chunks(text)
if transportSend(parts[1], uid) then
pmPush(uid, nameOf(LP.DisplayName, LP.UserId), parts[1], true)
if #parts > 1 then
task.spawn(function()
for pi2 = 2, #parts do
task.wait(0.3)
if not transportSend(parts[pi2], uid) then break end
pmPush(uid, nameOf(LP.DisplayName, LP.UserId), parts[pi2], true)
end
end)
end
pmInput.Text = ""
else
pmPush(uid, "النظام", "فشل الإرسال.", true)
end
end
pmSendB.MouseButton1Click:Connect(pmSend)
pmInput.FocusLost:Connect(function(enter) if enter then pmSend() end end)
if LP.Name == DEV_NAME then
local devBtn = topBtn("رتب", -146, CR(50, 50, 50), GOLD)
devBtn.TextSize = 11
title.Size = UN(1, -190, 0, 24)
sub.Size = UN(1, -190, 0, 16)
local dp = IN("Frame")
dp.AnchorPoint = Vector2.new(0.5, 0.5)
dp.Position = UN(0.5, 0, 0.55, 0)
dp.Size = UO(320, 292)
dp.BackgroundColor3 = BLACK
dp.BorderSizePixel = 0
dp.Visible = false
dp.ZIndex = 60
dp.Parent = main
corner(dp, 12)
local dps = IN("UIStroke")
dps.Color = GOLD
dps.Thickness = 2
dps.Parent = dp
local function dl(text, y, h, ts, col)
local l = IN("TextLabel")
l.BackgroundTransparency = 1
l.Size = UN(1, -20, 0, h)
l.Position = UO(10, y)
l.Text = text
l.TextSize = ts
l.Font = Enum.Font.GothamBold
l.TextColor3 = col or WHITE
l.ZIndex = 61
l.Parent = dp
return l
end
local function db(text, x, y, w, h, bg, fg)
local b = IN("TextButton")
b.Position = UO(x, y)
b.Size = UO(w, h)
b.BackgroundColor3 = bg
b.Text = text
b.TextSize = 14
b.Font = Enum.Font.GothamBold
b.TextColor3 = fg
b.ZIndex = 61
b.Parent = dp
corner(b, 8)
return b
end
local function dt(ph, x, y, w)
local t = IN("TextBox")
t.Position = UO(x, y)
t.Size = UO(w, 34)
t.BackgroundColor3 = CR(22, 22, 22)
t.PlaceholderText = ph
t.PlaceholderColor3 = CR(130, 130, 130)
t.Text = ""
t.TextColor3 = WHITE
t.TextSize = 14
t.Font = Enum.Font.Gotham
t.ClearTextOnFocus = false
t.ZIndex = 62
t.Parent = dp
corner(t, 8)
return t
end
dl("لوحة الرتب (المطور)", 8, 24, 17, GOLD)
db("x", 282, 6, 30, 26, CR(40, 40, 40), WHITE).MouseButton1Click:Connect(function() dp.Visible = false end)
local dst = dl("", 220, 24, 13, CR(190, 190, 190))
local lockF = IN("Frame")
lockF.BackgroundTransparency = 1
lockF.Size = UN(1, 0, 1, 0)
lockF.ZIndex = 61
lockF.Parent = dp
local keyB = dt("مفتاح المطور...", 20, 70, 280)
keyB.Parent = lockF
local openB = db("فتح", 110, 120, 100, 34, GOLD, BLACK)
openB.Parent = lockF
local mainF = IN("Frame")
mainF.BackgroundTransparency = 1
mainF.Size = UN(1, 0, 1, 0)
mainF.ZIndex = 61
mainF.Visible = false
mainF.Parent = dp
local nameB = dt("اسم اللاعب...", 20, 46, 280)
nameB.Parent = mainF
local rankB = dt("اكتب اسم الرتبة", 20, 88, 280)
rankB.Parent = mainF
local giveB = db("اعطاء رتبة", 20, 134, 135, 38, GOLD, BLACK)
giveB.Parent = mainF
local takeB = db("ازالة الرتبة", 165, 134, 135, 38, CR(60, 60, 60), WHITE)
takeB.Parent = mainF
local dgB = db("اعطاء تنين+وحوش", 20, 178, 135, 34, CR(120, 40, 160), WHITE)
dgB.Parent = mainF
local dtB = db("سحب التنين+وحوش", 165, 178, 135, 34, CR(60, 60, 60), WHITE)
dtB.Parent = mainF
local rgB = db("اعطاء زئير", 20, 216, 135, 34, CR(170, 40, 40), WHITE)
rgB.Parent = mainF
local rtB = db("سحب الزئير", 165, 216, 135, 34, CR(60, 60, 60), WHITE)
rtB.Parent = mainF
dst.Position = UO(10, 256)
local function trim(x) return (x:gsub("^%s+", ""):gsub("%s+$", "")) end
do
local cp = IN("Frame")
cp.AnchorPoint = Vector2.new(0.5, 0.5)
cp.Position = UN(0.5, 0, 0.55, 0)
cp.Size = UO(600, 300)
cp.BackgroundColor3 = BLACK
cp.BorderSizePixel = 0
cp.Visible = false
cp.ZIndex = 70
cp.Parent = main
corner(cp, 12)
local cps = IN("UIStroke")
cps.Color = CR(220, 50, 50)
cps.Thickness = 2
cps.Parent = cp
local function cl(text, x, y, w, h, ts, col)
local l = IN("TextLabel")
l.BackgroundTransparency = 1
l.Size = UO(w, h)
l.Position = UO(x, y)
l.Text = text
l.TextSize = ts
l.Font = Enum.Font.GothamBold
l.TextColor3 = col or WHITE
l.ZIndex = 71
l.Parent = cp
return l
end
local function cb(text, x, y, w, bg, fg)
local b = db(text, x, y, w, 34, bg, fg)
b.Parent = cp
b.ZIndex = 72
b.TextSize = 13
return b
end
cl("أوامر المطور", 10, 8, 200, 24, 17, CR(255, 120, 120)).TextXAlignment = Enum.TextXAlignment.Left
local cx = cb("x", 562, 6, 30, CR(40, 40, 40), WHITE)
cx.Size = UO(30, 26)
cx.MouseButton1Click:Connect(function() cp.Visible = false end)
local tn = dt("اسم اللاعب...", 20, 40, 560)
tn.Parent = cp
tn.ZIndex = 72
local st2 = cl("", 10, 266, 580, 22, 12, CR(190, 190, 190))
local function target()
local tp = findPlayer(trim(tn.Text))
if trim(tn.Text) == "" or not tp then st2.Text = "اللاعب مو بالسيرفر" return nil end
if tp == LP then st2.Text = "ما تكدر على نفسك" return nil end
return tp
end
local function sendCmd(act, label)
local tp = target()
if not tp then return end
if fbCall("PUT", "/mc/cmd/" .. tp.UserId, {a = act, f = LP.UserId, t = os.time()}) then
st2.Text = label .. " ← " .. tp.DisplayName .. " (إذا يشغل السكربت)"
else
st2.Text = "فشل"
end
end
cl("أوامر فورية (على مستخدمي السكربت بس)", 10, 80, 300, 16, 12, CR(190, 190, 190))
cb("قتل", 14, 100, 96, CR(150, 30, 30), WHITE).MouseButton1Click:Connect(function() sendCmd("kill", "قتل") end)
cb("ضرب", 112, 100, 96, CR(170, 90, 20), WHITE).MouseButton1Click:Connect(function() sendCmd("hit", "ضرب") end)
cb("رمي للسما", 210, 100, 96, CR(40, 90, 170), WHITE).MouseButton1Click:Connect(function() sendCmd("launch", "رمي للسما") end)
cb("تطيير مؤقت (15 ثانية)", 14, 140, 292, CR(60, 60, 130), WHITE).MouseButton1Click:Connect(function() sendCmd("float", "تطيير") end)
cl("حظر من السكربت", 10, 182, 300, 16, 12, CR(190, 190, 190))
local function ban(secs, label)
local tp = target()
if not tp then return end
local u = secs and (os.time() + secs) or 0
if fbCall("PUT", "/mc/bans/" .. tp.UserId, {u = u, n = tp.Name}) then
st2.Text = label .. ": " .. tp.DisplayName
else
st2.Text = "فشل"
end
end
cb("حظر 10 دقايق", 14, 198, 96, CR(120, 70, 20), WHITE).MouseButton1Click:Connect(function() ban(600, "حظر مؤقت") end)
cb("حظر دائم", 112, 198, 96, CR(120, 20, 20), WHITE).MouseButton1Click:Connect(function() ban(nil, "حظر دائم") end)
cb("رفع الحظر", 210, 198, 96, CR(30, 110, 50), WHITE).MouseButton1Click:Connect(function()
local tp = findPlayer(trim(tn.Text))
local uid = tp and tp.UserId
if not uid then
local ok2, id2 = pcall(function() return Players:GetUserIdFromNameAsync(trim(tn.Text)) end)
if ok2 then uid = id2 end
end
if uid and fbCall("DELETE", "/mc/bans/" .. uid) then st2.Text = "انرفع الحظر" else st2.Text = "ما لقيت اللاعب" end
end)
cl("اعلان لكل السيرفرات (لكل مستخدمي السكربت)", 310, 80, 280, 16, 12, CR(190, 190, 190))
local ab = dt("اكتب الرسالة...", 314, 100, 200)
ab.Parent = cp
ab.ZIndex = 72
cb("ارسل للكل", 520, 100, 70, CR(30, 110, 160), WHITE).MouseButton1Click:Connect(function()
local t = trim(ab.Text)
if t == "" then st2.Text = "اكتب الرسالة" return end
if #t > 140 then t = t:sub(1, 140) end
local body = {id = tostring(os.time()) .. tostring(math.random(1000, 9999)), n = LP.Name, u = LP.UserId, m = t, t = os.time()}
if fbCall("PUT", "/mc/announce", body) then
st2.Text = "انرسل لكل السيرفرات"
ab.Text = ""
else
st2.Text = "فشل"
end
end)
cl("مشاهد خاصة (تطلع عند كل مستخدمي السكربت)", 310, 146, 280, 16, 12, CR(190, 190, 190))
local function sendAb(kind, label)
local tp = target()
if not tp then return end
local seq = tostring(os.time()) .. tostring(math.random(100, 999))
if fbCall("PUT", "/mc/abuse", {k = kind, u = tp.UserId, c = tostring(LP.UserId), s = seq, t = os.time(), sk = 0}) then
st2.Text = label .. " ← " .. tp.DisplayName
else
st2.Text = "فشل"
end
end
cb("🩸 مسك + فصل راس + اكل ايد", 314, 166, 276, CR(130, 20, 30), WHITE).MouseButton1Click:Connect(function() sendAb(6, "مسك") end)
if LP.Name == DEV_NAME then
cb("👾 الكيان المشوّش (Haethm_H بس)", 314, 206, 276, CR(110, 40, 190), WHITE).MouseButton1Click:Connect(function() sendAb(7, "الكيان المشوّش") end)
end
local ob = db("⚔ أوامر", 190, 6, 86, 26, CR(150, 30, 30), WHITE)
ob.Parent = mainF
ob.MouseButton1Click:Connect(function() cp.Visible = not cp.Visible cp.ZIndex = 70 end)
end
do
local ap = IN("Frame")
ap.AnchorPoint = Vector2.new(0.5, 0.5)
ap.Position = UN(0.5, 0, 0.55, 0)
ap.Size = UO(600, 324)
ap.BackgroundColor3 = BLACK
ap.BorderSizePixel = 0
ap.Visible = false
ap.ZIndex = 70
ap.Parent = main
corner(ap, 12)
local aps = IN("UIStroke")
aps.Color = CR(180, 60, 255)
aps.Thickness = 2
aps.Parent = ap
local function al(text, x, y, w, h, ts, col)
local l = IN("TextLabel")
l.BackgroundTransparency = 1
l.Size = UO(w, h)
l.Position = UO(x, y)
l.Text = text
l.TextSize = ts
l.Font = Enum.Font.GothamBold
l.TextColor3 = col or WHITE
l.TextXAlignment = Enum.TextXAlignment.Left
l.ZIndex = 71
l.Parent = ap
return l
end
local function ab(text, x, y, w, bg, fg)
local b = db(text, x, y, w, 34, bg, fg)
b.Parent = ap
b.ZIndex = 72
b.TextSize = 13
return b
end
local function ib(ph, x, y, w)
local b = dt(ph, x, y, w)
b.Parent = ap
b.ZIndex = 72
return b
end
al("ابيوز الادمن + ملاحظة", 14, 8, 300, 24, 17, CR(220, 150, 255))
local ax = ab("x", 560, 6, 30, CR(40, 40, 40), WHITE)
ax.Size = UO(30, 26)
ax.MouseButton1Click:Connect(function() ap.Visible = false end)
-- العمود الايسر: المعركة
local tn2 = ib("اللاعب الي يصير عليه (للاحداث 1-4، فاضي = انا)", 14, 40, 270)
local cn = ib("الشخصية 1 (انت: الي يخسر) - حساب روبلوكس", 14, 82, 270)
local cn2 = ib("الشخصية 2 (العدو) - حساب روبلوكس", 14, 124, 270)
local szb = ib("الحجم", 14, 166, 130)
szb.Text = "100"
local st4 = al("", 14, 292, 270, 22, 12, CR(190, 190, 190))
local skySel = 0
local function fire(kind, label)
local name = trim(tn2.Text)
local uid
if name == "" then
uid = LP.UserId
else
local tp = findPlayer(name)
if not tp then st4.Text = "اللاعب مو بالسيرفر" return end
uid = tp.UserId
end
local seq = tostring(os.time()) .. tostring(math.random(100, 999))
if fbCall("PUT", "/mc/abuse", {k = kind, u = uid, c = trim(cn.Text), s = seq, t = os.time(), sk = skySel}) then
st4.Text = label
else
st4.Text = "فشل"
end
end
ab("⏹ ايقاف", 154, 166, 130, CR(60, 60, 60), WHITE).MouseButton1Click:Connect(function() fire(0, "انوقف") end)
ab("🥊 ملحمة المعركة + اغاني حماسية", 14, 208, 270, CR(200, 60, 20), WHITE).MouseButton1Click:Connect(function()
local name = trim(tn2.Text)
local uid
if name == "" then
uid = LP.UserId
else
local tp = findPlayer(name)
if not tp then st4.Text = "اللاعب مو بالسيرفر" return end
uid = tp.UserId
end
local c1, c2 = trim(cn.Text), trim(cn2.Text)
if c1 == "" or c2 == "" then st4.Text = "اكتب اسم الشخصيتين" return end
task.spawn(function()
local mu = nil
local spv0 = CMD.SPDV[CMD.spdI]
if CMD.pubSpd then CMD.pubSpd(spv0) end
local seq = tostring(os.time()) .. tostring(math.random(100, 999))
local body = {k = 5, u = uid, c = c1, c2 = c2, z = tonumber(szb.Text) or 100, sp = spv0, s = seq, t = os.time(), sk = skySel, mu = mu}
if fbCall("PUT", "/mc/abuse", body) then st4.Text = "🥊 بدأت الملحمة" .. (mu and (" - " .. mu.n) or "") else st4.Text = "فشل" end
end)
end)
CMD.spdI = 4
CMD.SPDV = {0.25, 0.5, 0.75, 1, 1.5, 2, 3, 5}
do
local songBtn = ab("🎵 اختار اغنية (تسمع للمفعلين)", 14, 250, 270, CR(40, 90, 160), WHITE)
local spf = IN("Frame")
spf.Size = UO(520, 276) spf.Position = UO(40, 24)
spf.BackgroundColor3 = CR(16, 16, 22) spf.BorderSizePixel = 0 spf.ZIndex = 80 spf.Visible = false spf.Parent = ap
corner(spf, 10)
local function pl(text, x, y, w, h, ts, col)
local l = IN("TextLabel")
l.BackgroundTransparency = 1 l.Position = UO(x, y) l.Size = UO(w, h) l.Text = text l.TextSize = ts
l.Font = Enum.Font.GothamBold l.TextColor3 = col or WHITE l.ZIndex = 82 l.Parent = spf
return l
end
local function pb(text, x, y, w, h, bg)
local b = IN("TextButton")
b.Position = UO(x, y) b.Size = UO(w, h) b.BackgroundColor3 = bg or CR(45, 45, 55) b.Text = text
b.TextSize = 12 b.Font = Enum.Font.GothamBold b.TextColor3 = WHITE b.ZIndex = 83 b.Parent = spf
corner(b, 8)
return b
end
pl("🎵 اغاني المعركة (حماسية)", 14, 6, 400, 24, 16, CR(255, 215, 0))
pb("x", 484, 6, 30, 26, CR(60, 30, 30)).MouseButton1Click:Connect(function() spf.Visible = false end)
local sq = IN("TextBox")
sq.Position = UO(14, 36) sq.Size = UO(380, 32) sq.BackgroundColor3 = CR(28, 28, 36) sq.PlaceholderText = "ابحث عن اغنية..."
sq.PlaceholderColor3 = CR(130, 130, 130) sq.Text = "" sq.TextColor3 = WHITE sq.TextSize = 14 sq.Font = Enum.Font.Gotham
sq.ClearTextOnFocus = false sq.ZIndex = 83 sq.Parent = spf
corner(sq, 8)
local lst = IN("ScrollingFrame")
lst.Position = UO(14, 112) lst.Size = UO(492, 154) lst.BackgroundColor3 = CR(10, 10, 14) lst.BorderSizePixel = 0
lst.ScrollBarThickness = 5 lst.CanvasSize = UO(0, 0) lst.AutomaticCanvasSize = Enum.AutomaticSize.Y lst.ZIndex = 82 lst.Parent = spf
corner(lst, 8)
local ll = IN("UIListLayout")
ll.Padding = UDim.new(0, 4) ll.Parent = lst
local function setPick(tr)
CMD.picked = tr
if tr and CMD.playPicked then CMD.playPicked(tr) end
songBtn.Text = tr and ("🎵 " .. tr.n:sub(1, 30)) or "🎵 اختار اغنية (تسمع للمفعلين)"
spf.Visible = false
end
local function showRes(res)
for _, c in ipairs(lst:GetChildren()) do if c:IsA("TextButton") then c:Destroy() end end
local function row(text, tr)
local b = IN("TextButton")
b.Size = UN(1, -8, 0, 30) b.BackgroundColor3 = CR(34, 34, 44) b.Text = text b.TextSize = 12 b.Font = Enum.Font.GothamBold
b.TextColor3 = WHITE b.TextXAlignment = Enum.TextXAlignment.Left b.ZIndex = 84 b.Parent = lst
corner(b, 6)
b.MouseButton1Click:Connect(function() setPick(tr) end)
end
for _, tr in ipairs(res) do row("  ▶ " .. tr.n:sub(1, 48) .. (tr.a ~= "" and ("  -  " .. tr.a:sub(1, 18)) or ""), tr) end
end
local function doSearch(q)
if q == "" then return end
st4.Text = "جاي ادور..."
task.spawn(function()
local res = CMD.searchTracks and CMD.searchTracks(q, 15) or {}
showRes(res)
st4.Text = (#res > 0) and ("لكيت " .. #res .. " اغنية") or "ما لكيت شي"
end)
end
pb("🔍 بحث", 402, 36, 104, 32, CR(40, 90, 160)).MouseButton1Click:Connect(function() doSearch(trim(sq.Text)) end)
local CH = {{"ملحمي", "epic battle music"}, {"بوس فايت", "boss fight music"}, {"هانز زيمر", "hans zimmer epic"}, {"فونك", "aggressive phonk"}, {"هاردستايل", "hardstyle"}, {"اوركسترا", "epic orchestral war"}, {"روك حرب", "epic rock battle"}, {"تريلر", "epic trailer music"}}
for i, c in ipairs(CH) do
pb(c[1], 14 + ((i - 1) % 4) * 125, 74 + math.floor((i - 1) / 4) * 18, 120, 17, CR(70, 40, 100)).MouseButton1Click:Connect(function() sq.Text = c[2] doSearch(c[2]) end)
end
showRes({})
songBtn.MouseButton1Click:Connect(function() spf.Visible = not spf.Visible end)
al("⏱ سرعة المعركة (تتغير حتى وهي شغالة)", 300, 256, 286, 16, 12, CR(190, 190, 190))
local spl = IN("TextLabel")
spl.BackgroundTransparency = 1 spl.Position = UO(364, 276) spl.Size = UO(158, 34) spl.Text = "x1"
spl.TextSize = 18 spl.Font = Enum.Font.GothamBlack spl.TextColor3 = CR(255, 215, 0) spl.ZIndex = 72 spl.Parent = ap
local function setSpd(d)
CMD.spdI = math.max(1, math.min(#CMD.SPDV, CMD.spdI + d))
local v = CMD.SPDV[CMD.spdI]
spl.Text = "x" .. tostring(v)
if CMD.pubSpd then CMD.pubSpd(v) end
end
ab("➖", 300, 276, 60, CR(120, 40, 40), WHITE).MouseButton1Click:Connect(function() setSpd(-1) end)
ab("➕", 526, 276, 60, CR(40, 120, 60), WHITE).MouseButton1Click:Connect(function() setSpd(1) end)
end
-- العمود الايمن
al("احداث (1000 غرض + اضواء + حجم كبير)", 300, 40, 286, 16, 12, CR(190, 190, 190))
ab("🎆 حفلة نيون", 300, 58, 138, CR(120, 40, 170), WHITE).MouseButton1Click:Connect(function() fire(1, "🎆 حفلة نيون") end)
ab("🧙 العملاق", 448, 58, 138, CR(40, 90, 170), WHITE).MouseButton1Click:Connect(function() fire(2, "🧙 العملاق") end)
ab("🌧 مطر 1000", 300, 98, 138, CR(170, 100, 20), WHITE).MouseButton1Click:Connect(function() fire(3, "🌧 مطر 1000") end)
ab("🔴 الجحيم", 448, 98, 138, CR(160, 30, 30), WHITE).MouseButton1Click:Connect(function() fire(4, "🔴 الجحيم") end)
local skyLbl = al("لون السما: تلقائي", 300, 142, 286, 16, 12, CR(190, 190, 190))
local SKYN = {"تلقائي", "احمر", "ازرق", "بنفسجي", "وردي", "اخضر", "ذهبي", "ظلام"}
local SKYC = {CR(60, 60, 60), CR(220, 40, 40), CR(40, 90, 230), CR(140, 60, 220), CR(240, 90, 190), CR(40, 180, 80), CR(235, 190, 40), CR(15, 15, 25)}
for i = 1, 8 do
local sb = db(i == 1 and "تلقائي" or "", 300 + (i - 1) * 36, 160, 33, 28, SKYC[i], WHITE)
sb.Parent = ap
sb.ZIndex = 72
sb.TextSize = 9
sb.MouseButton1Click:Connect(function()
skySel = i - 1
skyLbl.Text = "لون السما: " .. SKYN[i]
end)
end
al("ملاحظة تطلع فوق خانة الارسال (لمستخدمي السكربت)", 300, 200, 286, 16, 12, CR(190, 190, 190))
local nb = ib("اكتب الملاحظة...", 300, 218, 150)
ab("نشر", 456, 218, 60, GOLD, BLACK).MouseButton1Click:Connect(function()
local t = trim(nb.Text)
if t == "" then st4.Text = "اكتب الملاحظة" return end
if #t > 120 then t = t:sub(1, 120) end
if fbCall("PUT", "/mc/note", {m = t, s = os.time()}) then st4.Text = "اننشرت الملاحظة" else st4.Text = "فشل" end
end)
ab("مسح", 520, 218, 66, CR(60, 60, 60), WHITE).MouseButton1Click:Connect(function()
if fbCall("DELETE", "/mc/note") then st4.Text = "انمسحت الملاحظة" nb.Text = "" else st4.Text = "فشل" end
end)
local obp = db("🎆 ابيوز", 98, 6, 86, 26, CR(120, 40, 160), WHITE)
obp.Parent = mainF
obp.MouseButton1Click:Connect(function() ap.Visible = not ap.Visible end)
end
openB.MouseButton1Click:Connect(function()
if keyHash(trim(keyB.Text)) == "776094449-2532762072" then
lockF.Visible = false
mainF.Visible = true
dst.Text = ""
else
dst.Text = "المفتاح غلط"
end
end)
giveB.MouseButton1Click:Connect(function()
local tp = findPlayer(trim(nameB.Text))
if trim(nameB.Text) == "" or not tp then
dst.Text = "اللاعب مو بالسيرفر"
return
end
local rk = trim(rankB.Text)
if rk == "" then dst.Text = "اكتب اسم الرتبة" return end
if fbCall("PUT", "/mc/ranks/" .. tp.UserId, {r = rk, n = tp.Name}) then
ranks[tostring(tp.UserId)] = {r = rk, n = tp.Name}
pcall(applyTag, tp.UserId)
dst.Text = "انعطت " .. tp.DisplayName .. " رتبة " .. rk
else
dst.Text = "فشل (تأكد من الإنترنت وFirebase)"
end
end)
takeB.MouseButton1Click:Connect(function()
local tp = findPlayer(trim(nameB.Text))
if trim(nameB.Text) == "" or not tp then
dst.Text = "اللاعب مو بالسيرفر"
return
end
if fbCall("DELETE", "/mc/ranks/" .. tp.UserId) then
ranks[tostring(tp.UserId)] = nil
removeTag(tp.UserId)
pcall(applyTag, tp.UserId)
dst.Text = "انشالت الرتبة من " .. tp.DisplayName
else
dst.Text = "فشل"
end
end)
dgB.MouseButton1Click:Connect(function()
local tp = findPlayer(trim(nameB.Text))
if trim(nameB.Text) == "" or not tp then dst.Text = "اللاعب مو بالسيرفر" return end
if fbCall("PUT", "/mc/dragon/" .. tp.UserId, {n = tp.Name}) then
DR.set[tostring(tp.UserId)] = {n = tp.Name}
dst.Text = "انعطى " .. tp.DisplayName .. " التنين"
else
dst.Text = "فشل (تأكد من الإنترنت وFirebase)"
end
end)
dtB.MouseButton1Click:Connect(function()
local tp = findPlayer(trim(nameB.Text))
if trim(nameB.Text) == "" or not tp then dst.Text = "اللاعب مو بالسيرفر" return end
if fbCall("DELETE", "/mc/dragon/" .. tp.UserId) then
DR.set[tostring(tp.UserId)] = nil
dst.Text = "انسحب التنين من " .. tp.DisplayName
else
dst.Text = "فشل"
end
end)
rgB.MouseButton1Click:Connect(function()
local tp = findPlayer(trim(nameB.Text))
if trim(nameB.Text) == "" or not tp then dst.Text = "اللاعب مو بالسيرفر" return end
if fbCall("PUT", "/mc/roar/" .. tp.UserId, {n = tp.Name}) then
RO.set[tostring(tp.UserId)] = {n = tp.Name}
dst.Text = "انعطى " .. tp.DisplayName .. " زر الزئير 🦁"
else
dst.Text = "فشل (تأكد من الإنترنت وFirebase)"
end
end)
rtB.MouseButton1Click:Connect(function()
local tp = findPlayer(trim(nameB.Text))
if trim(nameB.Text) == "" or not tp then dst.Text = "اللاعب مو بالسيرفر" return end
if fbCall("DELETE", "/mc/roar/" .. tp.UserId) then
RO.set[tostring(tp.UserId)] = nil
dst.Text = "انسحب الزئير من " .. tp.DisplayName
else
dst.Text = "فشل"
end
end)
devBtn.MouseButton1Click:Connect(function() dp.Visible = not dp.Visible end)
;(function()
local hub = IN("Frame")
hub.AnchorPoint = Vector2.new(0.5, 0.5)
hub.Position = UN(0.5, 0, 0.55, 0)
hub.Size = UO(472, 318)
hub.BackgroundColor3 = CR(10, 10, 10)
hub.BorderSizePixel = 0
hub.Visible = false
hub.ZIndex = 55
hub.Parent = main
corner(hub, 12)
local hs = IN("UIStroke")
hs.Color = GOLD
hs.Thickness = 2
hs.Parent = hub
local function hb(text, x, y, w, h, bg, fg, par)
local b = IN("TextButton")
b.Position = UO(x, y)
b.Size = UO(w, h)
b.BackgroundColor3 = bg
b.Text = text
b.TextSize = 14
b.Font = Enum.Font.GothamBold
b.TextColor3 = fg
b.ZIndex = 61
b.Parent = par or hub
corner(b, 8)
return b
end
local function hl(text, x, y, w, h, ts, col, par)
local l = IN("TextLabel")
l.BackgroundTransparency = 1
l.Size = UO(w, h)
l.Position = UO(x, y)
l.Text = text
l.TextSize = ts
l.Font = Enum.Font.GothamBold
l.TextColor3 = col
l.ZIndex = 61
l.Parent = par or hub
return l
end
-- العمود الايمن: تنين وزئير وسر Firebase
local side = IN("Frame")
side.BackgroundTransparency = 1
side.Position = UO(326, 4)
side.Size = UO(140, 304)
side.ZIndex = 58
side.Visible = false
side.Parent = hub
hl("تنين وزئير", 0, 4, 140, 20, 15, GOLD, side)
local dragB = hb("🐉 تنين", 4, 30, 132, 46, CR(60, 40, 90), WHITE, side)
dragB.TextSize = 17
dragB.MouseButton1Click:Connect(function()
if DR.api then DR.api.toggle() else addMsg("النظام", "التنين لسه ينحمل.", true) end
end)
local roarB = hb("🦁 زئير", 4, 84, 132, 46, CR(150, 40, 40), WHITE, side)
roarB.TextSize = 17
roarB.MouseButton1Click:Connect(function() RO.fire() end)
hl("سر Firebase (بجهازك بس)", 0, 152, 140, 16, 11, CR(190, 190, 190), side)
local S4 = {}
S4.b = IN("TextBox")
S4.b.Position = UO(4, 172)
S4.b.Size = UO(132, 32)
S4.b.BackgroundColor3 = CR(22, 22, 22)
S4.b.PlaceholderText = ADM.s and "محفوظ ✓" or "الصق السر..."
S4.b.PlaceholderColor3 = CR(130, 130, 130)
S4.b.Text = ""
S4.b.TextColor3 = WHITE
S4.b.TextSize = 12
S4.b.Font = Enum.Font.Gotham
S4.b.ClearTextOnFocus = false
S4.b.ZIndex = 62
S4.b.Parent = side
corner(S4.b, 8)
S4.v = hb("حفظ", 4, 210, 132, 30, GOLD, BLACK, side)
S4.m = hl(ADM.s and "الحماية مفعلة" or "الحماية مطفية", 0, 246, 140, 18, 11, CR(150, 220, 150), side)
S4.v.MouseButton1Click:Connect(function()
local t = S4.b.Text:gsub("%s+", "")
if #t < 10 then S4.m.Text = "السر غلط" return end
ADM.s = t
pcall(function() writefile("mc_admin.txt", t) end)
S4.b.Text = ""
S4.m.Text = "انحفظ، مفعلة"
end)
-- بوابة المفتاح
local gate = IN("Frame")
gate.BackgroundTransparency = 1
gate.Size = UN(1, 0, 1, 0)
gate.ZIndex = 58
gate.Parent = hub
hl("مؤثرات ووحوش وتنين وزئير", 86, 70, 300, 24, 17, GOLD, gate)
local gk = IN("TextBox")
gk.Position = UO(86, 110)
gk.Size = UO(300, 38)
gk.BackgroundColor3 = CR(22, 22, 22)
gk.PlaceholderText = "مفتاح المطور..."
gk.PlaceholderColor3 = CR(130, 130, 130)
gk.Text = ""
gk.TextColor3 = WHITE
gk.TextSize = 15
gk.Font = Enum.Font.Gotham
gk.ClearTextOnFocus = false
gk.ZIndex = 62
gk.Parent = gate
corner(gk, 8)
local go = hb("فتح", 186, 162, 100, 36, GOLD, BLACK, gate)
local gmsg = hl("", 86, 208, 300, 22, 13, CR(255, 120, 120), gate)
local unlocked = false
local function place()
local p = FXM.api and FXM.api.panel
if p then
p.Parent = hub
p.AnchorPoint = Vector2.new(0, 0)
p.Position = UO(4, 4)
p.Visible = true
end
end
go.MouseButton1Click:Connect(function()
if keyHash(trim(gk.Text)) == "2659757431-3426350431" then
gk.Text = ""
unlocked = true
gate.Visible = false
side.Visible = true
place()
else
gmsg.Text = "المفتاح غلط"
end
end)
local hx = hb("x", 436, 6, 30, 26, CR(40, 40, 40), WHITE)
hx.ZIndex = 70
hx.MouseButton1Click:Connect(function() hub.Visible = false end)
local fxTop = topBtn("✨", -182, CR(50, 50, 50), GOLD)
fxTop.MouseButton1Click:Connect(function()
hub.Visible = not hub.Visible
if hub.Visible and unlocked then place() end
end)
end)()
end
local stkBtn = IN("TextButton")
stkBtn.Position = UN(1, -108, 1, -38)
stkBtn.Size = UO(40, 36)
stkBtn.BackgroundColor3 = CR(35, 35, 35)
stkBtn.Text = "🙂"
stkBtn.TextSize = 20
stkBtn.Font = Enum.Font.GothamBold
stkBtn.TextColor3 = WHITE
stkBtn.Parent = chatPage
corner(stkBtn, 8)
local panel = IN("ScrollingFrame")
panel.Name = "StickerPanel"
panel.Visible = false
panel.Position = UN(0, 0, 1, -200)
panel.Size = UN(1, 0, 0, 158)
panel.BackgroundColor3 = CR(12, 12, 12)
panel.BorderSizePixel = 0
panel.ScrollBarThickness = 3
panel.CanvasSize = UN()
panel.AutomaticCanvasSize = Enum.AutomaticSize.Y
panel.ZIndex = 50
panel.Parent = chatPage
corner(panel, 10)
local pst = IN("UIStroke")
pst.Color = WHITE
pst.Thickness = 2
pst.Parent = panel
animate(pst, SEQ_BW, 140)
local pgrid = IN("UIGridLayout")
pgrid.CellSize = UO(64, 64)
pgrid.CellPadding = UO(6, 6)
pgrid.HorizontalAlignment = Enum.HorizontalAlignment.Center
pgrid.Parent = panel
local ppad = IN("UIPadding")
ppad.PaddingTop = UDim.new(0, 8)
ppad.PaddingBottom = UDim.new(0, 8)
ppad.Parent = panel
local function sendSticker(i)
if not useFB then
addMsg("النظام", "الاتصال مو شغال، الملصق ما ينرسل.", true)
return
end
local ok = fbCall("POST", SRV .. "/chat", {u = LP.UserId, n = LP.DisplayName, m = "S:" .. string.format("%03d", i), t = os.time()})
if ok then
addStickerMsg(nameOf(LP.DisplayName, LP.UserId), i, true, LP.UserId)
showBubble("", nil, i)
else
addMsg("النظام", "فشل إرسال الملصق.", true)
end
end
local panelBuilt = false
local function buildPanel()
if panelBuilt then return end
panelBuilt = true
for i = 1, STK_COUNT do
local b = IN("ImageButton")
b.BackgroundColor3 = CR(28, 28, 28)
b.BackgroundTransparency = 0.2
b.Image = stkAsset(i) or ""
b.ZIndex = 51
b.LayoutOrder = i
b.Parent = panel
corner(b, 8)
b.MouseButton1Click:Connect(function()
panel.Visible = false
sendSticker(i)
end)
end
end
stkBtn.MouseButton1Click:Connect(function()
if not stkReady() then
addMsg("النظام", "الملصقات مو محملة. حط رابط STICKERS_URL بالسكربت.", true)
return
end
buildPanel()
panel.Visible = not panel.Visible
end)
task.spawn(function()
while gui.Parent do
refreshActive()
task.wait(1)
end
end)
local sound = IN("Sound")
sound.Name = "MethamSound"
sound.Volume = 1
sound.Looped = false
sound.Parent = SoundService
local APP_NAME = "Metham"
local AUDIUS = "https://api.audius.co/v1"
local FAV_FILE = "mc_fav.json"
local GRAY = CR(30, 30, 30)
local function mkBtn(parent, text, size, pos, bg, fg, ts)
local b = IN("TextButton")
b.Size = size
b.Position = pos
b.BackgroundColor3 = bg or GRAY
b.Text = text
b.TextSize = ts or 13
b.Font = Enum.Font.GothamBold
b.TextColor3 = fg or WHITE
b.AutoButtonColor = true
b.Parent = parent
corner(b, 7)
return b
end
local function mkText(parent, text, size, pos, ts, color, align)
local l = IN("TextLabel")
l.BackgroundTransparency = 1
l.Size = size
l.Position = pos
l.Text = text
l.TextSize = ts or 13
l.Font = Enum.Font.GothamBold
l.TextColor3 = color or WHITE
l.TextXAlignment = align or Enum.TextXAlignment.Center
l.TextTruncate = Enum.TextTruncate.AtEnd
l.Parent = parent
return l
end
local favs = {}
if isfile and readfile and exists(FAV_FILE) then
pcall(function() favs = HttpService:JSONDecode(readfile(FAV_FILE)) end)
if type(favs) ~= "table" then favs = {} end
end
local function saveFavs()
if writefile then pcall(function() writefile(FAV_FILE, HttpService:JSONEncode(favs)) end) end
end
local function isFav(id)
for _, f in ipairs(favs) do if f.id == id then return true end end
return false
end
local queue, qi, current = {}, 0, nil
local playToken = 0
local tabNames = {"مكتبتي", "دوّر", "الصوت"}
local tabBtns, tabPages = {}, {}
local tabsBar = IN("Frame")
tabsBar.Size = UN(1, 0, 0, 28)
tabsBar.BackgroundTransparency = 1
tabsBar.Parent = songsPage
local host = IN("Frame")
host.Position = UO(0, 32)
host.Size = UN(1, 0, 0, 150)
host.BackgroundColor3 = CR(0, 0, 0)
host.BackgroundTransparency = 0.45
host.BorderSizePixel = 0
host.Parent = songsPage
corner(host, 8)
local function showTab(n)
for i, p in ipairs(tabPages) do
p.Visible = (i == n)
tabBtns[i].BackgroundColor3 = (i == n) and WHITE or GRAY
tabBtns[i].TextColor3 = (i == n) and BLACK or WHITE
end
end
for i, nm in ipairs(tabNames) do
local b = mkBtn(tabsBar, nm, UN(1 / 3, -4, 1, 0), UN((i - 1) / 3, 2, 0, 0), GRAY, WHITE, 13)
tabBtns[i] = b
local pg = IN("Frame")
pg.Size = UDim2.fromScale(1, 1)
pg.BackgroundTransparency = 1
pg.Visible = false
pg.Parent = host
tabPages[i] = pg
b.MouseButton1Click:Connect(function() showTab(i) end)
end
local nowPlaying = mkText(songsPage, "ماكو شي شغّال", UN(1, 0, 0, 18), UO(0, 186), 12, CR(210, 210, 210))
local bar = IN("TextButton")
bar.Text = ""
bar.AutoButtonColor = false
bar.Position = UO(0, 210)
bar.Size = UN(1, 0, 0, 8)
bar.BackgroundColor3 = CR(45, 45, 45)
bar.BorderSizePixel = 0
bar.Parent = songsPage
corner(bar, 4)
local fill = IN("Frame")
fill.Size = UDim2.fromScale(0, 1)
fill.BackgroundColor3 = WHITE
fill.BorderSizePixel = 0
fill.Parent = bar
corner(fill, 4)
local timeL = mkText(songsPage, "00:00", UN(0.5, 0, 0, 14), UO(0, 220), 11, CR(170, 170, 170), Enum.TextXAlignment.Left)
local timeR = mkText(songsPage, "00:00", UN(0.5, 0, 0, 14), UN(0.5, 0, 0, 220), 11, CR(170, 170, 170), Enum.TextXAlignment.Right)
local function fmt(t)
t = math.max(0, math.floor(t or 0))
return string.format("%02d:%02d", math.floor(t / 60), t % 60)
end
bar.InputBegan:Connect(function(i)
if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
if sound.TimeLength > 0 then
local f = math.clamp((i.Position.X - bar.AbsolutePosition.X) / math.max(bar.AbsoluteSize.X, 1), 0, 1)
sound.TimePosition = f * sound.TimeLength
end
end
end)
task.spawn(function()
while gui.Parent do
local len = sound.TimeLength
if len and len > 0 then
fill.Size = UDim2.fromScale(math.clamp(sound.TimePosition / len, 0, 1), 1)
else
fill.Size = UDim2.fromScale(0, 1)
end
timeL.Text = fmt(sound.TimePosition)
timeR.Text = fmt(len)
task.wait(0.25)
end
end)
local function makeList(parent, topOffset)
local sf = IN("ScrollingFrame")
sf.Position = UO(4, topOffset)
sf.Size = UN(1, -8, 1, -topOffset - 4)
sf.BackgroundTransparency = 1
sf.BorderSizePixel = 0
sf.ScrollBarThickness = 3
sf.AutomaticCanvasSize = Enum.AutomaticSize.Y
sf.CanvasSize = UN()
sf.Parent = parent
local lo = IN("UIListLayout")
lo.Padding = UDim.new(0, 4)
lo.Parent = sf
return sf
end
local libItems = {}
local playItem
local function fillList(sf, items, onPick)
for _, c in ipairs(sf:GetChildren()) do
if c:IsA("TextButton") then c:Destroy() end
end
for i, it in ipairs(items) do
local b = IN("TextButton")
b.Size = UN(1, -6, 0, 30)
b.BackgroundColor3 = CR(22, 22, 22)
b.Text = "▶  " .. it.name
b.TextSize = 13
b.Font = Enum.Font.GothamBold
b.TextColor3 = WHITE
b.TextTruncate = Enum.TextTruncate.AtEnd
b.LayoutOrder = i
b.Parent = sf
corner(b, 7)
local st = IN("UIStroke")
st.Color = WHITE
st.Thickness = 1
st.Transparency = 0.5
st.Parent = b
b.MouseButton1Click:Connect(function() onPick(items, i) end)
end
end
local libList = makeList(tabPages[1], 4)
local function refreshLibrary()
libItems = {}
for _, s in ipairs(SONGS) do libItems[#libItems + 1] = {kind = "rbx", id = s[2], name = s[1]} end
for _, f in ipairs(favs) do libItems[#libItems + 1] = {kind = f.kind or "au", id = f.id, name = f.name, url = f.url} end
fillList(libList, libItems, function(list, i) task.spawn(playItem, list, i) end)
end
local searchBox = IN("TextBox")
searchBox.Position = UO(4, 4)
searchBox.Size = UN(1, -62, 0, 28)
searchBox.BackgroundColor3 = CR(22, 22, 22)
searchBox.PlaceholderText = "اسم الأغنية..."
searchBox.PlaceholderColor3 = CR(130, 130, 130)
searchBox.Text = ""
searchBox.TextColor3 = WHITE
searchBox.TextSize = 13
searchBox.Font = Enum.Font.Gotham
searchBox.ClearTextOnFocus = false
searchBox.Parent = tabPages[2]
corner(searchBox, 7)
local searchBtn = mkBtn(tabPages[2], "دوّر", UO(50, 28), UN(1, -54, 0, 4), WHITE, BLACK, 13)
local resList = makeList(tabPages[2], 64)
local searchStatus = mkText(tabPages[2], "", UN(1, -8, 0, 20), UO(4, 68), 12, CR(170, 170, 170))
local JAMENDO_ID = ""
local function doSearch(qq)
local q = qq or (searchBox.Text:gsub("^%s+", ""):gsub("%s+$", ""))
if q == "" then return end
searchStatus.Text = "جاي أدوّر..."
local items, okAny = {}, false
local ok, data = pcall(function()
local url = AUDIUS .. "/tracks/search?query=" .. HttpService:UrlEncode(q) .. "&limit=15&app_name=" .. APP_NAME
return HttpService:JSONDecode(game:HttpGet(url))
end)
if ok and type(data) == "table" and type(data.data) == "table" then
okAny = true
for _, t in ipairs(data.data) do
if t.id and t.title then
local artist = t.user and t.user.name or ""
items[#items + 1] = {kind = "au", id = tostring(t.id), name = t.title .. (artist ~= "" and (" - " .. artist) or "")}
end
end
end
if JAMENDO_ID ~= "" then
local okJ, dj = pcall(function()
return HttpService:JSONDecode(game:HttpGet("https://api.jamendo.com/v3.0/tracks/?client_id=" .. JAMENDO_ID .. "&format=json&limit=10&audioformat=mp32&search=" .. HttpService:UrlEncode(q)))
end)
if okJ and type(dj) == "table" and type(dj.results) == "table" then
okAny = true
for _, r in ipairs(dj.results) do
if r.audio and r.id then
items[#items + 1] = {kind = "jm", id = "jm" .. tostring(r.id), url = r.audio, name = tostring(r.name or "?") .. (r.artist_name and (" - " .. r.artist_name) or "")}
end
end
end
end
if not okAny then
searchStatus.Text = "فشل البحث (تأكد من الإنترنت)"
return
end
if #items == 0 then
searchStatus.Text = "ما لقيت شي"
fillList(resList, {}, function() end)
return
end
searchStatus.Text = ""
fillList(resList, items, function(list, i) task.spawn(playItem, list, i) end)
end
local quick = IN("ScrollingFrame")
quick.Position = UO(4, 36)
quick.Size = UN(1, -8, 0, 24)
quick.BackgroundTransparency = 1
quick.BorderSizePixel = 0
quick.ScrollBarThickness = 0
quick.AutomaticCanvasSize = Enum.AutomaticSize.X
quick.CanvasSize = UN()
quick.ScrollingDirection = Enum.ScrollingDirection.X
quick.Parent = tabPages[2]
local ql = IN("UIListLayout")
ql.FillDirection = Enum.FillDirection.Horizontal
ql.Padding = UDim.new(0, 4)
ql.Parent = quick
for k, g in ipairs({{"حزين", "sad"}, {"راب", "rap"}, {"هادئ", "chill"}, {"عربي", "arabic"}, {"حماس", "energy"}, {"لوفاي", "lofi"}, {"ترند", "trending"}}) do
local qb = mkBtn(quick, g[1], UO(52, 24), UN(), CR(40, 40, 40), WHITE, 12)
qb.LayoutOrder = k
qb.MouseButton1Click:Connect(function()
searchBox.Text = g[2]
task.spawn(doSearch, g[2])
end)
end
searchBtn.MouseButton1Click:Connect(function() task.spawn(doSearch) end)
searchBox.FocusLost:Connect(function(enter) if enter then task.spawn(doSearch) end end)
local volTitle = mkText(tabPages[3], "مستوى الصوت: 50%", UN(1, 0, 0, 24), UO(0, 24), 14)
local track = IN("TextButton")
track.Text = ""
track.AutoButtonColor = false
track.Position = UN(0, 14, 0, 70)
track.Size = UN(1, -28, 0, 12)
track.BackgroundColor3 = CR(45, 45, 45)
track.BorderSizePixel = 0
track.Parent = tabPages[3]
corner(track, 6)
local vfill = IN("Frame")
vfill.Size = UDim2.fromScale(0.5, 1)
vfill.BackgroundColor3 = WHITE
vfill.BorderSizePixel = 0
vfill.Parent = track
corner(vfill, 6)
local function setVol(f)
f = math.clamp(f, 0, 1)
sound.Volume = f * 2
vfill.Size = UDim2.fromScale(f, 1)
volTitle.Text = "مستوى الصوت: " .. math.floor(f * 100 + 0.5) .. "%"
end
setVol(0.5)
do
local dragging = false
local function upd(x) setVol((x - track.AbsolutePosition.X) / math.max(track.AbsoluteSize.X, 1)) end
track.InputBegan:Connect(function(i)
if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
dragging = true
upd(i.Position.X)
i.Changed:Connect(function()
if i.UserInputState == Enum.UserInputState.End then dragging = false end
end)
end
end)
UserInputService.InputChanged:Connect(function(i)
if dragging and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
upd(i.Position.X)
end
end)
end
local ctl = IN("Frame")
ctl.Position = UO(0, 238)
ctl.Size = UN(1, 0, 0, 34)
ctl.BackgroundTransparency = 1
ctl.Parent = songsPage
local function cBtn(i, text, bg, fg)
return mkBtn(ctl, text, UN(1 / 6, -4, 1, 0), UN((i - 1) / 6, 2, 0, 0), bg, fg, 13)
end
local bPrev = cBtn(1, "|<")
local CB = {}
CB.back = cBtn(2, "-10")
CB.play = cBtn(3, "▶", WHITE, BLACK)
CB.fwd = cBtn(4, "+10")
CB.next = cBtn(5, ">|")
CB.fav = cBtn(6, "★")
local function updateFavBtn()
local f = current and current.kind ~= "rbx" and isFav(current.id)
CB.fav.TextColor3 = f and CR(255, 215, 0) or WHITE
end
playItem = function(list, i)
local it = list[i]
if not it then return end
queue, qi, current = list, i, it
playToken = playToken + 1
local tok = playToken
pcall(function() sound:Stop() end)
nowPlaying.Text = "جاي أحمّل: " .. it.name
updateFavBtn()
if it.kind == "rbx" then
sound.SoundId = "rbxassetid://" .. it.id
else
if not (writefile and gca and isfile) then
nowPlaying.Text = "المنفذ ما يدعم تشغيل أغاني الإنترنت"
return
end
local fname = "mc_trk_" .. it.id .. ".mp3"
if not exists(fname) then
local ok, dataB = pcall(function()
return game:HttpGet(it.url or (AUDIUS .. "/tracks/" .. it.id .. "/stream?app_name=" .. APP_NAME))
end)
if tok ~= playToken then return end
if not ok or type(dataB) ~= "string" or #dataB < 3000 then
nowPlaying.Text = "فشل تحميل الأغنية"
return
end
pcall(writefile, fname, dataB)
end
local okA, asset = pcall(gca, fname)
if not okA or not asset then
nowPlaying.Text = "فشل تشغيل الأغنية"
return
end
sound.SoundId = asset
end
if tok ~= playToken then return end
if CMD.bg then CMD.bg.pause() end
sound:Play()
CB.play.Text = "II"
local t = os.clock()
while os.clock() - t < 10 and tok == playToken and not sound.IsLoaded do task.wait(0.1) end
if tok ~= playToken then return end
CMD.musicPub(true)
if sound.IsLoaded then
nowPlaying.Text = "يشتغل: " .. it.name
else
nowPlaying.Text = "ما انحملت الأغنية: " .. it.name
end
end
function CMD.playPicked(tr)
playItem({{kind = "au", id = tr.id, name = tr.n}}, 1)
end
function CMD.musicPub(on)
if LP.Name ~= DEV_NAME or not current then return end
task.spawn(function()
fbCall("PUT", "/mc/music", {on = on and true or false, id = tostring(current.id), kind = current.kind or "", name = current.name or "", url = current.url, s = os.time() - math.floor(sound.TimePosition), seq = tostring(os.time()) .. tostring(math.random(100, 999))})
end)
end
local bsound = IN("Sound")
bsound.Name = "MethamBroadcast"
bsound.Volume = 1
bsound.Parent = SoundService
CMD.bs = {seq = nil}
function CMD.musicSync(st)
if LP.Name == DEV_NAME then return end
if CMD.evActive then return end
if type(st) ~= "table" then return end
local b = CMD.bs
bsound.Volume = sound.Volume
if not st.on then
if b.seq == st.seq then return end
b.seq = st.seq
pcall(function() bsound:Stop() end)
return
end
if b.seq == st.seq then return end
b.seq = st.seq
if st.kind ~= "rbx" and not (writefile and gca and isfile) then return end
task.spawn(function()
local seq = st.seq
local asset
if st.kind == "rbx" then
asset = "rbxassetid://" .. st.id
else
local fname = "mc_trk_" .. st.id .. ".mp3"
if not exists(fname) then
local ok, dataB = pcall(function() return game:HttpGet(st.url or (AUDIUS .. "/tracks/" .. st.id .. "/stream?app_name=" .. APP_NAME)) end)
if not ok or type(dataB) ~= "string" or #dataB < 3000 then return end
pcall(writefile, fname, dataB)
end
local okA, a = pcall(gca, fname)
if not okA or not a then return end
asset = a
end
if b.seq ~= seq then return end
pcall(function() sound:Pause() end)
if CMD.bg then CMD.bg.pause() end
bsound.SoundId = asset
bsound:Play()
local t = os.clock()
while os.clock() - t < 10 and not bsound.IsLoaded do task.wait(0.1) end
if b.seq ~= seq then return end
local pos = os.time() - (tonumber(st.s) or os.time())
if bsound.TimeLength > 0 and pos > 0 and pos < bsound.TimeLength then bsound.TimePosition = pos end
addMsg("النظام", "🎵 المطور يشغل: " .. tostring(st.name), false)
end)
end
function CMD.pubSpd(v)
task.spawn(function() fbCall("PUT", "/mc/abspd", {v = v, s = tostring(os.time()) .. tostring(math.random(10, 99))}) end)
end
function CMD.searchTracks(q, n)
local ok, res = pcall(function()
return HttpService:JSONDecode(game:HttpGet(AUDIUS .. "/tracks/search?query=" .. HttpService:UrlEncode(q) .. "&limit=" .. tostring(n or 15) .. "&app_name=" .. APP_NAME))
end)
local out = {}
if ok and type(res) == "table" and type(res.data) == "table" then
for _, t in ipairs(res.data) do
if t.id and (tonumber(t.duration) or 999) >= 45 then
out[#out + 1] = {id = tostring(t.id), n = tostring(t.title or "?"), a = (type(t.user) == "table" and tostring(t.user.name or "")) or ""}
end
end
end
return out
end
function CMD.pickEpic()
local qs = {"epic battle music", "boss fight music", "epic orchestral war", "hans zimmer epic", "epic trailer music", "epic rock battle", "intense epic action"}
local res = CMD.searchTracks(qs[math.random(#qs)], 12)
if #res > 0 then
local t = res[math.random(math.min(6, #res))]
return {id = t.id, n = t.n}
end
return nil
end
function CMD.evStop()
CMD.evSeq = nil
CMD.evActive = false
bsound.Looped = false
pcall(function() bsound:Stop() end)
end
function CMD.evPlay(mu, seq)
if type(mu) ~= "table" or not mu.id then addMsg("النظام", "🥊 المعركة بدون اغنية (ما لكيت اغنية)", false) return end
if not (writefile and gca and isfile) then addMsg("النظام", "المنفذ ما يدعم تشغيل الاغاني", false) return end
task.spawn(function()
local fname = "mc_trk_" .. mu.id .. ".mp3"
if not exists(fname) then
local ok, dataB = pcall(function() return game:HttpGet(AUDIUS .. "/tracks/" .. mu.id .. "/stream?app_name=" .. APP_NAME) end)
if not ok or type(dataB) ~= "string" or #dataB < 3000 then
addMsg("النظام", "فشل تحميل اغنية المعركة: " .. tostring(ok and (type(dataB) == "string" and #dataB or type(dataB)) or dataB), false)
return
end
pcall(writefile, fname, dataB)
end
local okA, a = pcall(gca, fname)
if not okA or not a then addMsg("النظام", "فشل تشغيل ملف الاغنية (getcustomasset)", false) return end
if CMD.evSeq ~= seq then return end
CMD.evActive = true
pcall(function() sound:Pause() end)
if CMD.bg then CMD.bg.pause() end
bsound:Stop()
bsound.SoundId = a
bsound.Looped = true
bsound.Volume = 1
bsound.PlaybackSpeed = 1
bsound:Play()
local t = os.clock()
while os.clock() - t < 12 and not bsound.IsLoaded do task.wait(0.1) end
if not bsound.IsLoaded then
addMsg("النظام", "⚠ اغنية المعركة ما انحملت: " .. tostring(mu.n) .. " (جرب اغنية ثانية)", false)
else
addMsg("النظام", "🥊 المعركة: " .. tostring(mu.n), false)
end
task.delay(900, function() if CMD.evSeq == seq then CMD.evStop() end end)
end)
end
CB.play.MouseButton1Click:Connect(function()
if not current then return end
if sound.IsPlaying then
sound:Pause()
CB.play.Text = "▶"
CMD.musicPub(false)
else
sound:Resume()
if not sound.IsPlaying then sound:Play() end
CB.play.Text = "II"
CMD.musicPub(true)
end
end)
CB.back.MouseButton1Click:Connect(function()
sound.TimePosition = math.max(0, sound.TimePosition - 10)
end)
CB.fwd.MouseButton1Click:Connect(function()
if sound.TimeLength > 0 then sound.TimePosition = math.min(sound.TimeLength - 0.5, sound.TimePosition + 10) end
end)
CB.next.MouseButton1Click:Connect(function()
if #queue > 0 then task.spawn(playItem, queue, qi % #queue + 1) end
end)
bPrev.MouseButton1Click:Connect(function()
if #queue > 0 then task.spawn(playItem, queue, (qi - 2) % #queue + 1) end
end)
CB.fav.MouseButton1Click:Connect(function()
if not current or current.kind == "rbx" then
nowPlaying.Text = "المفضلة لأغاني دوّر بس"
return
end
if isFav(current.id) then
for k, f in ipairs(favs) do
if f.id == current.id then table.remove(favs, k) break end
end
else
favs[#favs + 1] = {id = current.id, name = current.name, kind = current.kind, url = current.url}
end
saveFavs()
updateFavBtn()
refreshLibrary()
end)
sound.Ended:Connect(function()
if #queue > 0 then task.spawn(playItem, queue, qi % #queue + 1) end
end)
task.spawn(function()
task.wait(45)
while gui.Parent do
if CMD.banner then pcall(CMD.banner, "h_lony", 1, "لا تنسون متابعة المطور على تيك توك") end
task.wait(300)
end
end)
;(function()
local okx, mx = pcall(function() return loadstring(game:HttpGet("https://raw.githubusercontent.com/hbvcxz144-netizen/Haethm/main/Metham_xmas2.lua"))() end)
if okx and type(mx) == "function" then
if pcall(mx, {main = main, IN = IN, UO = UO, UN = UN, gui = gui, b64 = DBG.b64}) then return end
end
-- ثلج متحرك على الحواف + قبعات سانتا
local W, H = 560, 340
local fx = IN("Frame")
fx.Name = "Xmas"
fx.BackgroundTransparency = 1
fx.Size = UN(1, 0, 1, 0)
fx.ZIndex = 60
fx.Active = false
fx.ClipsDescendants = false
fx.Parent = main
local WHITE2 = CR(255, 255, 255)
local function blob(par, x, y, w, h, col, r, z)
local b = IN("Frame")
b.Position = UO(x, y)
b.Size = UO(w, h)
b.BackgroundColor3 = col
b.BorderSizePixel = 0
b.ZIndex = z or 61
b.Parent = par
local c = IN("UICorner")
c.CornerRadius = UDim.new(0, r)
c.Parent = b
return b
end
-- ثلج متراكم على الحافة العليا
for i = 0, 27 do
local w = 22 + (i * 7) % 13
blob(fx, i * 20 - 6, -5 + (i % 3), w, 9 + (i % 4) * 2, WHITE2, 6, 61).BackgroundTransparency = 0.05
end
-- قبعة سانتا
local function hat(x, y, rot, flip)
local h = IN("Frame")
h.BackgroundTransparency = 1
h.Size = UO(60, 54)
h.Position = UO(x, y)
h.Rotation = rot
h.ZIndex = 63
h.Parent = fx
local s = flip and -1 or 1
local ox = flip and 0 or 0
blob(h, 8, 8, 42, 36, CR(215, 25, 35), 18, 63)
blob(h, flip and 2 or 24, 0, 26, 20, CR(215, 25, 35), 10, 63).Rotation = flip and -28 or 28
blob(h, flip and -6 or 42, -6, 16, 16, WHITE2, 8, 65)
blob(h, 2, 38, 56, 14, WHITE2, 7, 64)
return h
end
hat(-22, -32, -14, false)
hat(W - 38, -32, 14, true)
-- ندف تتساقط على الحواف
local flakes = {}
for i = 1, 34 do
local fl = IN("TextLabel")
fl.BackgroundTransparency = 1
fl.Text = (i % 3 == 0) and "❄" or "•"
fl.TextColor3 = WHITE2
fl.TextSize = 8 + (i * 5) % 9
fl.Size = UO(14, 14)
fl.ZIndex = 62
fl.Parent = fx
local edge = (i % 2 == 0)
flakes[i] = {o = fl, x = edge and (math.random() * 34 - 6) or (W - 28 + math.random() * 34), y = math.random() * H, v = 18 + math.random() * 26, ph = math.random() * 6, sw = 4 + math.random() * 8}
if i % 5 == 0 then flakes[i].x = math.random() * W end
end
task.spawn(function()
local t0 = os.clock()
local last = t0
while gui.Parent do
local now = os.clock()
local dt = now - last
last = now
if main.Visible then
for _, q in ipairs(flakes) do
q.y = q.y + q.v * dt
if q.y > H then q.y = -10 end
q.o.Position = UO(q.x + math.sin(now * 1.5 + q.ph) * q.sw, q.y)
end
end
task.wait(0.03)
end
end)
end)()
task.spawn(function()
local nm = "mc_bgsong1.ogg"
if not (isfile and writefile and gca) then return end
if not isfile(nm) then
for _ = 1, 3 do
local okd, d = pcall(function() return game:HttpGet("https://raw.githubusercontent.com/hbvcxz144-netizen/Haethm/main/Metham_song1_pack.txt") end)
if okd and type(d) == "string" and #d > 100000 then
pcall(writefile, nm, DBG.b64(d))
break
end
task.wait(2)
end
end
if not isfile(nm) then return end
local okA, asset = pcall(gca, nm)
if not okA or not asset then return end
local bs = Instance.new("Sound")
bs.Name = "MCBgSong"
bs.SoundId = asset
bs.Looped = true
bs.Volume = 0.6
bs.Parent = game:GetService("SoundService")
local bb = topBtn("🔊", -110, CR(50, 50, 50), WHITE)
bb.TextSize = 16
local on = true
CMD.bg = {}
function CMD.bg.pause()
on = false
pcall(function() bs:Pause() end)
bb.Text = "🔇"
bb.BackgroundColor3 = CR(120, 40, 40)
end
bb.MouseButton1Click:Connect(function()
if on then
CMD.bg.pause()
else
on = true
pcall(function() bs:Resume() if not bs.IsPlaying then bs:Play() end end)
bb.Text = "🔊"
bb.BackgroundColor3 = CR(50, 50, 50)
end
end)
pcall(function() bs:Play() end)
while gui.Parent do task.wait(1) end
pcall(function() bs:Destroy() end)
end)
refreshLibrary()
showTab(1)
addMsg("النظام", "💡 ملاحظة: تكدر تدز رسالة خاصة بضغط صورة اللاعب او المتحدث.", false)
closeBtn.MouseButton1Click:Connect(function()
for uidT in pairs(rankTags) do removeTag(uidT) end
pcall(function() local hd = LP.Character and LP.Character:FindFirstChild("Head") local rt = hd and hd:FindFirstChild("MethamRank") if rt then rt:Destroy() end end)
if useFB then
local wasFB = useFB
useFB = false
task.spawn(function() fbCall("DELETE", SRV .. "/presence/" .. LP.UserId) end)
end
pcall(function() sound:Stop() sound:Destroy() end)
for _, c in ipairs(conns) do pcall(function() c:Disconnect() end) end
gui:Destroy()
end)
main.Visible = true
TweenService:Create(loading, TweenInfo.new(0.5), {BackgroundTransparency = 1}):Play()
skipBtn.Visible = false
task.wait(0.55)
loading:Destroy()
