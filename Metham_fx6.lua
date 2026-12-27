-- ميثم: مؤثرات ووحوش (وحدة تنحمّل من GitHub)
return function(ctx)
local LP, Players, RunService, corner = ctx.LP, ctx.Players, ctx.RunService, ctx.corner
local WHITE, BLACK, GOLD = Color3.fromRGB(255, 255, 255), Color3.fromRGB(0, 0, 0), Color3.fromRGB(255, 215, 0)
local V3, CF, ANG = Vector3.new, CFrame.new, CFrame.Angles
local sin, cos, pi, abs, rnd = math.sin, math.cos, math.pi, math.abs, math.random
local api = {}
local S = {}       -- uid -> {fx = {P=true..}, mo = 0, dn = false}
local R = {}       -- uid -> {e = {letter -> obj}, mon = obj}
local ORDER = "PHLFITW"
local folder = Instance.new("Folder")
folder.Name = "MethamFX"
folder.Parent = workspace

local function st(uid)
local s = S[uid]
if not s then s = {fx = {}, mo = 0, dn = false} S[uid] = s end
return s
end
local function enc(s)
local t = {}
for i = 1, #ORDER do
local c = ORDER:sub(i, i)
if s.fx[c] then t[#t + 1] = c end
end
return table.concat(t), s.mo, s.dn
end
local function push()
local s = st(LP.UserId)
local f, m, d = enc(s)
if ctx.push then pcall(ctx.push, f, m, d) end
end

local function part(size, color, shape, neon, tr)
local p = Instance.new("Part")
p.Anchored = true
p.CanCollide = false
p.CanTouch = false
p.CanQuery = false
p.CastShadow = false
p.Size = size
p.Color = color
p.Shape = shape or Enum.PartType.Ball
p.Material = neon and Enum.Material.Neon or Enum.Material.SmoothPlastic
p.Transparency = tr or 0
p.TopSurface = Enum.SurfaceType.Smooth
p.BottomSurface = Enum.SurfaceType.Smooth
p.Parent = folder
return p
end
local function bill(text, color, size)
local p = part(V3(0.4, 0.4, 0.4), WHITE, Enum.PartType.Block, false, 1)
local bb = Instance.new("BillboardGui")
bb.Size = UDim2.fromOffset(size or 34, size or 34)
bb.AlwaysOnTop = false
bb.Parent = p
local l = Instance.new("TextLabel")
l.BackgroundTransparency = 1
l.Size = UDim2.fromScale(1, 1)
l.Text = text
l.TextScaled = true
l.TextColor3 = color
l.Font = Enum.Font.GothamBold
l.Parent = bb
return p
end

---------------------------------------------------------------- مؤثرات
local E = {}
-- كواكب صغيره تدور
E.P = function()
local o = {parts = {}}
local cols = {Color3.fromRGB(255, 140, 60), Color3.fromRGB(90, 160, 255), Color3.fromRGB(200, 90, 255), Color3.fromRGB(90, 230, 140)}
for i = 1, 4 do
local sz = 0.8 + (i % 2) * 0.4
o.parts[i] = part(V3(sz, sz, sz), cols[i], Enum.PartType.Ball, true)
end
o.ring = part(V3(0.12, 2.0, 2.0), Color3.fromRGB(255, 220, 150), Enum.PartType.Cylinder, true, 0.2)
o.step = function(t, c)
for i, p in ipairs(o.parts) do
local a = t * (0.9 + i * 0.25) + i * 1.57
local r = 3.2 + i * 0.5
local pos = c + V3(cos(a) * r, 0.6 + sin(a * 1.3 + i) * (0.8 + i * 0.2), sin(a) * r)
p.CFrame = CF(pos)
if i == 1 then o.ring.CFrame = CF(pos) * ANG(0, 0, pi / 2) * ANG(0.5, t, 0) end
end
end
return o
end
-- تاج
E.H = function()
local o = {parts = {}}
o.band = part(V3(0.5, 1.9, 1.9), GOLD, Enum.PartType.Cylinder, true)
o.parts[1] = o.band
o.sp = {}
local gem = {Color3.fromRGB(255, 60, 90), Color3.fromRGB(80, 160, 255), Color3.fromRGB(80, 255, 160)}
for i = 1, 6 do
local sp = part(V3(0.28, 0.85, 0.28), GOLD, Enum.PartType.Block, true)
local g = part(V3(0.3, 0.3, 0.3), gem[(i % 3) + 1], Enum.PartType.Ball, true)
o.sp[i] = {sp, g}
o.parts[#o.parts + 1] = sp
o.parts[#o.parts + 1] = g
end
o.step = function(t, c, head)
if not head then return end
local base = head.CFrame * CF(0, 0.95, 0)
o.band.CFrame = base * ANG(0, 0, pi / 2)
for i = 1, 6 do
local a = (i / 6) * pi * 2
local lp = V3(cos(a) * 0.82, 0.45, sin(a) * 0.82)
o.sp[i][1].CFrame = base * CF(lp)
o.sp[i][2].CFrame = base * CF(lp + V3(0, 0.55, 0))
end
end
return o
end
-- قلوب
E.L = function()
local o = {parts = {}}
local txt = {"❤️", "💖", "💗", "💕", "❤️", "💘"}
for i = 1, 6 do o.parts[i] = bill(txt[i], Color3.fromRGB(255, 70, 110), 36) end
o.step = function(t, c)
for i, p in ipairs(o.parts) do
local a = -t * 1.1 + i * (pi * 2 / 6)
p.CFrame = CF(c + V3(cos(a) * 3.6, 0.5 + sin(t * 2 + i) * 1.1 + (i % 3) * 0.5, sin(a) * 3.6))
end
end
return o
end
-- كرات ناريه
E.F = function()
local o = {parts = {}}
for i = 1, 3 do
local p = part(V3(1.6, 1.6, 1.6), Color3.fromRGB(255, 120, 20), Enum.PartType.Ball, true)
local f = Instance.new("Fire")
f.Size = 6
f.Heat = 0
f.Color = Color3.fromRGB(255, 140, 20)
f.SecondaryColor = Color3.fromRGB(255, 40, 0)
f.Parent = p
local pl = Instance.new("PointLight")
pl.Color = Color3.fromRGB(255, 130, 30)
pl.Range = 12
pl.Brightness = 3
pl.Parent = p
o.parts[i] = p
end
o.step = function(t, c)
for i, p in ipairs(o.parts) do
local a = t * 2.2 + i * (pi * 2 / 3)
p.CFrame = CF(c + V3(cos(a) * 4.2, 1 + sin(t * 3 + i) * 0.6, sin(a) * 4.2))
end
end
return o
end
-- ثلج
E.I = function()
local o = {parts = {}}
o.flakes = {}
for i = 1, 4 do
local b = bill("❄️", Color3.fromRGB(190, 235, 255), 30)
o.flakes[i] = b
o.parts[#o.parts + 1] = b
end
o.cr = {}
for i = 1, 5 do
local p = part(V3(0.45, 1.9, 0.45), Color3.fromRGB(170, 230, 255), Enum.PartType.Block, false, 0.15)
p.Material = Enum.Material.Ice
o.cr[i] = p
o.parts[#o.parts + 1] = p
end
local em = part(V3(0.4, 0.4, 0.4), WHITE, Enum.PartType.Block, false, 1)
local pe = Instance.new("ParticleEmitter")
pe.Rate = 25
pe.Lifetime = NumberRange.new(1.5, 2.5)
pe.Speed = NumberRange.new(1, 3)
pe.SpreadAngle = Vector2.new(180, 180)
pe.Size = NumberSequence.new(0.35)
pe.Color = ColorSequence.new(Color3.fromRGB(220, 245, 255))
pe.LightEmission = 0.5
pe.Parent = em
o.em = em
o.parts[#o.parts + 1] = em
o.step = function(t, c)
em.CFrame = CF(c + V3(0, 1, 0))
for i, p in ipairs(o.flakes) do
local a = t * 1.3 + i * 1.57
p.CFrame = CF(c + V3(cos(a) * 3.8, 1.2 + sin(t * 2 + i) * 0.9, sin(a) * 3.8))
end
for i, p in ipairs(o.cr) do
local a = -t * 1.7 + i * (pi * 2 / 5)
p.CFrame = CF(c + V3(cos(a) * 3, 0.5 + sin(t + i) * 0.4, sin(a) * 3)) * ANG(0.5, a, 0.3)
end
end
return o
end
-- رعد
E.T = function()
local o = {parts = {}, nextT = 0}
o.step = function(t, c)
if t < o.nextT then return end
o.nextT = t + 0.5 + rnd() * 0.8
local a = rnd() * pi * 2
local r = 3 + rnd() * 6
local e = c + V3(cos(a) * r, -2.5, sin(a) * r)
local s = e + V3((rnd() - 0.5) * 10, 30, (rnd() - 0.5) * 10)
local prev = s
local segs = {}
for k = 1, 7 do
local f = k / 7
local pt = s:Lerp(e, f)
if k < 7 then pt = pt + V3((rnd() - 0.5) * 4, 0, (rnd() - 0.5) * 4) end
local len = (pt - prev).Magnitude
if len > 0.05 then
for _, w in ipairs({{0.35, Color3.fromRGB(210, 225, 255), 0}, {0.9, Color3.fromRGB(120, 150, 255), 0.65}}) do
local p = part(V3(w[1], w[1], len), w[2], Enum.PartType.Block, true, w[3])
p.CFrame = CF(prev:Lerp(pt, 0.5), pt)
segs[#segs + 1] = p
end
end
prev = pt
end
task.delay(0.13, function() for _, p in ipairs(segs) do pcall(function() p:Destroy() end) end end)
end
return o
end

-- اربع اجنحه عملاقه
E.W = function()
local o = {parts = {}, wing = {}}
local specs = {{1, true}, {-1, true}, {1, false}, {-1, false}}
for wi, sp in ipairs(specs) do
local list = {}
local nF = 13
for k = 1, nF do
local f = (k - 1) / (nF - 1)
local len = sp[2] and (24 + 15 * sin(f * pi * 0.92 + 0.1)) or (15 + 10 * sin(f * pi * 0.92 + 0.1))
local c1 = sp[2] and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(140, 200, 255)
local c2 = sp[2] and Color3.fromRGB(255, 205, 90) or Color3.fromRGB(205, 120, 255)
local p = part(V3(sp[2] and 1.5 or 1.1, 0.12, len), c1:Lerp(c2, f), Enum.PartType.Block, true, 0.1)
list[k] = {p = p, len = len, f = f}
o.parts[#o.parts + 1] = p
end
o.wing[wi] = {side = sp[1], up = sp[2], list = list}
end
o.step = function(t, c, head, hrp)
if not hrp then return end
local cf = hrp.CFrame
for wi, w in ipairs(o.wing) do
local flap = sin(t * 2.1 + (w.up and 0 or 0.9)) * 0.5
local a = w.up and (0.55 + flap) or (-0.3 + flap * 0.8)
local root = cf * CF(w.side * 0.9, w.up and 1.3 or -0.8, 0.9)
local rp = root.Position
for _, ft in ipairs(w.list) do
local phi = -0.25 + ft.f * 1.5
local d = V3(w.side * cos(a) * cos(phi), sin(a) * cos(phi), sin(phi) + 0.15)
d = root:VectorToWorldSpace(d.Unit)
local mid = rp + d * (ft.len / 2)
ft.p.CFrame = CF(mid, mid + d)
end
end
end
return o
end

local function destroyObj(o)
if not o then return end
if o.parts then for _, p in ipairs(o.parts) do pcall(function() p:Destroy() end) end end
if o.ring then pcall(function() o.ring:Destroy() end) end
if o.sp then for _, pr in ipairs(o.sp) do for _, p in ipairs(pr) do pcall(function() p:Destroy() end) end end end
end

---------------------------------------------------------------- وحوش
-- كل عقدة: {اسم, اب, موضع, حجم, لون, شكل, دوران, مفصل, حركه, اساس}
local BRICK, CYL, BALL = Enum.PartType.Block, Enum.PartType.Cylinder, Enum.PartType.Ball
local function N(id, par, pos, size, col, shape, rot, anim, base, mat)
return {id = id, par = par, pos = pos, size = size, col = col, shape = shape or BRICK, rot = rot, anim = anim, base = base, mat = mat}
end
local function C(r, g, b) return Color3.fromRGB(r, g, b) end
local MON = {}


local function E_(id, par, pos, size, col, rot, anim, base)  -- مجسم بيضوي
return N(id, par, pos, size, col, BALL, rot, anim, base)
end
local function CY(id, par, pos, d, len, col, rot, mat)   -- اسطوانه عموديه
local x = N(id, par, pos, V3(len, d, d), col, CYL, rot, nil, nil, mat)
x.ax = true
return x
end
local function PV(id, par, pos, anim, base, side)  -- مفصل
local x = N(id, par, pos, V3(0.2, 0.2, 0.2), C(0, 0, 0), BRICK, nil, anim, base)
x.side = side
return x
end

-- 1) سيرن هيد (طويل كلش)
do
local sk, dk, bn, mt = C(104, 80, 62), C(58, 44, 36), C(176, 158, 128), C(112, 96, 82)
local n = {}
local function add(x) n[#n + 1] = x end
add(PV("body", "base", V3(0, 0, 0), "body"))
for _, sd in ipairs({-1, 1}) do
local k = tostring(sd)
add(PV("hip" .. k, "body", V3(sd * 1.9, 31, 0), "leg", nil, sd))
add(E_("hipb" .. k, "hip" .. k, V3(0, 0, 0), V3(2.4, 2.4, 2.4), sk))
add(CY("th" .. k, "hip" .. k, V3(0, -7.5, 0), 1.5, 15, sk))
add(PV("kn" .. k, "hip" .. k, V3(0, -15, 0), nil, ANG(-0.22, 0, 0)))
add(E_("knb" .. k, "kn" .. k, V3(0, 0, 0), V3(2, 2, 2), dk))
add(CY("sn" .. k, "kn" .. k, V3(0, -7.5, 0), 1.15, 15, sk))
add(E_("ft" .. k, "kn" .. k, V3(0, -15.2, -1.4), V3(1.8, 1, 4.6), dk))
add(PV("sh" .. k, "body", V3(sd * 3.5, 47, 0), "arm", nil, sd))
add(E_("shb" .. k, "sh" .. k, V3(0, 0, 0), V3(2, 2, 2), sk))
add(CY("ua" .. k, "sh" .. k, V3(0, -6.5, 0), 1.1, 13, sk))
add(PV("el" .. k, "sh" .. k, V3(0, -13, 0), nil, ANG(0.3, 0, 0)))
add(E_("elb" .. k, "el" .. k, V3(0, 0, 0), V3(1.5, 1.5, 1.5), dk))
add(CY("fa" .. k, "el" .. k, V3(0, -6.8, 0), 0.9, 13.6, sk))
add(E_("hn" .. k, "el" .. k, V3(0, -14.2, 0), V3(1.1, 2.2, 0.6), dk))
for f = -1, 1 do
add(CY("fg" .. k .. f, "el" .. k, V3(f * 0.4, -18.4, 0), 0.26, 5.6, bn, ANG(0, 0, f * 0.12)))
end
end
add(E_("pel", "body", V3(0, 31.4, 0), V3(5.4, 2.8, 2.8), sk))
add(E_("tor", "body", V3(0, 40, 0), V3(5.4, 14, 3.4), sk))
add(E_("chest", "body", V3(0, 44, 0), V3(6.2, 6, 3.8), dk))
for r = 0, 5 do add(E_("rib" .. r, "body", V3(0, 34.5 + r * 2.2, -1.5), V3(5.6, 0.55, 1.3), bn)) end
add(CY("spine", "body", V3(0, 38, 1.5), 0.7, 14, bn))
add(CY("neck", "body", V3(0, 50.8, 0), 1.2, 8, sk))
add(PV("head", "body", V3(0, 55.2, -0.3), "head"))
add(E_("hd", "head", V3(0, 0, 0), V3(3, 3.6, 3.2), C(120, 96, 76)))
add(CY("bar", "head", V3(0, 0.3, 0), 0.55, 1, mt, ANG(0, 0, 0)))
n[#n].size = V3(8.5, 0.55, 0.55)
n[#n].ax = nil
n[#n].shape = CYL
for _, sd in ipairs({-1, 1}) do
local k = tostring(sd)
add(PV("hp" .. k, "head", V3(sd * 2.2, 0.4, 0), nil, ANG(0, sd * 0.32, sd * 0.28)))
local offs = {0.4, 1.3, 2.4, 3.7, 5.2}
local dia = {1.4, 2.3, 3.5, 5.0, 7.0}
for i = 1, 5 do
add(N("hh" .. k .. i, "hp" .. k, V3(sd * offs[i], 0, 0), V3(1.0, dia[i], dia[i]), mt, CYL, nil, nil, nil, Enum.Material.Metal))
end
add(N("hr" .. k, "hp" .. k, V3(sd * 5.9, 0, 0), V3(0.35, 7.5, 7.5), dk, CYL, nil, nil, nil, Enum.Material.Metal))
add(N("hc" .. k, "hp" .. k, V3(sd * 5.75, 0, 0), V3(0.3, 6.3, 6.3), C(12, 10, 9), CYL))
end
MON[1] = {name = "سيرن هيد", nodes = n, cam = 38, speed = 34, asset = 130999672336120, h = 62, yaw = 0}
end

-- 2) المغلي
do
local bk, rd, dk, sp = C(17, 12, 12), C(146, 52, 38), C(9, 5, 5), C(38, 30, 26)
local n = {}
local function add(x) n[#n + 1] = x end
add(PV("body", "base", V3(0, 0, 0), "body"))
for _, sd in ipairs({-1, 1}) do
local k = tostring(sd)
add(PV("hip" .. k, "body", V3(sd * 2.9, 15.5, 0), "leg", nil, sd))
add(E_("th" .. k, "hip" .. k, V3(0, -5, 0), V3(5.2, 11.5, 5.4), bk))
add(PV("kn" .. k, "hip" .. k, V3(0, -10.5, 0), nil, ANG(-0.2, 0, 0)))
add(E_("sn" .. k, "kn" .. k, V3(0, -5, 0), V3(4, 10.6, 4.2), bk))
add(E_("ft" .. k, "kn" .. k, V3(0, -10.2, -1.8), V3(4.4, 2.2, 7.4), dk))
end
add(E_("pel", "body", V3(0, 16, 0), V3(10, 5, 6.5), bk))
add(PV("spine", "body", V3(0, 17, 0), nil, ANG(-0.3, 0, 0)))
add(E_("tor", "spine", V3(0, 8, 0), V3(10, 17, 7.4), bk))
add(E_("shr", "spine", V3(0, 15, 0), V3(12.4, 6, 7.2), bk))
add(E_("belly", "spine", V3(0, 5, -3.4), V3(6, 8, 1.2), C(58, 22, 20)))
add(CY("neck", "spine", V3(0, 19.6, -0.8), 3.8, 4.6, bk, ANG(-0.2, 0, 0)))
add(PV("head", "spine", V3(0, 22.8, -1.6), "head", ANG(0.45, 0, 0.14)))
add(E_("hd", "head", V3(0, 0, 0), V3(5.2, 6.4, 5.4), rd))
add(E_("jaw", "head", V3(0, -3, -0.8), V3(3.6, 3, 3.2), C(88, 30, 24)))
add(E_("top", "head", V3(0, 3, 0.3), V3(5.6, 1.3, 5.6), C(118, 40, 30)))
add(E_("eyeL", "head", V3(-1.5, 0.8, -2.5), V3(1.3, 1.7, 1), dk))
add(E_("eyeR", "head", V3(1.5, 0.8, -2.5), V3(1.3, 1.7, 1), dk))
add(E_("mouth", "head", V3(0, -2.3, -2.7), V3(2.2, 2.8, 1), dk))
add(E_("tooth", "head", V3(0, -1.2, -3.1), V3(1.6, 0.5, 0.5), C(200, 190, 170)))
for i = 1, 12 do
local a = i * 1.9
local yy = 5 + (i % 6) * 3
add(CY("sp" .. i, "spine", V3(cos(a) * 5.2, yy, sin(a) * 3.8), 0.3, 3.6, sp, ANG(0, 0, -cos(a) * 0.9)))
end
add(PV("shR", "spine", V3(5.8, 15, 0), "arm", nil, 1))
add(E_("jR", "shR", V3(0, 0, 0), V3(2.2, 2.2, 2.2), bk))
add(CY("uaR", "shR", V3(0, -6, 0), 1.3, 12, bk))
add(PV("elR", "shR", V3(0, -12, 0), nil, ANG(0.8, 0, 0)))
add(E_("ebR", "elR", V3(0, 0, 0), V3(1.7, 1.7, 1.7), bk))
add(CY("faR", "elR", V3(0, -6.8, 0), 1.0, 13.6, bk))
add(E_("hR", "elR", V3(0, -14.3, 0), V3(1.4, 3, 0.8), C(70, 40, 30)))
for f = -2, 1 do add(CY("fgR" .. f, "elR", V3(f * 0.45 + 0.2, -18, 0), 0.22, 4.4, C(70, 40, 30), ANG(0, 0, f * 0.1))) end
add(PV("shL", "spine", V3(-5.8, 15, 0), "arm", nil, -1))
add(E_("uaL", "shL", V3(0, -5, 0), V3(3.8, 10.5, 3.8), bk))
add(PV("elL", "shL", V3(0, -10, 0), nil, ANG(0.3, 0, 0)))
add(E_("faL", "elL", V3(0, -4.8, 0), V3(3, 9.4, 3), bk))
add(E_("hL", "elL", V3(0, -10.5, 0), V3(2.8, 3.6, 2.2), C(40, 28, 24)))
MON[2] = {name = "المغلي", nodes = n, cam = 28, speed = 30}
end

-- 3) المنحني (شاحب، يغطي وجهه بيده)
do
local pl, sh, dk = C(196, 192, 200), C(150, 146, 160), C(24, 18, 26)
local n = {}
local function add(x) n[#n + 1] = x end
add(PV("body", "base", V3(0, 0, 0), "body"))
for _, sd in ipairs({-1, 1}) do
local k = tostring(sd)
add(PV("hip" .. k, "body", V3(sd * 3.2, 14.4, 3), "leg", ANG(1.25, 0, 0), sd))
add(E_("th" .. k, "hip" .. k, V3(0, -5.5, 0), V3(4.8, 11.6, 4.8), pl))
add(PV("kn" .. k, "hip" .. k, V3(0, -11, 0), nil, ANG(-1.9, 0, 0)))
add(E_("kb" .. k, "kn" .. k, V3(0, 0, 0), V3(3.8, 3.8, 3.8), sh))
add(E_("sn" .. k, "kn" .. k, V3(0, -5.5, 0), V3(3.5, 11.4, 3.5), sh))
add(E_("ft" .. k, "kn" .. k, V3(0, -11.4, -1.6), V3(3.6, 1.6, 6.2), pl))
end
add(E_("pel", "body", V3(0, 14.4, 3), V3(10, 5.5, 6.6), pl))
add(PV("spine", "body", V3(0, 15.4, 3), nil, ANG(-0.85, 0, 0)))
add(E_("tor", "spine", V3(0, 7, 0), V3(11, 15, 7), pl))
add(E_("back", "spine", V3(0, 9, 2.3), V3(9.6, 12, 3), sh))
for r = 0, 3 do add(E_("rib" .. r, "spine", V3(0, 5 + r * 2.5, -3.3), V3(8.6, 0.8, 1), sh)) end
add(PV("head", "spine", V3(0, 17.8, -1.2), "head", ANG(0.8, 0, 0.1)))
add(E_("hd", "head", V3(0, 0, 0), V3(6.6, 7.8, 6.8), pl))
add(E_("eyeL", "head", V3(-1.6, 0.9, -3), V3(1.8, 2, 1.2), dk))
add(E_("eyeR", "head", V3(1.6, 0.9, -3), V3(1.8, 2, 1.2), dk))
add(E_("pupL", "head", V3(-1.6, 0.8, -3.4), V3(0.8, 0.9, 0.5), C(235, 235, 235)))
add(E_("pupR", "head", V3(1.6, 0.8, -3.4), V3(0.8, 0.9, 0.5), C(235, 235, 235)))
add(E_("nose", "head", V3(0, -0.6, -3.5), V3(0.9, 2, 1.1), sh))
add(E_("mouth", "head", V3(0, -2.5, -3.2), V3(2.8, 3.6, 1.2), C(62, 16, 26)))
add(E_("earL", "head", V3(-3.4, 0, 0), V3(0.9, 2, 1.4), sh))
add(E_("earR", "head", V3(3.4, 0, 0), V3(0.9, 2, 1.4), sh))
-- يد تغطي الوجه (يسار)
add(PV("shL", "spine", V3(-6.3, 13.5, -0.5), "armh", ANG(0.5, 0, -0.3), -1))
add(E_("jL", "shL", V3(0, 0, 0), V3(4, 4, 4), pl))
add(E_("uaL", "shL", V3(0, -6, 0), V3(3.5, 12.4, 3.5), pl))
add(PV("elL", "shL", V3(0, -12, 0), nil, ANG(2.3, 0, 0.35)))
add(E_("faL", "elL", V3(0, -5.5, 0), V3(2.9, 11.4, 2.9), sh))
add(E_("hL", "elL", V3(0, -12.4, 0), V3(4.6, 5.6, 1.6), pl))
for f = -1, 2 do add(CY("fL" .. f, "elL", V3(f * 1.15 - 0.6, -16.4, 0), 0.8, 4.4, pl, ANG(0, 0, f * 0.1 - 0.05))) end
-- ذراع ثانيه تستند
add(PV("shR", "spine", V3(6.3, 13.5, -0.5), "arm", ANG(0.5, 0, 0.3), 1))
add(E_("jR", "shR", V3(0, 0, 0), V3(4, 4, 4), pl))
add(E_("uaR", "shR", V3(0, -6, 0), V3(3.5, 12.4, 3.5), pl))
add(PV("elR", "shR", V3(0, -12, 0), nil, ANG(0.7, 0, -0.1)))
add(E_("faR", "elR", V3(0, -5.5, 0), V3(2.9, 11.4, 2.9), sh))
add(E_("hR", "elR", V3(0, -12.2, 0), V3(4.4, 5, 2.6), pl))
for f = -1, 2 do add(CY("fR" .. f, "elR", V3(f * 1.1 - 0.55, -15.6, -0.2), 0.8, 3.8, pl, ANG(-0.3, 0, 0))) end
MON[3] = {name = "المنحني", nodes = n, cam = 22, speed = 28}
end


-- 4) عنكبوت عملاق
do
local bk, dk, rdc = C(22, 20, 26), C(36, 32, 40), C(255, 40, 30)
local n = {}
local function add(x) n[#n + 1] = x end
add(PV("body", "base", V3(0, 0, 0), "body"))
add(E_("abd", "body", V3(0, 13.5, 6), V3(13, 11.5, 17), bk))
add(E_("mark", "body", V3(0, 18.6, 5), V3(5, 1.2, 9), C(120, 20, 20)))
add(E_("cep", "body", V3(0, 12.5, -6.2), V3(8.4, 6.6, 8.6), dk))
add(E_("neckj", "body", V3(0, 12.8, -1.2), V3(4.4, 4, 3.6), dk))
local eyes = {{1.1, 14.2, -10.2, 1.1}, {-1.1, 14.2, -10.2, 1.1}, {2.5, 13.4, -9.8, 0.85}, {-2.5, 13.4, -9.8, 0.85}, {0.6, 15.3, -9.5, 0.7}, {-0.6, 15.3, -9.5, 0.7}, {3.5, 12.4, -8.8, 0.65}, {-3.5, 12.4, -8.8, 0.65}}
for i, e in ipairs(eyes) do
local x = E_("eye" .. i, "body", V3(e[1], e[2], e[3]), V3(e[4], e[4], e[4]), rdc)
x.mat = Enum.Material.Neon
add(x)
end
for _, sd in ipairs({-1, 1}) do
local k = tostring(sd)
add(CY("fang" .. k, "body", V3(sd * 1.2, 9.6, -10.6), 0.9, 3.8, C(190, 175, 150), ANG(0.3, 0, sd * 0.2)))
add(E_("pal" .. k, "body", V3(sd * 2.4, 10.8, -10.4), V3(1.6, 1.6, 3.4), dk))
end
local yaws = {0.75, 0.3, -0.15, -0.6}
for i = 1, 4 do
for _, sd in ipairs({-1, 1}) do
local k = i .. "_" .. sd
add(PV("hp" .. k, "body", V3(sd * 3.6, 12.5, -5.5 + (i - 1) * 3.4), "spl", ANG(0, sd * yaws[i], 0), sd))
n[#n].pha = i * 1.4
add(E_("cx" .. k, "hp" .. k, V3(0, 0, 0), V3(2.2, 2.2, 2.2), dk))
add(N("fm" .. k, "hp" .. k, V3(sd * 4.7, 2.9, 0), V3(11, 1.5, 1.5), bk, CYL, ANG(0, 0, sd * 0.55)))
add(PV("kn" .. k, "hp" .. k, V3(sd * 9.4, 5.8, 0)))
add(E_("kb" .. k, "kn" .. k, V3(0, 0, 0), V3(2, 2, 2), dk))
add(N("tb" .. k, "kn" .. k, V3(sd * 3.4, -8.85, 0), V3(19, 1.1, 1.1), bk, CYL, ANG(0, 0, -sd * 1.2)))
end
end
MON[4] = {name = "العنكبوت", nodes = n, cam = 24, speed = 40}
end

-- 5) كلب الجحيم
do
local fur, dk, rdc = C(24, 20, 24), C(14, 12, 14), C(255, 50, 20)
local n = {}
local function add(x) n[#n + 1] = x end
add(PV("body", "base", V3(0, 0, 0), "body"))
add(E_("trunk", "body", V3(0, 13.5, 0), V3(8.4, 8.2, 16), fur))
add(E_("chest", "body", V3(0, 14, -5.2), V3(9.4, 10, 9), fur))
add(E_("hind", "body", V3(0, 13, 5.6), V3(8.6, 9, 8.4), fur))
add(E_("neck", "body", V3(0, 16.5, -9.6), V3(5, 5.2, 8), fur, ANG(-0.6, 0, 0)))
add(PV("head", "body", V3(0, 18.6, -12.8), "head", ANG(0.25, 0, 0)))
add(E_("skull", "head", V3(0, 0, 0), V3(4.8, 4.6, 5.8), fur))
add(E_("snout", "head", V3(0, -0.9, -4.4), V3(2.9, 2.6, 4.8), fur))
add(E_("nose", "head", V3(0, -0.1, -6.8), V3(1.5, 1.1, 1.1), C(5, 5, 5)))
add(E_("jaw", "head", V3(0, -2.3, -3.6), V3(2.5, 1, 4.6), dk))
for _, sd in ipairs({-1, 1}) do
local k = tostring(sd)
add(E_("ear" .. k, "head", V3(sd * 1.5, 3, 0.8), V3(1.1, 3, 0.9), dk, ANG(0, 0, -sd * 0.25)))
local e = E_("eye" .. k, "head", V3(sd * 1.6, 0.8, -2.5), V3(1.1, 0.7, 0.6), rdc)
e.mat = Enum.Material.Neon
add(e)
add(CY("fg" .. k, "head", V3(sd * 0.9, -3.2, -5.2), 0.5, 1.5, C(235, 230, 215)))
end
for i = 0, 6 do add(E_("mane" .. i, "body", V3(0, 18.6 - i * 0.2, -7 + i * 2.6), V3(1.2, 3.4, 1.8), dk, ANG(0.3, 0, 0))) end
add(PV("tail", "body", V3(0, 15, 9.6), "tail", ANG(-0.7, 0, 0)))
add(E_("tl", "tail", V3(0, 0, 5), V3(2, 2, 10), fur))
for fr = -1, 1, 2 do
for _, sd in ipairs({-1, 1}) do
local k = fr .. "_" .. sd
local hz = (fr == 1) and -5.4 or 6.2
add(PV("hp" .. k, "body", V3(sd * 3.3, 11.5, hz), "leg", nil, sd * fr))
add(E_("up" .. k, "hp" .. k, V3(0, -3, 0), V3(3.2, 7, 3.6), fur))
add(PV("kn" .. k, "hp" .. k, V3(0, -6, 0), nil, ANG(fr == 1 and 0.35 or -0.5, 0, 0)))
add(E_("lo" .. k, "kn" .. k, V3(0, -3, 0), V3(2.2, 6.4, 2.4), fur))
add(E_("pw" .. k, "kn" .. k, V3(0, -6.2, -0.8), V3(2.8, 1.3, 4), dk))
end
end
MON[5] = {name = "كلب الجحيم", nodes = n, cam = 18, speed = 46}
end

local SURL = "https://raw.githubusercontent.com/hbvcxz144-netizen/Haethm/main/Metham_monster_sounds.txt"
local function sfile(i) return "mc_mon" .. i .. ".ogg" end
local function sOK()
if not (isfile and readfile) then return false end
for i = 1, 3 do
local ok, d = pcall(function() return isfile(sfile(i)) and #readfile(sfile(i)) > 1000 end)
if not (ok and d) then return false end
end
return true
end
task.spawn(function()
if writefile and ctx.b64 and not sOK() then
pcall(function()
local txt = game:HttpGet(SURL)
for line in txt:gmatch("[^\r\n]+") do
local name, b = line:match("^([%w_%.]+)|([%w%+/=]+)$")
if name then pcall(writefile, name, ctx.b64(b)) end
end
end)
end
end)
local function addSound(m)
pcall(function()
local a = ctx.asset and ctx.asset(sfile(m.id))
local par = m.base or m.parts[1]
if not (a and par) then return end
local sn = Instance.new("Sound")
sn.SoundId = a
sn.Volume = 4
sn.RollOffMaxDistance = 350
sn.RollOffMinDistance = 30
sn.Parent = par
m.snd = sn
m.nextSnd = 0
end)
end
local ASSET = {}
for id, spec in pairs(MON) do
if spec.asset then
task.spawn(function()
local ok, res = pcall(function() return game:GetObjects("rbxassetid://" .. spec.asset)[1] end)
if ok and res then
pcall(function()
for _, d in ipairs(res:GetDescendants()) do
if d:IsA("LuaSourceContainer") or d:IsA("Sound") then d:Destroy() end
end
end)
ASSET[id] = res
end
end)
end
end

local function buildAsset(id, ch, hrp, hum, foot)
local tpl = ASSET[id]
local spec = MON[id]
if not tpl then return nil end
local ok, m = pcall(function()
local mdl = tpl:Clone()
local parts = {}
for _, d in ipairs(mdl:GetDescendants()) do
if d:IsA("BasePart") then parts[#parts + 1] = d end
end
if #parts == 0 then return nil end
if mdl:IsA("Model") then
local sz = mdl:GetExtentsSize()
if sz.Y > 0.1 then mdl:ScaleTo(mdl:GetScale() * spec.h / sz.Y) end
end
local root = (mdl:IsA("Model") and mdl.PrimaryPart) or parts[1]
local cf, size = mdl:GetBoundingBox()
local bottom = cf.Position.Y - size.Y / 2
local rootCF = root.CFrame
for _, p in ipairs(parts) do
local rel = rootCF:ToObjectSpace(p.CFrame)
p.Anchored = false
p.CanCollide = false
p.CanTouch = false
p.CanQuery = false
p.Massless = true
if p ~= root then
local w = Instance.new("Weld")
w.Part0 = root
w.Part1 = p
w.C0 = rel
w.Parent = p
end
end
local c0 = CF(0, -foot - (bottom - rootCF.Position.Y), 0) * ANG(0, spec.yaw or 0, 0)
root.CFrame = hrp.CFrame * c0
local w0 = Instance.new("Weld")
w0.Part0 = hrp
w0.Part1 = root
w0.C0 = c0
w0.Parent = root
mdl.Parent = folder
local rm = {id = id, spec = spec, ch = ch, hrp = hrp, hum = hum, parts = parts, w = {}, ph = 0, model = mdl, asset = true, w0 = w0, c0 = c0, born = os.clock()}
addSound(rm)
return rm
end)
if ok then return m end
return nil
end

local function buildMon(id, ch, hrp, hum)
local spec = MON[id]
if not spec then return nil end
local m = {id = id, spec = spec, ch = ch, hrp = hrp, hum = hum, parts = {}, w = {}, ph = 0, born = os.clock(), leave = nil}
local model = Instance.new("Model")
model.Name = "MethamMonster"
local base = Instance.new("Part")
base.Name = "base"
base.Size = V3(0.3, 0.3, 0.3)
base.Transparency = 1
base.CanCollide = false
base.CanTouch = false
base.CanQuery = false
base.Massless = true
base.CFrame = hrp.CFrame
base.Parent = model
local foot = (hum and hum.HipHeight or 2) + hrp.Size.Y / 2
if hum and hum.RigType == Enum.HumanoidRigType.R6 then foot = 3 end
if ASSET[id] then
local am = buildAsset(id, ch, hrp, hum, foot)
if am then return am end
end
local w0 = Instance.new("Weld")
w0.Part0 = hrp
w0.Part1 = base
w0.C0 = CF(0, -foot, 0)
w0.Parent = base
m.w0 = w0
m.base = base
local by = {base = base}
for _, nd in ipairs(spec.nodes) do
local p = Instance.new("Part")
p.Name = nd.id
p.Size = nd.size
p.Color = nd.col
if nd.shape == BALL then
p.Shape = BRICK
local sm = Instance.new("SpecialMesh")
sm.MeshType = Enum.MeshType.Sphere
sm.Parent = p
else
p.Shape = nd.shape
end
p.Material = nd.mat or Enum.Material.SmoothPlastic
p.CanCollide = false
p.CanTouch = false
p.CanQuery = false
p.Massless = true
p.CastShadow = true
p.TopSurface = Enum.SurfaceType.Smooth
p.BottomSurface = Enum.SurfaceType.Smooth
if nd.size.X <= 0.3 and nd.size.Y <= 0.3 and nd.size.Z <= 0.3 then p.Transparency = 1 end
local parent = by[nd.par]
p.CFrame = parent.CFrame * CF(nd.pos)
p.Parent = model
local w = Instance.new("Weld")
w.Part0 = parent
w.Part1 = p
local c0 = CF(nd.pos)
if nd.base then c0 = c0 * nd.base end
if nd.rot then c0 = c0 * nd.rot end
if nd.ax then c0 = c0 * ANG(0, 0, pi / 2) end
w.C0 = c0
w.Parent = p
by[nd.id] = p
m.parts[#m.parts + 1] = p
m.w[#m.w + 1] = {w = w, nd = nd, c0 = c0}
end
model.Parent = folder
m.model = model
addSound(m)
return m
end

local function animMon(m, dt, t, dance)
local hrp = m.hrp
local sp = Vector3.new(hrp.AssemblyLinearVelocity.X, 0, hrp.AssemblyLinearVelocity.Z).Magnitude
local mv = sp > 1.5
m.ph = m.ph + dt * (mv and (3 + sp * 0.12) or 0)
local ph = m.ph
local amp = math.min(sp / 20, 1.2)
local lv = m.leave and (os.clock() - m.leave) or nil
if m.snd and not m.leave and os.clock() >= (m.nextSnd or 0) then
pcall(function() m.snd:Play() end)
m.nextSnd = os.clock() + (m.snd.TimeLength > 0 and m.snd.TimeLength or 5) + 5 + rnd() * 6
end
if m.asset then
local y, tilt, yaw = 0, 0, 0
if dance then y = abs(sin(t * 7)) * 3 yaw = t * 1.6 tilt = sin(t * 3.5) * 0.12
elseif mv then y = abs(sin(ph)) * 0.9 * amp tilt = sin(ph) * 0.05 * amp
else y = sin(t * 1.5) * 0.25 end
local rot = CF(0, y, 0) * ANG(0, yaw, tilt)
if lv then rot = rot * ANG(-math.min(lv / 1.4, 1) * 1.3, 0, 0) end
m.w0.C0 = m.c0 * rot
if lv then
local k = math.min(lv / 1.6, 1)
for _, p in ipairs(m.parts) do p.Transparency = math.max(p.Transparency, k) end
if lv > 1.7 then return false end
end
return true
end
for _, e in ipairs(m.w) do
local nd = e.nd
local a = nd.anim
if a then
local sd = nd.side or 1
local rot = CFrame.new()
if a == "leg" then
if dance then rot = ANG(sd * sin(t * 7) * 0.7, 0, 0)
elseif mv then rot = ANG(sd * sin(ph) * 0.75 * amp, 0, 0) end
elseif a == "arm" then
if dance then rot = ANG(0, 0, sd * (2.5 + sin(t * 9) * 0.5))
elseif mv then rot = ANG(-sd * sin(ph) * 0.55 * amp, 0, 0)
else rot = ANG(sin(t * 1.2 + sd) * 0.06, 0, sd * 0.04) end
elseif a == "armh" then
if dance then rot = ANG(sin(t * 8) * 0.5, 0, 0)
elseif mv then rot = ANG(sin(ph + sd) * 0.15, 0, 0)
else rot = ANG(sin(t * 22 + sd) * 0.025, sin(t * 17) * 0.02, 0) end
elseif a == "spl" then
local ps = ph + (nd.pha or 0) + (sd > 0 and 0 or pi)
if dance then rot = ANG(0, sin(t * 6 + (nd.pha or 0)) * 0.3, sd * (0.15 + abs(sin(t * 6 + (nd.pha or 0))) * 0.5))
elseif mv then rot = ANG(0, sin(ps) * 0.3 * amp, sd * math.max(0, sin(ps + 1.5)) * 0.35 * amp)
else rot = ANG(0, 0, sd * sin(t * 1.5 + (nd.pha or 0)) * 0.02) end
elseif a == "tail" then
rot = ANG(0, sin(t * (dance and 9 or 3)) * 0.5, 0)
elseif a == "head" then
if dance then rot = ANG(sin(t * 9) * 0.35, sin(t * 4.5) * 0.4, 0)
else rot = ANG(sin(t * 1.4) * 0.06, sin(t * 0.7) * 0.18, 0) end
elseif a == "body" then
local y, tilt, yaw = 0, 0, 0
if dance then y = abs(sin(t * 7)) * 3 yaw = t * 1.6 tilt = sin(t * 3.5) * 0.18
elseif mv then y = abs(sin(ph)) * 0.8 * amp tilt = sin(ph) * 0.04 * amp
else y = sin(t * 1.5) * 0.25 end
rot = CF(0, y, 0) * ANG(0, yaw, tilt)
if lv then
local k = math.min(lv / 1.4, 1)
rot = rot * ANG(-k * 1.3, 0, 0)
end
end
e.w.C0 = CF(nd.pos) * (nd.base or CFrame.new()) * (nd.rot or CFrame.new()) * rot
end
end
if lv then
local k = math.min(lv / 1.6, 1)
for _, p in ipairs(m.parts) do
if p.Transparency < 1 or k > 0 then p.Transparency = math.max(p.Transparency, k) end
end
if lv > 1.7 then return false end
end
return true
end

local function hideChar(ch, on)
if not ch then return end
for _, d in ipairs(ch:GetDescendants()) do
if d:IsA("BasePart") and d.Name ~= "HumanoidRootPart" then
pcall(function() d.LocalTransparencyModifier = on and 1 or 0 end)
elseif d:IsA("Decal") then
pcall(function() d.Transparency = on and 1 or 0 end)
end
end
end

---------------------------------------------------------------- محرك العرض
local function ensureUid(uid, dt, t)
local s = S[uid]
local plr = Players:GetPlayerByUserId(uid)
local ch = plr and plr.Character
local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
local head = ch and ch:FindFirstChild("Head")
local hum = ch and ch:FindFirstChildOfClass("Humanoid")
local r = R[uid]
if not r then r = {e = {}} R[uid] = r end
local want = s and s.fx or {}
if not hrp or (hum and hum.Health <= 0) then want = {} end
for c in pairs(r.e) do
if not want[c] then destroyObj(r.e[c]) r.e[c] = nil end
end
for c in pairs(want) do
if not r.e[c] and E[c] then
local ok, o = pcall(E[c])
if ok then r.e[c] = o end
end
end
if hrp then
local pos = hrp.Position
for c, o in pairs(r.e) do pcall(o.step, t, pos, head, hrp) end
end
-- وحش
local mo = (hrp and s and s.mo) or 0
if r.mon and (mo ~= r.mon.id or r.mon.hrp ~= hrp) and not r.mon.leave then
r.mon.leave = os.clock()
end
if not r.mon and mo > 0 and hrp and hum then
r.mon = buildMon(mo, ch, hrp, hum)
if r.mon and uid ~= LP.UserId then hideChar(ch, true) end
end
if r.mon then
local ok, alive = pcall(animMon, r.mon, dt, t, s and s.dn)
if not ok or alive == false or not hrp then
pcall(function() r.mon.model:Destroy() end)
if uid ~= LP.UserId and ch then hideChar(ch, false) end
r.mon = nil
elseif uid == LP.UserId and not r.mon.leave then
hideChar(ch, true)
end
end
end

local function clearUid(uid)
local r = R[uid]
if r then
for c, o in pairs(r.e) do destroyObj(o) end
if r.mon then pcall(function() r.mon.model:Destroy() end) end
R[uid] = nil
end
S[uid] = nil
end

local tAcc = 0
RunService.Heartbeat:Connect(function(dt)
tAcc = tAcc + dt
for uid in pairs(S) do
pcall(ensureUid, uid, dt, tAcc)
end
for uid, r in pairs(R) do
if not S[uid] then pcall(ensureUid, uid, dt, tAcc) if not (r.mon or next(r.e)) then R[uid] = nil end end
end
end)

---------------------------------------------------------------- تحكم محلي
local me = LP.UserId
local ridingId = 0
local saved = {}
local floatB = {}

local function setFloat(v)
for _, b in pairs(floatB) do b.Visible = v end
end

local function stopMonster()
local s = st(me)
if s.mo == 0 then return end
s.mo = 0
s.dn = false
local ch = LP.Character
local hum = ch and ch:FindFirstChildOfClass("Humanoid")
if hum then
pcall(function()
hum.WalkSpeed = saved.ws or 16
hum.JumpPower = saved.jp or 50
hum.UseJumpPower = saved.ujp == nil and true or saved.ujp
hum.CameraOffset = V3(0, 0, 0)
end)
end
pcall(function() LP.CameraMaxZoomDistance = saved.zoom or 128 end)
hideChar(ch, false)
setFloat(false)
if ctx.onRide then pcall(ctx.onRide, false) end
push()
end

local function startMonster(id)
local ch = LP.Character
local hum = ch and ch:FindFirstChildOfClass("Humanoid")
local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
if not (hum and hrp) or not MON[id] then return false end
local s = st(me)
if s.mo == 0 then
saved.ws, saved.jp, saved.ujp = hum.WalkSpeed, hum.JumpPower, hum.UseJumpPower
saved.zoom = LP.CameraMaxZoomDistance
end
if ctx.onRide then pcall(ctx.onRide, true) end
s.mo = id
s.dn = false
local spec = MON[id]
pcall(function()
hum.WalkSpeed = spec.speed
hum.UseJumpPower = true
hum.JumpPower = 55
hum.CameraOffset = V3(0, spec.cam, 0)
LP.CameraMaxZoomDistance = 250
end)
setFloat(true)
push()
return true
end

LP.CharacterAdded:Connect(function()
local s = st(me)
if s.mo ~= 0 then s.mo = 0 s.dn = false setFloat(false) push() end
end)

-- أزرار عائمه
local function fbtn(text, y)
local b = Instance.new("TextButton")
b.Size = UDim2.fromOffset(78, 46)
b.Position = UDim2.new(0, 16, 0.5, y)
b.BackgroundColor3 = BLACK
b.BackgroundTransparency = 0.2
b.Text = text
b.TextSize = 16
b.Font = Enum.Font.GothamBold
b.TextColor3 = WHITE
b.Visible = false
b.ZIndex = 200
b.Parent = ctx.gui
corner(b, 14)
local u = Instance.new("UIStroke")
u.Color = GOLD
u.Thickness = 2
u.Parent = b
return b
end
floatB.dance = fbtn("💃 رقص", -30)
floatB.down = fbtn("⬇ نزول", 26)
floatB.dance.MouseButton1Click:Connect(function()
local s = st(me)
s.dn = not s.dn
floatB.dance.Text = s.dn and "⏹ وقف" or "💃 رقص"
push()
end)
floatB.down.MouseButton1Click:Connect(function()
stopMonster()
floatB.dance.Text = "💃 رقص"
end)

---------------------------------------------------------------- اللوحه
local panel = Instance.new("Frame")
panel.Name = "FXPanel"
panel.AnchorPoint = Vector2.new(0.5, 0.5)
panel.Position = UDim2.fromScale(0.5, 0.55)
panel.Size = UDim2.fromOffset(316, 304)
panel.BackgroundColor3 = BLACK
panel.BorderSizePixel = 0
panel.Visible = false
panel.ZIndex = 60
panel.Parent = ctx.main
corner(panel, 12)
local ps = Instance.new("UIStroke")
ps.Color = GOLD
ps.Thickness = 2
ps.Parent = panel
local function lbl(text, y, size, col)
local l = Instance.new("TextLabel")
l.BackgroundTransparency = 1
l.Size = UDim2.new(1, -20, 0, 22)
l.Position = UDim2.fromOffset(10, y)
l.Text = text
l.TextSize = size
l.Font = Enum.Font.GothamBold
l.TextColor3 = col or WHITE
l.ZIndex = 61
l.Parent = panel
return l
end
local function pbtn(text, x, y, w, h, bg, fg)
local b = Instance.new("TextButton")
b.Position = UDim2.fromOffset(x, y)
b.Size = UDim2.fromOffset(w, h)
b.BackgroundColor3 = bg
b.Text = text
b.TextSize = 15
b.Font = Enum.Font.GothamBold
b.TextColor3 = fg
b.ZIndex = 62
b.Parent = panel
corner(b, 8)
return b
end
lbl("✨ مؤثرات ووحوش", 6, 17, GOLD)
pbtn("x", 272, 6, 30, 26, Color3.fromRGB(40, 40, 40), WHITE).MouseButton1Click:Connect(function() panel.Visible = false end)
lbl("مؤثرات حولك (يشوفها كل مستخدمي السكربت)", 38, 12, Color3.fromRGB(190, 190, 190))
local fxList = {{"P", "🪐"}, {"H", "👑"}, {"L", "❤️"}, {"F", "🔥"}, {"I", "❄️"}, {"T", "⚡"}, {"W", "🪽"}}
local OFF, ON = Color3.fromRGB(45, 45, 45), GOLD
local fbs = {}
for i, it in ipairs(fxList) do
local b = pbtn(it[2], 8 + (i - 1) * 43, 62, 40, 40, OFF, WHITE)
b.TextSize = 22
fbs[it[1]] = b
b.MouseButton1Click:Connect(function()
local s = st(me)
s.fx[it[1]] = (not s.fx[it[1]]) or nil
b.BackgroundColor3 = s.fx[it[1]] and ON or OFF
b.TextColor3 = s.fx[it[1]] and BLACK or WHITE
push()
end)
end
lbl("وحوش عملاقه (اركب وامشي)", 112, 12, Color3.fromRGB(190, 190, 190))
local mbs = {}
for i = 1, 5 do
local b = pbtn(MON[i].name, 10 + ((i - 1) % 3) * 102, 136 + math.floor((i - 1) / 3) * 44, 98, 38, Color3.fromRGB(70, 20, 90), WHITE)
mbs[i] = b
b.MouseButton1Click:Connect(function()
local s = st(me)
if s.mo == i then
stopMonster()
else
startMonster(i)
end
for j, bb in pairs(mbs) do bb.BackgroundColor3 = (st(me).mo == j) and ON or Color3.fromRGB(70, 20, 90) bb.TextColor3 = (st(me).mo == j) and BLACK or WHITE end
if st(me).mo ~= 0 then panel.Visible = false end
end)
end
lbl("وانت راكب: زر رقص وزر نزول يطلعون على الشاشة", 228, 12, Color3.fromRGB(150, 150, 150))
local offB = pbtn("اطفاء كل المؤثرات", 12, 256, 292, 32, Color3.fromRGB(60, 60, 60), WHITE)
offB.MouseButton1Click:Connect(function()
local s = st(me)
s.fx = {}
for _, b in pairs(fbs) do b.BackgroundColor3 = OFF b.TextColor3 = WHITE end
push()
end)

---------------------------------------------------------------- واجهه
api.panel = panel
function api.toggle() panel.Visible = not panel.Visible end
function api.stopMonster() stopMonster() end
function api.cleanupMe()
local s = st(me)
s.fx = {}
if s.mo ~= 0 then stopMonster() end
for _, b in pairs(fbs) do b.BackgroundColor3 = OFF b.TextColor3 = WHITE end
panel.Visible = false
push()
end
-- مزامنه لاعب ثاني: fx نص حروف، mo رقم، dn منطقي
function api.sync(uid, fx, mo, dn)
if uid == me then return end
if (not fx or fx == "") and (not mo or mo == 0) then
if S[uid] then
S[uid].fx = {}
S[uid].mo = 0
S[uid].dn = false
if not R[uid] then S[uid] = nil end
end
return
end
local s = st(uid)
local f = {}
if type(fx) == "string" then
for c in fx:gmatch("%a") do if E[c] then f[c] = true end end
end
s.fx = f
s.mo = (type(mo) == "number" and MON[mo]) and mo or 0
s.dn = dn and true or false
end
function api.drop(uid)
if uid ~= me then clearUid(uid) end
end
Players.PlayerRemoving:Connect(function(p) clearUid(p.UserId) end)
return api
end
