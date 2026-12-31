-- ميثم: مؤثرات ووحوش (وحدة تنحمّل من GitHub)
return function(ctx)
local LP, Players, RunService, corner = ctx.LP, ctx.Players, ctx.RunService, ctx.corner
local WHITE, BLACK, GOLD = Color3.fromRGB(255, 255, 255), Color3.fromRGB(0, 0, 0), Color3.fromRGB(255, 215, 0)
local V3, CF, ANG = Vector3.new, CFrame.new, CFrame.Angles
local sin, cos, pi, abs, rnd = math.sin, math.cos, math.pi, math.abs, math.random
local api = {}
local S = {}       -- uid -> {fx = {P=true..}, mo = 0, dn = false}
local R = {}       -- uid -> {e = {letter -> obj}, mon = obj}
local ORDER = "PHLFITWSBKD"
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

-- جناحين عملاقين جدا
E.D = function()
local o = {parts = {}, wing = {}}
for wi, side in ipairs({1, -1}) do
local list = {}
for layer = 1, 2 do
local nF = 22
for k = 1, nF do
local f = (k - 1) / (nF - 1)
local len = (layer == 1 and 1 or 0.7) * (95 + 70 * sin(f * pi * 0.9 + 0.1))
local c1 = layer == 1 and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(255, 240, 200)
local c2 = layer == 1 and Color3.fromRGB(255, 200, 80) or Color3.fromRGB(255, 140, 60)
local p = part(V3(4, 0.3, len), c1:Lerp(c2, f), Enum.PartType.Block, true, 0.12)
list[#list + 1] = {p = p, len = len, f = f, ly = layer}
o.parts[#o.parts + 1] = p
end
end
o.wing[wi] = {side = side, list = list}
end
o.step = function(t, c, head, hrp)
if not hrp then return end
local cf = hrp.CFrame
for _, w in ipairs(o.wing) do
local flap = sin(t * 1.1) * 0.35
local root = cf * CF(w.side * 1.2, 1.8, 1.2)
local rp = root.Position
for _, ft in ipairs(w.list) do
local a = 0.35 + flap + (ft.ly == 2 and -0.25 or 0)
local phi = -0.15 + ft.f * 1.35
local d = V3(w.side * cos(a) * cos(phi), sin(a) * cos(phi), sin(phi) + 0.2)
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

-- أدوات مؤثرات ضخمه (قطع ملحومه بمحور واحد يتحرك = خفيف)
local function weldTo(pv, p)
p.Anchored = false
p.Massless = true
local w = Instance.new("WeldConstraint")
w.Part0 = pv
w.Part1 = p
w.Parent = p
end
local function pivotPart()
return part(V3(0.2, 0.2, 0.2), WHITE, Enum.PartType.Block, false, 1)
end
-- 1000 سيف تدور حولك
E.S = function()
local o = {parts = {}, pv = {}}
local cols = {Color3.fromRGB(200, 225, 255), Color3.fromRGB(150, 200, 255), Color3.fromRGB(255, 255, 255), Color3.fromRGB(180, 160, 255)}
local LY = 8
for j = 1, LY do
local pv = pivotPart()
o.parts[#o.parts + 1] = pv
o.pv[j] = pv
local rr = 5 + j * 1.3
for k = 1, 125 do
local a = k / 125 * pi * 2
local pos = V3(cos(a) * rr, sin(a * 3 + j) * 1.2, sin(a) * rr)
local tan = V3(-sin(a), 0, cos(a))
local sw = part(V3(0.18, 0.55, 3), cols[(k % 4) + 1], Enum.PartType.Block, true)
sw.CFrame = CF(pos, pos + tan)
weldTo(pv, sw)
o.parts[#o.parts + 1] = sw
end
end
o.step = function(t, c)
for j, pv in ipairs(o.pv) do
local dir = (j % 2 == 0) and 1 or -1
local tx = ((j * 0.7) % 1.2) - 0.6
local tz = ((j * 1.3) % 1.0) - 0.5
pv.CFrame = CF(c.X, c.Y + 0.5, c.Z) * ANG(tx, 0, tz) * ANG(0, t * (0.6 + j * 0.12) * dir, 0)
end
end
return o
end
-- كوكب ثقب اسود ضخم وراك
E.B = function()
local o = {parts = {}}
o.core = part(V3(18, 18, 18), Color3.fromRGB(0, 0, 0), Enum.PartType.Ball, false)
o.halo = part(V3(21, 21, 21), Color3.fromRGB(120, 60, 255), Enum.PartType.Ball, true, 0.82)
o.d1 = part(V3(0.7, 46, 46), Color3.fromRGB(255, 140, 40), Enum.PartType.Cylinder, true, 0.2)
o.d2 = part(V3(0.45, 36, 36), Color3.fromRGB(190, 70, 255), Enum.PartType.Cylinder, true, 0.3)
o.d3 = part(V3(0.3, 28, 28), Color3.fromRGB(255, 240, 200), Enum.PartType.Cylinder, true, 0.35)
o.pv = pivotPart()
o.parts = {o.core, o.halo, o.d1, o.d2, o.d3, o.pv}
for i = 1, 70 do
local a = i * 2.399
local rr = 13 + (i % 9) * 1.5
local d = part(V3(0.6, 0.6, 1.4), (i % 2 == 0) and Color3.fromRGB(255, 170, 60) or Color3.fromRGB(200, 120, 255), Enum.PartType.Block, true)
d.CFrame = CF(V3(cos(a) * rr, sin(a * 2) * 0.8, sin(a) * rr), V3(cos(a) * rr - sin(a), 0, sin(a) * rr + cos(a)))
weldTo(o.pv, d)
o.parts[#o.parts + 1] = d
end
o.step = function(t, c, head, hrp)
local look = hrp and hrp.CFrame.LookVector or V3(0, 0, -1)
look = V3(look.X, 0, look.Z)
if look.Magnitude < 0.01 then look = V3(0, 0, -1) end
local tgt = c - look.Unit * 38 + V3(0, 12, 0)
o.p = o.p and o.p:Lerp(tgt, 0.06) or tgt
local base = CF(o.p)
o.core.CFrame = base
o.halo.CFrame = base
local tilt = ANG(0.38, 0, 0.12)
o.d1.CFrame = base * tilt * ANG(0, t * 0.5, 0) * ANG(0, 0, pi / 2)
o.d2.CFrame = base * tilt * ANG(0, -t * 0.8, 0) * ANG(0, 0, pi / 2) * CF(0.25, 0, 0)
o.d3.CFrame = base * tilt * ANG(0, t * 1.2, 0) * ANG(0, 0, pi / 2) * CF(-0.25, 0, 0)
o.pv.CFrame = base * tilt * ANG(0, t * 1.5, 0)
end
return o
end
-- 1000 كره ناريه متوهجه فوق راسك وتحتك
E.K = function()
local o = {parts = {}, pv = {}, yo = {}}
local cols = {Color3.fromRGB(255, 120, 20), Color3.fromRGB(255, 180, 40), Color3.fromRGB(255, 70, 10)}
local ys = {5.5, 7.5, 9.5, 11.5, 13.5, 15.5, -2.6, -1.4, -0.2, 1}
for j = 1, 10 do
local pv = pivotPart()
o.parts[#o.parts + 1] = pv
o.pv[j] = pv
o.yo[j] = ys[j]
local rr = (j <= 6) and (3.5 + (j % 3) * 1.2) or (6 + (j - 6) * 1.3)
for k = 1, 100 do
local a = k / 100 * pi * 2
local sz = 0.7 + ((k * 7) % 5) * 0.15
local b = part(V3(sz, sz, sz), cols[(k % 3) + 1], Enum.PartType.Ball, true)
b.CFrame = CF(cos(a) * rr, sin(a * 4 + j) * 0.7, sin(a) * rr)
weldTo(pv, b)
if k % 12 == 0 then
local f = Instance.new("Fire")
f.Size = 4
f.Heat = 0
f.Color = Color3.fromRGB(255, 150, 20)
f.SecondaryColor = Color3.fromRGB(255, 40, 0)
f.Parent = b
end
if k == 50 then
local pl = Instance.new("PointLight")
pl.Color = Color3.fromRGB(255, 130, 30)
pl.Range = 14
pl.Brightness = 2
pl.Parent = b
end
o.parts[#o.parts + 1] = b
end
end
o.step = function(t, c)
for j, pv in ipairs(o.pv) do
local dir = (j % 2 == 0) and 1 or -1
pv.CFrame = CF(c.X, c.Y + o.yo[j], c.Z) * ANG(0, t * (1.2 + j * 0.15) * dir, 0)
end
end
return o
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
MON[4] = {name = "العنكبوت", nodes = n, cam = 24, speed = 40, snd = 3}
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
MON[5] = {name = "كلب الجحيم", nodes = n, cam = 18, speed = 46, snd = 2}
end


-- مولد شخصيه بشريه للمخلوقات
local function biped(o)
local sc = o.s or 1
local wm = o.w or 1
local am = o.arm or 1
local n = {}
local function add(x) n[#n + 1] = x end
local function v(x, y, z) return V3(x * sc, y * sc, z * sc) end
local sk, cl = o.skin, o.cloth or o.skin
local lg = o.leg or cl
add(PV("body", "base", V3(0, 0, 0), "body"))
add(PV("spine", "body", v(0, 15.6, 0), nil, o.lean))
for _, sd in ipairs({-1, 1}) do
local k = tostring(sd)
add(PV("hip" .. k, "body", v(sd * 2.6 * wm, 15, 0), "leg", nil, sd))
add(E_("th" .. k, "hip" .. k, v(0, -4, 0), v(3.8 * wm, 8.8, 4 * wm), lg))
add(PV("kn" .. k, "hip" .. k, v(0, -8, 0), nil, ANG(-0.12, 0, 0)))
add(E_("sn" .. k, "kn" .. k, v(0, -3.9, 0), v(3 * wm, 8, 3.2 * wm), lg))
add(E_("ft" .. k, "kn" .. k, v(0, -7.9, -1), v(3.2 * wm, 1.5, 5.4), o.foot or sk))
add(PV("sh" .. k, "spine", v(sd * (4.8 * wm + 0.4), 9, 0), "arm", nil, sd))
add(E_("jt" .. k, "sh" .. k, v(0, 0, 0), v(3, 3, 3), cl))
add(E_("ua" .. k, "sh" .. k, v(0, -3.6 * am, 0), v(2.6, 7.4 * am, 2.6), o.armc or sk))
add(PV("el" .. k, "sh" .. k, v(0, -7.2 * am, 0), nil, ANG(0.25, 0, 0)))
add(E_("fa" .. k, "el" .. k, v(0, -3.4 * am, 0), v(2.2, 7 * am, 2.2), sk))
add(E_("hn" .. k, "el" .. k, v(0, -7.6 * am, 0), v(2.3, 2.8, 1.5), o.hand or sk))
if o.claw then
for f = -1, 1 do
add(CY("cl" .. k .. f, "el" .. k, v(f * 0.6, -9.6 * am, 0), 0.25 * sc, 2.8 * sc, o.claw))
end
end
end
add(E_("pel", "body", v(0, 15.2, 0), v(7.2 * wm, 3.4, 4.8 * wm), cl))
add(E_("tor", "spine", v(0, 5.2, 0), v(8 * wm, 10.6, 5.2 * wm), cl))
add(E_("chs", "spine", v(0, 8.6, 0), v(9 * wm, 4.4, 5.6 * wm), o.chest or cl))
add(CY("nk", "spine", v(0, 11.4, 0), 1.7 * sc, 2.4 * sc, sk))
add(PV("head", "spine", v(0, 13.2, 0), "head", o.hbase))
local hs = o.head or {4.6, 5.4, 4.8}
add(E_("hd", "head", V3(0, 0, 0), v(hs[1], hs[2], hs[3]), o.hcol or sk))
if not o.noface then
add(E_("eyeL", "head", v(-1.2, 0.5, -hs[3] / 2 + 0.1), v(1, 0.8, 0.6), o.eye or C(15, 10, 10)))
add(E_("eyeR", "head", v(1.2, 0.5, -hs[3] / 2 + 0.1), v(1, 0.8, 0.6), o.eye or C(15, 10, 10)))
add(E_("mth", "head", v(0, -1.5, -hs[3] / 2 + 0.1), v(o.mw or 1.8, o.mh or 0.9, 0.6), o.mouth or C(45, 12, 14)))
end
if o.extra then o.extra(add, v, n) end
return n
end

-- 6) SCP-049 طبيب الطاعون
do
local blk = C(20, 20, 24)
local n = biped({s = 1.3, skin = C(30, 30, 34), cloth = blk, leg = blk, noface = true, w = 0.8, arm = 1.1, hand = C(15, 15, 18),
extra = function(add, v)
add(E_("robe", "body", v(0, 9, 0), v(9.4, 19, 7.6), C(24, 22, 28)))
add(E_("hat", "head", v(0, 2.4, 0), v(5.2, 1.4, 5.2), blk))
add(CY("hat2", "head", v(0, 3.8, 0), 3.4 * 1.3, 2.4 * 1.3, blk))
add(E_("mask", "head", v(0, -0.2, -0.6), v(4.6, 5.4, 4.2), C(205, 195, 170)))
add(E_("beak1", "head", v(0, -0.6, -3.4), v(1.8, 1.8, 3.2), C(205, 195, 170)))
add(E_("beak2", "head", v(0, -1.1, -5.4), v(1.1, 1.1, 2.4), C(205, 195, 170)))
add(E_("lensL", "head", v(-1.1, 0.8, -2.6), v(1.2, 1.2, 0.5), C(10, 10, 10)))
add(E_("lensR", "head", v(1.1, 0.8, -2.6), v(1.2, 1.2, 0.5), C(10, 10, 10)))
end})
MON[6] = {name = "طبيب الطاعون", nodes = n, cam = 26, speed = 28, snd = 3}
end

-- 7) SCP-060 هيكل ناري
do
local bn = C(210, 200, 175)
local n = biped({s = 1.25, skin = bn, cloth = bn, w = 0.7, arm = 1.15, head = {4.4, 5, 4.6}, eye = C(255, 120, 20),
extra = function(add, v, nn)
for i = 0, 4 do add(E_("rib" .. i, "spine", v(0, 2.5 + i * 1.7, -2.4), v(7.4, 0.5, 1.2), C(235, 225, 200))) end
for _, nd in ipairs(nn) do
if nd.id == "tor" or nd.id == "chs" or nd.id == "hd" or nd.id == "hnL" then nd.fire = true end
end
local ey = E_("fl", "head", v(0, 3.8, 0), v(4, 4.4, 3.4), C(255, 110, 20))
ey.mat = Enum.Material.Neon
ey.tr = 0.35
ey.fire = true
add(ey)
end})
for _, nd in ipairs(n) do
if nd.id == "hn1" or nd.id == "hn-1" or nd.id == "tor" or nd.id == "hd" then nd.fire = true end
if nd.id == "ua1" or nd.id == "ua-1" or nd.id == "th1" or nd.id == "th-1" then nd.col = C(60, 40, 30) end
end
MON[7] = {name = "الهيكل الناري", nodes = n, cam = 26, speed = 34, snd = 2}
end

-- 8) SCP-076 المحارب (Able)
do
local tan = C(188, 140, 108)
local n = biped({s = 1.35, skin = tan, cloth = C(120, 80, 50), leg = tan, chest = tan, w = 1.25, arm = 1,
head = {4.8, 5.6, 5}, mouth = C(60, 25, 25),
extra = function(add, v)
for _, sd in ipairs({-1, 1}) do
local k = tostring(sd)
local bl = CY("blade" .. k, "el" .. k, v(0, -12.5, -1.5), 0.5 * 1.35, 10 * 1.35, C(255, 160, 70), ANG(-1.35, 0, 0))
bl.mat = Enum.Material.Neon
add(bl)
add(CY("hilt" .. k, "el" .. k, v(0, -8.2, -0.4), 0.9, 2, C(40, 30, 25), ANG(-1.35, 0, 0)))
end
add(E_("skirt", "body", v(0, 14, 0), v(8.6, 4.4, 5.8), C(110, 74, 46)))
for i = 0, 5 do add(E_("tat" .. i, "spine", v((i % 2 == 0 and -1 or 1) * 2.4, 3 + i * 1.3, -2.55), v(1.6, 0.35, 0.3), C(30, 60, 80))) end
end})
MON[8] = {name = "المحارب", nodes = n, cam = 28, speed = 32, snd = 2}
end

-- 9) SCP-082 فيرناند
do
local sk, org = C(222, 170, 150), C(222, 100, 30)
local n = biped({s = 1.2, skin = sk, cloth = org, leg = org, w = 1.9, arm = 0.9, head = {5.6, 5.6, 5.4}, mw = 3, mh = 1.4, mouth = C(70, 20, 25), eye = C(25, 15, 15),
extra = function(add, v)
add(E_("belly", "spine", v(0, 3, -1.8), v(11, 9, 6.4), org))
add(E_("jaw", "head", v(0, -2.3, -0.5), v(4.4, 2, 4), C(215, 160, 140)))
for i = -2, 2 do add(E_("tth" .. i, "head", v(i * 0.5, -1.9, -2.8), v(0.4, 0.5, 0.3), C(240, 235, 215))) end
end})
MON[9] = {name = "فيرناند", nodes = n, cam = 26, speed = 24, snd = 2}
end

-- 10) SCP-088 مخلوق السحلية
do
local gr, dg = C(84, 118, 66), C(54, 80, 48)
local n = biped({s = 1.3, skin = gr, cloth = gr, leg = dg, w = 1, arm = 1.1, claw = C(230, 225, 200), lean = ANG(-0.5, 0, 0), head = {4.6, 4.6, 7.2}, eye = C(255, 210, 40), mw = 3.4, mh = 1.1,
extra = function(add, v)
add(PV("tail", "body", v(0, 15.5, 2), "tail", ANG(-0.15, 0, 0)))
add(E_("tl1", "tail", v(0, 0, 4.5), v(3.8, 3.6, 9.5), gr))
add(E_("tl2", "tail", v(0, -0.2, 11), v(2.4, 2.2, 8), dg))
add(E_("tl3", "tail", v(0, -0.3, 16), v(1.2, 1.2, 6), dg))
add(E_("jw", "head", v(0, -1.9, -1.2), v(3.4, 1.2, 6.4), dg))
for i = -2, 2, 2 do add(E_("sp" .. i, "spine", v(0, 6 + i * 1.8, 2.8), v(0.9, 2.2, 1), dg, ANG(0.4, 0, 0))) end
end})
MON[10] = {name = "السحلية", nodes = n, cam = 22, speed = 34, snd = 2}
end

-- 11) SCP-089 المينوتور
do
local br, fur = C(120, 72, 44), C(86, 52, 34)
local n = biped({s = 1.45, skin = br, cloth = fur, leg = fur, w = 1.35, arm = 1, chest = br, head = {5.2, 5.6, 6.4}, eye = C(255, 170, 40), mouth = C(30, 10, 10), claw = nil,
extra = function(add, v)
add(E_("snt", "head", v(0, -1.4, -3.3), v(3, 2.6, 3), C(150, 100, 80)))
add(E_("nos", "head", v(0, -1.2, -4.9), v(1.6, 1, 1), C(15, 10, 10)))
for _, sd in ipairs({-1, 1}) do
add(E_("hrnA" .. sd, "head", v(sd * 3.4, 2.4, 0), v(3.6, 1.2, 1.2), C(230, 220, 190), ANG(0, 0, sd * 0.4)))
add(E_("hrnB" .. sd, "head", v(sd * 5.4, 3.6, 0), v(1.8, 2.6, 1), C(235, 225, 195), ANG(0, 0, sd * 0.2)))
add(E_("ear" .. sd, "head", v(sd * 2.8, 0.6, 1), v(2, 1, 0.8), br, ANG(0, 0, -sd * 0.4)))
end
local f1 = E_("aura", "spine", v(0, 7, 0), v(7, 3, 4), C(255, 110, 20))
f1.mat = Enum.Material.Neon
f1.tr = 0.55
f1.fire = true
add(f1)
end})
MON[11] = {name = "المينوتور", nodes = n, cam = 30, speed = 30, snd = 1}
end

-- 12) SCP-096 الخجول
do
local pl = C(212, 205, 205)
local n = biped({s = 1.35, skin = pl, cloth = C(225, 218, 215), leg = pl, w = 0.7, arm = 1.7, head = {4.6, 6, 5}, noface = true, lean = ANG(-0.45, 0, 0), hbase = ANG(0.3, 0, 0),
extra = function(add, v)
add(E_("emL", "head", v(-1.2, 0.8, -2.4), v(1.1, 0.5, 0.5), C(20, 10, 10)))
add(E_("emR", "head", v(1.2, 0.8, -2.4), v(1.1, 0.5, 0.5), C(20, 10, 10)))
add(E_("mouth", "head", v(0, -1.4, -2.3), v(2.8, 3.8, 1), C(35, 8, 12)))
add(E_("jaw", "head", v(0, -2.8, -1.2), v(3.2, 2, 3), pl))
end})
MON[12] = {name = "الخجول", nodes = n, cam = 28, speed = 38, snd = 3}
end

-- 13) SCP-080 شبح الظل
do
local sh = C(8, 8, 12)
local n = biped({s = 1.5, skin = sh, cloth = sh, leg = sh, w = 0.75, arm = 1.5, claw = C(30, 30, 38), head = {4.8, 5.6, 5}, noface = true,
extra = function(add, v, nn)
for _, nd in ipairs(nn) do
if nd.id ~= "body" and nd.id ~= "spine" and nd.size and nd.size.X > 0.4 then nd.tr = 0.25 end
end
local e1 = E_("glL", "head", v(-1.2, 0.7, -2.3), v(1.3, 0.8, 0.5), C(255, 255, 255))
e1.mat = Enum.Material.Neon
add(e1)
local e2 = E_("glR", "head", v(1.2, 0.7, -2.3), v(1.3, 0.8, 0.5), C(255, 255, 255))
e2.mat = Enum.Material.Neon
add(e2)
end})
MON[13] = {name = "شبح الظل", nodes = n, cam = 30, speed = 36, snd = 1}
end


-- 14) SCP-682 الزاحف (يتجدد)
do
local gy, pk, bn, rd = C(98, 102, 108), C(196, 152, 142), C(238, 228, 210), C(140, 18, 28)
local n = {}
local function add(x) n[#n + 1] = x end
add(PV("body", "base", V3(0, 0, 0), "body"))
add(E_("trunk", "body", V3(0, 9.5, 2), V3(9.4, 8.4, 21), gy))
add(E_("belly", "body", V3(0, 6.4, 2), V3(7.6, 3.2, 18), pk))
add(E_("neck", "body", V3(0, 10, -9), V3(6.4, 6.4, 6), gy))
for i = 0, 4 do
for _, sd in ipairs({-1, 1}) do
add(E_("rib" .. i .. sd, "body", V3(sd * 4.3, 9.6, -3 + i * 2.1), V3(0.7, 4.6, 1.2), bn))
end
end
add(E_("exp", "body", V3(0, 9.4, 2), V3(8.2, 3, 9), C(150, 60, 66)))
for i = 0, 10 do add(E_("spk" .. i, "body", V3(0, 14.2 - math.abs(i - 5) * 0.2, -6 + i * 2.5), V3(1, 2.6, 1.3), bn)) end
add(PV("head", "body", V3(0, 10.8, -12), "head"))
add(E_("skull", "head", V3(0, 0.8, -3.2), V3(6.8, 4.8, 9), gy))
add(E_("eyL", "head", V3(-2.4, 2.4, -2), V3(1, 0.8, 1), C(255, 50, 30)))
add(E_("eyR", "head", V3(2.4, 2.4, -2), V3(1, 0.8, 1), C(255, 50, 30)))
add(PV("jaw", "head", V3(0, -1.2, -0.6), nil, ANG(-0.55, 0, 0)))
add(E_("jw", "jaw", V3(0, -0.4, -4), V3(5.6, 1.8, 8.6), pk))
add(E_("tng", "jaw", V3(0, 0.3, -4), V3(4.4, 0.9, 7), rd))
for i = 0, 5 do
for _, sd in ipairs({-1, 1}) do
add(CY("tu" .. i .. sd, "head", V3(sd * 2.7, -1.6, -1.2 - i * 1.3), 0.5, 1.6, bn))
add(CY("tl" .. i .. sd, "jaw", V3(sd * 2.4, 1, -1.2 - i * 1.3), 0.5, 1.4, bn))
end
end
add(PV("tail", "body", V3(0, 9.5, 12), "tail"))
add(E_("t1", "tail", V3(0, 0, 4.5), V3(6.4, 5.6, 9.6), gy))
add(PV("t2", "tail", V3(0, 0, 9), nil, ANG(0, 0.5, 0)))
add(E_("t2e", "t2", V3(0, 0, 4.5), V3(4.2, 3.8, 9.6), gy))
add(PV("t3", "t2", V3(0, 0, 9), nil, ANG(0, 0.6, 0)))
add(E_("t3e", "t3", V3(0, 0, 4.5), V3(2.6, 2.4, 9.6), pk))
for fr = -1, 1, 2 do
for _, sd in ipairs({-1, 1}) do
local k = fr .. "_" .. sd
local hz = (fr == 1) and -6 or 9
add(PV("hp" .. k, "body", V3(sd * 4.6, 8, hz), "leg", ANG(0, 0, sd * 0.8), sd * fr))
add(E_("up" .. k, "hp" .. k, V3(0, -2.3, 0), V3(3.2, 5, 3.4), gy))
add(PV("kn" .. k, "hp" .. k, V3(0, -4.6, 0), nil, ANG(0, 0, -sd * 0.8)))
add(E_("lo" .. k, "kn" .. k, V3(0, -2.4, 0), V3(2.4, 5, 2.8), pk))
add(E_("ft" .. k, "kn" .. k, V3(0, -4.8, -1.4), V3(4.2, 1, 5.2), pk))
for c = -1, 1 do add(CY("cl" .. k .. c, "kn" .. k, V3(c * 1.2, -4.8, -4.2), 0.4, 1.8, bn, ANG(1.4, 0, 0))) end
end
end
MON[14] = {name = "الزاحف 682", nodes = n, cam = 14, speed = 48, snd = 2, heal = true}
end

-- 15) SCP-610 اللحم الكاره
do
local fl, sh, mt, pu = C(198, 98, 92), C(148, 68, 64), C(24, 8, 10), C(222, 192, 84)
local n = {}
local function add(x) n[#n + 1] = x end
add(PV("body", "base", V3(0, 0, 0), "body"))
add(E_("core", "body", V3(0, 13, 0), V3(13, 11, 12.5), fl))
add(E_("lump", "body", V3(0, 18, 1), V3(8, 6, 8), sh))
add(E_("m1", "body", V3(-4.4, 13.4, -5.3), V3(3.2, 5, 1.8), mt, ANG(0, 0.6, 0)))
add(E_("m2", "body", V3(4.6, 15, -5), V3(3.4, 5.4, 1.8), mt, ANG(0, -0.6, 0)))
add(E_("m3", "body", V3(0, 9.4, -6.2), V3(5, 3.4, 1.8), mt))
add(E_("m4", "body", V3(0, 18, -3.8), V3(2.6, 3.6, 1.6), mt))
for _, e in ipairs({{-4.4, 16.4, -5.4}, {-2.6, 16.2, -5.8}, {4.6, 18.4, -5}, {2.6, 18, -5.3}, {0, 20.8, -3.2}}) do
n[#n + 1] = E_("ey" .. #n, "body", V3(e[1], e[2], e[3]), V3(0.8, 0.8, 0.5), C(235, 225, 200))
end
for i = 1, 6 do add(E_("pu" .. i, "body", V3(math.cos(i * 1.7) * 5.8, 11 + (i % 3) * 3, math.sin(i * 1.7) * 5.6), V3(0.9, 0.9, 0.9), pu)) end
for i = 0, 1 do
for _, sd in ipairs({-1, 1}) do
local k = i .. "_" .. sd
add(PV("hp" .. k, "body", V3(sd * 5, 11, -4 + i * 8), "spl", ANG(0, sd * (0.5 - i), 0), sd))
n[#n].pha = i * 2 + 1
add(E_("cx" .. k, "hp" .. k, V3(0, 0, 0), V3(3, 3, 3), sh))
add(E_("fm" .. k, "hp" .. k, V3(sd * 4.6, 2.8, 0), V3(10, 2.6, 2.6), fl, ANG(0, 0, sd * 0.5)))
add(PV("kn" .. k, "hp" .. k, V3(sd * 9.2, 5.6, 0)))
add(E_("kb" .. k, "kn" .. k, V3(0, 0, 0), V3(2.8, 2.8, 2.8), sh))
add(E_("tb" .. k, "kn" .. k, V3(sd * 3.2, -7.6, 0), V3(2.4, 16, 2.4), fl, ANG(0, 0, sd * 0.38)))
add(E_("fo" .. k, "kn" .. k, V3(sd * 6.2, -15.2, -1), V3(5, 1.2, 6), sh))
end
end
for _, sd in ipairs({-1, 1}) do
local k = "a" .. sd
add(PV("sh" .. k, "body", V3(sd * 5.4, 17, -2), "armh", ANG(2.3, 0, sd * 0.35), sd))
add(E_("jt" .. k, "sh" .. k, V3(0, 0, 0), V3(3.6, 3.6, 3.6), sh))
add(E_("ua" .. k, "sh" .. k, V3(0, -4.6, 0), V3(2.8, 9.4, 2.8), fl))
add(PV("el" .. k, "sh" .. k, V3(0, -9, 0), nil, ANG(-1.5, 0, 0)))
add(E_("fa" .. k, "el" .. k, V3(0, -4.2, 0), V3(2.2, 8.4, 2.2), fl))
add(E_("hn" .. k, "el" .. k, V3(0, -9.4, 0), V3(2.6, 3.2, 1.4), sh))
for c = -1, 2 do add(CY("fg" .. k .. c, "el" .. k, V3(c * 0.8 - 0.4, -11.8, 0), 0.4, 3.4, sh, ANG(0, 0, c * 0.08))) end
end
MON[15] = {name = "اللحم 610", nodes = n, cam = 22, speed = 36, snd = 3, jump = 85}
end

-- 16) SCP-3000 أنانتا شيشا (ثعبان عملاق)
do
local dk, lt, fn = C(20, 38, 32), C(70, 96, 82), C(14, 26, 22)
local n = {}
local function add(x) n[#n + 1] = x end
add(PV("body", "base", V3(0, 0, 0), "body"))
add(PV("head", "body", V3(0, 17, -1), "head"))
add(E_("skull", "head", V3(0, 0, -3), V3(8.4, 7.4, 11), dk))
add(E_("crest", "head", V3(0, 4.2, -1), V3(1.2, 5, 9), fn))
for _, sd in ipairs({-1, 1}) do
local ey = E_("eye" .. sd, "head", V3(sd * 3.6, 1.8, -3.4), V3(1.8, 1.8, 1.4), C(235, 245, 255))
ey.mat = Enum.Material.Neon
add(ey)
add(E_("brow" .. sd, "head", V3(sd * 3.7, 3, -3.4), V3(2.4, 0.9, 2.2), fn))
end
for i = 0, 5 do
for _, sd in ipairs({-1, 1}) do
add(CY("tu" .. i .. sd, "head", V3(sd * 3.4, -3.8, -0.5 - i * 1.8), 0.6, 2.4, C(236, 232, 214)))
end
end
add(PV("jaw", "head", V3(0, -2.4, 0.5), nil, ANG(-0.6, 0, 0)))
add(E_("jw", "jaw", V3(0, -0.8, -4.6), V3(7, 2.2, 10.4), lt))
add(E_("tg", "jaw", V3(0, 0.4, -4.6), V3(5, 1, 8), C(120, 30, 40)))
for i = 0, 5 do
for _, sd in ipairs({-1, 1}) do
add(CY("tl" .. i .. sd, "jaw", V3(sd * 3, 1.2, -1.4 - i * 1.7), 0.55, 2.2, C(236, 232, 214)))
end
end
local prev = "body"
for i = 1, 16 do
local r = 4.6 - i * 0.2
local base = nil
if i <= 3 then base = ANG(0.3, 0, 0) elseif i <= 6 then base = ANG(-0.3, 0, 0) end
local pz = (i == 1) and 2 or 5.4
local py = (i == 1) and 17 or 0
add(PV("s" .. i, prev, V3(0, py, pz), "snk", base))
n[#n].pha = i
add(E_("sg" .. i, "s" .. i, V3(0, 0, 0), V3(r * 2, r * 2, 7.2), dk))
add(E_("bl" .. i, "s" .. i, V3(0, -r * 0.55, 0), V3(r * 1.5, r * 1.1, 6.6), lt))
if i % 2 == 0 then add(E_("fin" .. i, "s" .. i, V3(0, r * 0.95, 0), V3(0.6, 2.4, 3.6), fn)) end
prev = "s" .. i
end
MON[16] = {name = "ثعبان 3000", nodes = n, cam = 22, speed = 42, snd = 2, heal = true}
end

-- 17) SCP-076 هابيل (منجل وغراب)
do
local pale, wh = C(216, 178, 164), C(236, 230, 216)
local n = biped({s = 1.35, skin = pale, cloth = wh, leg = pale, foot = pale, w = 0.85, arm = 1.05, head = {4.4, 5.4, 4.6}, eye = C(30, 12, 12), mouth = C(120, 40, 40),
extra = function(add, v)
add(E_("robe", "body", v(0, 11, 0), v(8.4, 15, 6.4), wh))
add(E_("sash", "spine", v(0, 5, -2.5), v(9, 1.6, 1.2), C(205, 195, 175), ANG(0, 0, 0.5)))
for i = 0, 6 do add(E_("hem" .. i, "body", v(-4 + i * 1.35, 3.4 + (i % 2), 0), v(1.6, 3.4, 5.6), wh)) end
add(E_("hair", "head", v(0, -0.8, 2), v(4.8, 6.6, 2.2), C(30, 22, 20)))
for i = 0, 11 do
local sd = (i % 2 == 0) and -1 or 1
add(E_("vn" .. i, "spine", v(sd * (1 + (i % 3)), 2 + (i // 2) * 1.4, -2.6), v(0.32, 3, 0.3), C(190, 24, 24), ANG(0, 0, sd * 0.5)))
end
add(CY("staff", "el1", v(0, -6, -1.8), 0.7, 25, C(44, 34, 28)))
add(E_("bl1", "el1", v(0, 6.8, -2.8), v(0.6, 1.8, 7), C(30, 32, 40), ANG(0.5, 0, 0)))
add(E_("bl2", "el1", v(0, 7.2, -8), v(0.5, 1.2, 8), C(34, 36, 44), ANG(0.9, 0, 0)))
add(E_("bl3", "el1", v(0, 5.2, -13), v(0.4, 0.8, 5), C(40, 40, 50), ANG(1.2, 0, 0)))
add(E_("rvb", "el-1", v(0, -9.8, 0), v(1.7, 1.6, 3.2), C(10, 10, 14)))
add(E_("rvh", "el-1", v(0, -9.2, -1.8), v(1.1, 1.1, 1.1), C(10, 10, 14)))
add(E_("rvk", "el-1", v(0, -9.2, -2.7), v(0.4, 0.4, 0.9), C(220, 170, 60)))
add(E_("rvw", "el-1", v(0.8, -9.6, 0.6), v(1.8, 0.4, 3), C(14, 14, 20), ANG(0, 0, 0.3)))
end})
MON[17] = {name = "هابيل 076", nodes = n, cam = 28, speed = 34, snd = 3, heal = true}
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
local VOICES = {"106807522596226", "108728627194605", "100814879202214", "139077493493541", "102531992185906", "78246587103883", "117205620210081", "75231860260350", "105282728241763", "98758695989925", "116857054722905", "113427458120309", "118699392802114", "110891167067269", "94361615576833", "111105035441696", "91443900029129", "99853786091776", "133690233874874", "132130224280947", "120457909155681"}
local function addSound(m)
pcall(function()
local par = m.base or m.parts[1]
if not par then return end
local sn = Instance.new("Sound")
sn.SoundId = "rbxassetid://" .. VOICES[rnd(1, #VOICES)]
sn.Volume = 5
sn.RollOffMaxDistance = 400
sn.RollOffMinDistance = 35
sn.Parent = par
m.snd = sn
m.nextSnd = 0
end)
end
for k in pairs(MON) do MON[k] = nil end
local IDS = {74594605911344, 8388895760, 15475676857, 74773516682958, 568043724, 111259300223224, 13786528512, 17386119574, 125380551823025, 13260849715, 15958443421, 110044174403482, 13567684665, 13412574179, 14708815998, 11941895907, 14461117351, 131589700524692, 87048466894982, 15186439614, 16285818277, 111445590757309, 124913797157233, 454965215, 99037673657956, 14301510579, 15408180765, 15027859325, 14012940725, 80063372054414, 117363384042200, 14868600357, 98096911197142, 18369628668, 8738184735, 13044621295, 15419359121, 12153907379, 17266632630, 12192371335, 107174514725279, 11452953238, 9335134845, 18260365971, 17178817926, 9734380042, 11274686619, 10148735416, 6750103145, 9590800847, 9295155718, 15985480463, 26941970}
for i, aid in ipairs({}) do
MON[i] = {name = "وحش " .. i, nodes = {}, asset = aid, h = 34, cam = 24, speed = 34, snd = (i % 3) + 1, yaw = 0}
end
-- ===== تخصيص مشية كل وحش =====
-- المفتاح = رقم الوحش بالقائمة (1 هو اول وحش). كل الحقول اختيارية:
--  yaw    = تدوير الوحش (0 / 1.57 / 3.14 / -1.57) اذا كان وجهه لجهة غلط
--  h      = الطول (افتراضي 34)
--  speed  = سرعة المشي (افتراضي 34)
--  cam    = ارتفاع الكاميرا (افتراضي 24)
--  swing  = قوة تحريك الارجل (افتراضي 0.7)
--  armk   = قوة تحريك الاذرع (افتراضي 0.8)
--  legz   = نسبة الارتفاع الي تعتبر ارجل 0..1 (افتراضي 0.38)
--  arms   = false يلغي تحريك الاذرع
--  walk   = "waddle" يلغي الارجل ويخليه يتمايل بس
local OVR = {
-- [1] = {yaw = 3.14, h = 40, swing = 0.9},
-- [2] = {walk = "waddle"},
}
for i, o in pairs(OVR) do
if MON[i] then for k, v in pairs(o) do MON[i][k] = v end end
end
local ASSET, FAIL, LOADING = {}, {}, {}
local function loadAsset(id)
if ASSET[id] or FAIL[id] or LOADING[id] then return end
local spec = MON[id]
if not (spec and spec.asset) then return end
LOADING[id] = true
task.spawn(function()
local ok, res = pcall(function() return game:GetObjects("rbxassetid://" .. spec.asset)[1] end)
if ok and res then
pcall(function()
if not res:IsA("Model") then
local m = Instance.new("Model")
if res:IsA("Folder") then
for _, c in ipairs(res:GetChildren()) do c.Parent = m end
else
res.Parent = m
end
res = m
end
for _, d in ipairs(res:GetDescendants()) do
if d:IsA("LuaSourceContainer") or d:IsA("Sound") or d:IsA("Humanoid") or d:IsA("Animator") or d:IsA("AnimationController") or d:IsA("JointInstance") or d:IsA("WeldConstraint") or d:IsA("BodyMover") then pcall(function() d:Destroy() end) end
end
end)
ASSET[id] = res
else
FAIL[id] = true
end
LOADING[id] = nil
end)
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
-- تحليل الاطراف تلقائياً (ارجل/اذرع) من اماكن القطع
local lw = {}
local lmeta = {}
do
local minY, maxY, minX, maxX = 1e9, -1e9, 1e9, -1e9
for _, p in ipairs(parts) do
local q = p.Position
minY, maxY = math.min(minY, q.Y), math.max(maxY, q.Y)
minX, maxX = math.min(minX, q.X), math.max(maxX, q.X)
end
local H, W = maxY - minY, maxX - minX
if spec.walk ~= "waddle" and #parts >= 6 and H > 1 and W > 0.5 then
local mx = (minX + maxX) / 2
local mz = 0
for _, p in ipairs(parts) do mz = mz + p.Position.Z end
mz = mz / #parts
local groups = {}
for _, p in ipairs(parts) do
local q = p.Position
local f = (q.Y - minY) / H
local ax = q.X - mx
local kind
if f < (spec.legz or 0.38) then kind = "leg"
elseif spec.arms ~= false and f > 0.42 and f < 0.92 and math.abs(ax) > W * 0.3 then kind = "arm" end
if kind then
local sx = (ax >= 0) and 1 or -1
local sz = (q.Z - mz >= 0) and 1 or -1
local key = kind .. sx .. sz
local g = groups[key]
if not g then g = {kind = kind, sx = sx, sz = sz, ps = {}, sy = 0, cx = 0, cz = 0} groups[key] = g end
g.ps[#g.ps + 1] = p
g.cx = g.cx + q.X
g.cz = g.cz + q.Z
g.sy = g.sy + q.Y
end
end
local nleg, zs = 0, {}
for _, g in pairs(groups) do
if g.kind == "leg" then nleg = nleg + 1 zs[g.sz] = true end
end
local multiZ = zs[1] and zs[-1]
if nleg >= 2 then
for _, g in pairs(groups) do
local n = #g.ps
local py = (g.kind == "leg") and (minY + 0.42 * H) or (minY + 0.85 * H)
local piv = rootCF:ToObjectSpace(CF(g.cx / n, py, g.cz / n))
local ph
if g.kind == "leg" then ph = multiZ and (g.sx * g.sz) or g.sx
else ph = -g.sx end
for _, p in ipairs(g.ps) do lmeta[p] = {piv = piv, ph = ph, arm = g.kind == "arm"} end
end
end
end
end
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
local lm = lmeta[p]
if lm then lw[#lw + 1] = {w = w, rel = rel, piv = lm.piv, ph = lm.ph, arm = lm.arm} end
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
local rm = {id = id, spec = spec, ch = ch, hrp = hrp, hum = hum, parts = parts, w = {}, ph = 0, model = mdl, asset = true, w0 = w0, c0 = c0, born = os.clock(), lw = lw}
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
if spec.asset then
if FAIL[id] then return nil end
if not ASSET[id] then loadAsset(id) return nil end
local am = buildAsset(id, ch, hrp, hum, foot)
if am then return am end
FAIL[id] = true
return nil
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
do
local c = nd.col
local lum = (c.R + c.G + c.B) / 3
local mt = nd.mat
if not mt then
if c.R > 0.85 and c.G < 0.35 then mt = Enum.Material.Neon
elseif lum < 0.22 then mt = Enum.Material.Slate
elseif c.R > c.G + 0.12 and c.R > c.B + 0.12 then mt = Enum.Material.Sand
elseif lum > 0.8 then mt = Enum.Material.Marble
else mt = Enum.Material.Granite end
end
p.Material = mt
if mt ~= Enum.Material.Neon then
local h = 0
for k = 1, #nd.id do h = (h * 31 + nd.id:byte(k)) % 997 end
local f = 0.86 + (h % 29) / 100
p.Color = Color3.new(math.min(1, c.R * f), math.min(1, c.G * f), math.min(1, c.B * f))
end
end
p.CanCollide = false
p.CanTouch = false
p.CanQuery = false
p.Massless = true
p.CastShadow = true
p.TopSurface = Enum.SurfaceType.Smooth
p.BottomSurface = Enum.SurfaceType.Smooth
if nd.size.X <= 0.3 and nd.size.Y <= 0.3 and nd.size.Z <= 0.3 then p.Transparency = 1 end
if nd.tr then p.Transparency = nd.tr end
if nd.fire then
local fr = Instance.new("Fire")
fr.Size = 9
fr.Heat = 0
fr.Color = Color3.fromRGB(255, 150, 30)
fr.SecondaryColor = Color3.fromRGB(255, 50, 0)
fr.Parent = p
end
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
pcall(function() m.snd.SoundId = "rbxassetid://" .. VOICES[rnd(1, #VOICES)] m.snd:Play() end)
m.nextSnd = os.clock() + 7 + rnd() * 7
end
if m.asset then
local y, tilt, yaw = 0, 0, 0
if dance then y = abs(sin(t * 7)) * 3 yaw = t * 1.6 tilt = sin(t * 3.5) * 0.12
elseif mv then y = abs(sin(ph)) * 0.9 * amp tilt = sin(ph) * ((m.lw and #m.lw > 0) and 0.03 or 0.12) * amp
else y = sin(t * 1.5) * 0.25 end
local rot = CF(0, y, 0) * ANG(0, yaw, tilt)
do
local lean = (m.spec.lean or 0.32) * (mv and 1 or 0.35)
if dance then lean = 0 end
rot = rot * ANG(-lean, 0, 0)
if mv then rot = rot * ANG(0, sin(ph) * 0.1 * amp, sin(ph * 0.5) * 0.05) end
if m.lunge then
local lt = os.clock() - m.lunge
if lt < 0.9 then
local k = sin(pi * lt / 0.9)
rot = rot * CF(0, 0, -k * 6) * ANG(-k * 0.55, 0, 0)
else
m.lunge = nil
end
end
end
if m.lw and #m.lw > 0 and not lv then
local sw
if dance then sw = sin(t * 7) * 0.8
elseif mv then sw = sin(ph) * (m.spec.swing or 0.9) * math.max(amp, 0.45)
else sw = sin(t * 1.5) * 0.03 end
for _, e in ipairs(m.lw) do
local a = sw * e.ph * (e.arm and (m.spec.armk or 1.15) or 1)
if dance and e.arm then a = 2.4 + sin(t * 9) * 0.5 end
e.w.C0 = e.piv * ANG(a, 0, 0) * e.piv:Inverse() * e.rel
end
end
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
elseif a == "snk" then
local k = mv and 1 or 0.35
if dance then k = 1.6 end
rot = ANG(0, sin(t * 2.4 - (nd.pha or 0) * 0.8) * 0.28 * k, 0)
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
if MON[id].asset then
loadAsset(id)
local t0 = os.clock()
while not ASSET[id] and not FAIL[id] and os.clock() - t0 < 15 do task.wait(0.1) end
if not ASSET[id] then pcall(function() ctx.push = ctx.push end) return false end
end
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
hum.JumpPower = spec.jump or 55
hum.CameraOffset = V3(0, spec.cam, 0)
LP.CameraMaxZoomDistance = 250
end)
setFloat(true)
push()
if spec.heal then
task.spawn(function()
while st(me).mo == id do
local h = LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
if h and h.Health > 0 then pcall(function() h.Health = h.MaxHealth end) end
task.wait(0.4)
end
end)
end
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

-- ===== لوحة ضبط المشية داخل اللعبة =====
;(function()
local HS = game:GetService("HttpService")
local SAVEF = "mc_walk.json"
local saveT = {}
if isfile and readfile then
pcall(function() if isfile(SAVEF) then saveT = HS:JSONDecode(readfile(SAVEF)) end end)
end
for k, o in pairs(saveT) do
local i = tonumber(k)
if MON[i] and type(o) == "table" then for f, v in pairs(o) do MON[i][f] = v end end
end
floatB.walk = fbtn("🚶 مشية", 82)
local wp = Instance.new("Frame")
wp.AnchorPoint = Vector2.new(1, 0.5)
wp.Position = UDim2.new(1, -10, 0.5, 0)
wp.Size = UDim2.fromOffset(250, 356)
wp.BackgroundColor3 = BLACK
wp.BackgroundTransparency = 0.1
wp.Visible = false
wp.ZIndex = 210
wp.Parent = ctx.gui
corner(wp, 12)
local wst = Instance.new("UIStroke")
wst.Color = GOLD
wst.Thickness = 2
wst.Parent = wp
local function mk(cls, props)
local o = Instance.new(cls)
for k, v in pairs(props) do o[k] = v end
o.ZIndex = 211
o.Parent = wp
return o
end
local title = mk("TextLabel", {BackgroundTransparency = 1, Size = UDim2.new(1, -44, 0, 26), Position = UDim2.fromOffset(8, 4), Text = "ضبط المشية", TextSize = 15, Font = Enum.Font.GothamBold, TextColor3 = GOLD})
local xb = mk("TextButton", {Size = UDim2.fromOffset(30, 24), Position = UDim2.new(1, -36, 0, 5), BackgroundColor3 = Color3.fromRGB(50, 50, 50), Text = "x", TextSize = 14, Font = Enum.Font.GothamBold, TextColor3 = WHITE})
corner(xb, 8)
xb.MouseButton1Click:Connect(function() wp.Visible = false end)
local function cur() return st(me).mo end
local function rebuild()
local r = R[me]
if r and r.mon then
pcall(function() r.mon.model:Destroy() end)
r.mon = nil
end
end
local function setF(f, v)
local id = cur()
if id == 0 or not MON[id] then return end
MON[id][f] = v
local k = tostring(id)
saveT[k] = saveT[k] or {}
saveT[k][f] = v
if f == "speed" then
local hum = LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
if hum then pcall(function() hum.WalkSpeed = v end) end
elseif f == "cam" then
local hum = LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
if hum then pcall(function() hum.CameraOffset = V3(0, v, 0) end) end
else
rebuild()
end
end
local function getF(f, d)
local id = cur()
local sp = MON[id]
if not sp then return d end
local v = sp[f]
if v == nil then return d end
return v
end
local rowsY = 34
local function row(name, f, def, step, lo, hi)
local y = rowsY
rowsY = rowsY + 32
mk("TextLabel", {BackgroundTransparency = 1, Size = UDim2.fromOffset(100, 28), Position = UDim2.fromOffset(8, y), Text = name, TextSize = 13, Font = Enum.Font.GothamBold, TextColor3 = WHITE, TextXAlignment = Enum.TextXAlignment.Right})
local mn = mk("TextButton", {Size = UDim2.fromOffset(34, 28), Position = UDim2.fromOffset(114, y), BackgroundColor3 = Color3.fromRGB(60, 60, 60), Text = "−", TextSize = 18, Font = Enum.Font.GothamBold, TextColor3 = WHITE})
local vl = mk("TextLabel", {BackgroundTransparency = 1, Size = UDim2.fromOffset(50, 28), Position = UDim2.fromOffset(150, y), Text = "", TextSize = 13, Font = Enum.Font.GothamBold, TextColor3 = GOLD})
local pl = mk("TextButton", {Size = UDim2.fromOffset(34, 28), Position = UDim2.fromOffset(202, y), BackgroundColor3 = Color3.fromRGB(60, 60, 60), Text = "+", TextSize = 18, Font = Enum.Font.GothamBold, TextColor3 = WHITE})
corner(mn, 8) corner(pl, 8)
local function show() vl.Text = tostring(math.floor(getF(f, def) * 100 + 0.5) / 100) end
mn.MouseButton1Click:Connect(function() setF(f, math.max(lo, getF(f, def) - step)) show() end)
pl.MouseButton1Click:Connect(function() setF(f, math.min(hi, getF(f, def) + step)) show() end)
wp:GetPropertyChangedSignal("Visible"):Connect(function() if wp.Visible then show() end end)
end
row("الطول", "h", 34, 3, 6, 150)
row("السرعة", "speed", 34, 4, 8, 120)
row("قوة الارجل", "swing", 0.7, 0.1, 0, 2)
row("قوة الاذرع", "armk", 0.8, 0.1, 0, 2)
row("ارتفاع الارجل", "legz", 0.38, 0.04, 0.1, 0.7)
row("الانحناء", "lean", 0.32, 0.05, 0, 0.9)
row("الكاميرا", "cam", 24, 3, 0, 120)
local function tbtn(text, x, y, w, fn)
local b = mk("TextButton", {Size = UDim2.fromOffset(w, 30), Position = UDim2.fromOffset(x, y), BackgroundColor3 = Color3.fromRGB(60, 60, 60), Text = text, TextSize = 13, Font = Enum.Font.GothamBold, TextColor3 = WHITE})
corner(b, 8)
b.MouseButton1Click:Connect(function() fn(b) end)
return b
end
tbtn("🔄 دوّر الوجه", 8, rowsY + 2, 114, function() setF("yaw", ((getF("yaw", 0) + math.pi / 2) % (math.pi * 2))) end)
tbtn("بدون ارجل: لا", 128, rowsY + 2, 114, function(b)
local on = getF("walk", "") ~= "waddle"
setF("walk", on and "waddle" or "")
b.Text = on and "بدون ارجل: نعم" or "بدون ارجل: لا"
end)
tbtn("الاذرع: تتحرك", 8, rowsY + 38, 114, function(b)
local on = getF("arms", true) ~= false
setF("arms", not on)
b.Text = on and "الاذرع: ثابته" or "الاذرع: تتحرك"
end)
tbtn("💾 حفظ", 128, rowsY + 38, 114, function(b)
if writefile then pcall(function() writefile(SAVEF, HS:JSONEncode(saveT)) end) end
b.Text = "✔ انحفظ"
task.delay(1.5, function() b.Text = "💾 حفظ" end)
end)
floatB.walk.MouseButton1Click:Connect(function() wp.Visible = not wp.Visible end)
floatB.walk:GetPropertyChangedSignal("Visible"):Connect(function() if not floatB.walk.Visible then wp.Visible = false end end)
end)()

---------------------------------------------------------------- اللوحه
local panel = Instance.new("Frame")
panel.Name = "FXPanel"
panel.AnchorPoint = Vector2.new(0.5, 0.5)
panel.Position = UDim2.fromScale(0.5, 0.55)
panel.Size = UDim2.fromOffset(316, 204)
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
lbl("✨ المؤثرات", 6, 17, GOLD)
pbtn("x", 272, 6, 30, 26, Color3.fromRGB(40, 40, 40), WHITE).MouseButton1Click:Connect(function() panel.Visible = false end)
lbl("مؤثرات حولك (يشوفها كل مستخدمي السكربت)", 38, 12, Color3.fromRGB(190, 190, 190))
local fxList = {{"P", "🪐"}, {"H", "👑"}, {"L", "❤️"}, {"F", "🔥"}, {"I", "❄️"}, {"T", "⚡"}, {"W", "جناح"}, {"S", "سيوف"}, {"B", "ثقب"}, {"K", "كرات"}, {"D", "جناحين"}}
local OFF, ON = Color3.fromRGB(45, 45, 45), GOLD
local fbs = {}
for i, it in ipairs(fxList) do
local b = pbtn(it[2], 4 + (i - 1) * 27.6, 62, 26, 40, OFF, WHITE)
b.TextSize = (utf8.len(it[2]) > 2) and 9 or 16
fbs[it[1]] = b
b.MouseButton1Click:Connect(function()
local s = st(me)
s.fx[it[1]] = (not s.fx[it[1]]) or nil
b.BackgroundColor3 = s.fx[it[1]] and ON or OFF
b.TextColor3 = s.fx[it[1]] and BLACK or WHITE
push()
end)
end
local mbs = {}
local msf = Instance.new("ScrollingFrame")
msf.Visible = false
msf.Position = UDim2.fromOffset(6, 134)
msf.Size = UDim2.fromOffset(304, 88)
msf.BackgroundTransparency = 1
msf.BorderSizePixel = 0
msf.ScrollBarThickness = 4
msf.CanvasSize = UDim2.fromOffset(0, 44 * math.ceil(#MON / 3))
msf.ZIndex = 62
msf.Parent = panel
local MONBG = Color3.fromRGB(70, 20, 90)
for i = 1, #MON do
local b = Instance.new("TextButton")
b.Position = UDim2.fromOffset(4 + ((i - 1) % 3) * 100, math.floor((i - 1) / 3) * 44)
b.Size = UDim2.fromOffset(96, 38)
b.BackgroundColor3 = MONBG
b.Text = MON[i].name
b.TextSize = 13
b.Font = Enum.Font.GothamBold
b.TextColor3 = WHITE
b.ZIndex = 63
b.Parent = msf
corner(b, 8)
mbs[i] = b
b.MouseButton1Click:Connect(function()
local s = st(me)
if s.mo == i then
stopMonster()
else
startMonster(i)
end
for j, bb in pairs(mbs) do bb.BackgroundColor3 = (st(me).mo == j) and ON or MONBG bb.TextColor3 = (st(me).mo == j) and BLACK or WHITE end
if st(me).mo ~= 0 then panel.Visible = false end
end)
end
for i = 1, #MON do
task.spawn(function()
local ok, info = pcall(function() return game:GetService("MarketplaceService"):GetProductInfo(MON[i].asset) end)
if ok and info and info.Name and mbs[i] then
MON[i].name = info.Name
mbs[i].Text = info.Name
mbs[i].TextSize = 11
mbs[i].TextWrapped = true
end
end)
end
local KILLREF = {}
local akB = pbtn("السماح بالمشاهد الدموية علي: نعم", 12, 160, 292, 32, Color3.fromRGB(110, 30, 30), WHITE)
akB.MouseButton1Click:Connect(function()
if KILLREF.t then
KILLREF.t.allow = not KILLREF.t.allow
akB.Text = KILLREF.t.allow and "السماح بالمشاهد الدموية علي: نعم" or "السماح بالمشاهد الدموية علي: لا"
end
end)
local offB = pbtn("اطفاء كل المؤثرات", 12, 116, 292, 32, Color3.fromRGB(60, 60, 60), WHITE)
offB.MouseButton1Click:Connect(function()
local s = st(me)
s.fx = {}
for _, b in pairs(fbs) do b.BackgroundColor3 = OFF b.TextColor3 = WHITE end
push()
end)


---------------------------------------------------------------- القتل (لمستخدمي السكربت فقط)
local KILL = {allow = true, seen = {}, tgt = nil}
KILLREF.t = KILL
local function bloodBurst(pos, gy)
local parts = {}
for i = 1, 70 do
local sz = 0.3 + rnd() * 0.5
local p = Instance.new("Part")
p.Anchored = true
p.CanCollide = false
p.CanTouch = false
p.CanQuery = false
p.CastShadow = false
p.Size = V3(sz, sz, sz)
p.Color = Color3.fromRGB(150 + rnd(0, 90), rnd(0, 25), rnd(0, 25))
p.Material = Enum.Material.SmoothPlastic
p.CFrame = CF(pos + V3((rnd() - 0.5) * 2, (rnd() - 0.2) * 2, (rnd() - 0.5) * 2))
p.Parent = folder
parts[i] = {p = p, v = V3((rnd() - 0.5) * 34, 8 + rnd() * 26, (rnd() - 0.5) * 34), sz = sz, rest = false}
end
local t0 = os.clock()
local conn
conn = RunService.Heartbeat:Connect(function(dt)
local age = os.clock() - t0
for _, b in ipairs(parts) do
if not b.rest then
b.v = b.v - V3(0, 90 * dt, 0)
local np = b.p.Position + b.v * dt
if np.Y <= gy + b.sz / 2 then
np = V3(np.X, gy + b.sz / 2, np.Z)
b.rest = true
end
b.p.CFrame = CF(np) * ANG(age * 3, age * 4, 0)
end
if age > 3 then b.p.Transparency = math.min(1, (age - 3) / 1.2) end
end
if age > 4.3 then
conn:Disconnect()
for _, b in ipairs(parts) do pcall(function() b.p:Destroy() end) end
end
end)
end
-- يتنفذ عند كل مستخدمين السكربت: killerUid قتل victimUid
function api.onKill(killerUid, victimUid, seq, fresh)
if not seq or KILL.seen[killerUid] == seq then return end
KILL.seen[killerUid] = seq
if not fresh then return end
local ks = S[killerUid]
if killerUid ~= me and not (ks and ks.mo and ks.mo ~= 0) then return end
local vp = Players:GetPlayerByUserId(victimUid)
local vch = vp and vp.Character
local vhrp = vch and vch:FindFirstChild("HumanoidRootPart")
if not vhrp then return end
local kr = R[killerUid]
if kr and kr.mon then kr.mon.lunge = os.clock() end
local kp = Players:GetPlayerByUserId(killerUid)
local khrp = kp and kp.Character and kp.Character:FindFirstChild("HumanoidRootPart")
if khrp and (khrp.Position - vhrp.Position).Magnitude > 40 then return end
task.delay(0.45, function()
local h2 = vch and vch:FindFirstChild("HumanoidRootPart")
if not h2 then return end
bloodBurst(h2.Position, h2.Position.Y - 3)
if victimUid == me and KILL.allow then
local hum = vch:FindFirstChildOfClass("Humanoid")
if hum and hum.Health > 0 then
pcall(function()
hum.Health = 0
vch:BreakJoints()
for _, pp in ipairs(vch:GetDescendants()) do
if pp:IsA("BasePart") then pp.AssemblyLinearVelocity = V3((rnd() - 0.5) * 60, 30 + rnd() * 30, (rnd() - 0.5) * 60) end
end
end)
end
end
end)
end

-- زر القتل (لراكب الوحش فقط)
do
local kb = Instance.new("TextButton")
kb.Size = UDim2.fromOffset(120, 46)
kb.Position = UDim2.new(0, 16, 0.5, -90)
kb.BackgroundColor3 = Color3.fromRGB(170, 20, 30)
kb.Text = "🩸 قتل [E]"
kb.TextSize = 16
kb.Font = Enum.Font.GothamBold
kb.TextColor3 = WHITE
kb.Visible = false
kb.ZIndex = 200
kb.Parent = ctx.gui
corner(kb, 14)
local ku = Instance.new("UIStroke")
ku.Color = WHITE
ku.Thickness = 2
ku.Parent = kb
local last = 0
local function doKill()
if not KILL.tgt or os.clock() - last < 2 then return end
last = os.clock()
local u = KILL.tgt
local seq = ctx.kill and ctx.kill(u)
if seq then api.onKill(me, u, seq, true) end
end
kb.MouseButton1Click:Connect(doKill)
if ctx.UIS then
ctx.UIS.InputBegan:Connect(function(i, gp)
if not gp and i.KeyCode == Enum.KeyCode.E and kb.Visible then doKill() end
end)
end
task.spawn(function()
while true do
task.wait(0.25)
local tg
pcall(function()
if st(me).mo ~= 0 and ctx.isUser then
local myh = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
local best = 20
if myh then
for _, p in ipairs(Players:GetPlayers()) do
if p ~= LP and ctx.isUser(p.UserId) then
local ch = p.Character
local h = ch and ch:FindFirstChild("HumanoidRootPart")
local hum = ch and ch:FindFirstChildOfClass("Humanoid")
if h and hum and hum.Health > 0 then
local d = (h.Position - myh.Position).Magnitude
if d < best then best = d tg = p end
end
end
end
end
end
end)
KILL.tgt = tg and tg.UserId or nil
kb.Visible = tg ~= nil
if tg then kb.Text = "🩸 قتل [E]" end
end
end)
end


---------------------------------------------------------------- ابيوز (حدث بصري لكل مستخدمي السكربت)
do
local Lighting = game:GetService("Lighting")
local ABU = {seq = nil, spd = 1}
local function abuStop()
if ABU.conn then pcall(function() ABU.conn:Disconnect() end) ABU.conn = nil end
if ABU.unbind then ABU.unbind() ABU.unbind = nil end
if ABU.restore then ABU.restore() ABU.restore = nil end
for _, k in ipairs({"fold", "cc", "bl", "gm"}) do
if ABU[k] then pcall(function() ABU[k]:Destroy() end) ABU[k] = nil end
end
end
local function hsv(h) return Color3.fromHSV(h % 1, 1, 1) end
local function giant(fold, name, pos, face)
local mdl
local ok = pcall(function()
local id = tonumber(name) or Players:GetUserIdFromNameAsync(name)
local desc = Players:GetHumanoidDescriptionFromUserId(id)
mdl = Players:CreateHumanoidModelFromDescription(desc, Enum.HumanoidRigType.R15)
end)
if not (ok and mdl) then
mdl = Instance.new("Model")
local function bp(nm, sz, cf, col)
local p = Instance.new("Part")
p.Name = nm
p.Size = sz
p.CFrame = cf
p.Color = col
p.Material = Enum.Material.SmoothPlastic
p.Parent = mdl
return p
end
local k = 9
local skin = Color3.fromRGB(245, 205, 48)
local hrp = bp("HumanoidRootPart", V3(2, 2, 1) * k, CF(0, 3 * k, 0), Color3.fromRGB(190, 30, 60))
bp("Head", V3(1.2, 1.2, 1.2) * k, CF(0, 4.6 * k, 0), skin)
bp("Hat", V3(1.6, 1.5, 1.6) * k, CF(0, 5.8 * k, 0), Color3.fromRGB(140, 20, 40))
bp("Hat2", V3(2.4, 0.2, 2.4) * k, CF(0, 5.1 * k, 0), Color3.fromRGB(140, 20, 40))
bp("LA", V3(1, 2, 1) * k, CF(-1.5 * k, 3 * k, 0), skin)
bp("RA", V3(1, 2, 1) * k, CF(1.5 * k, 3 * k, 0), skin)
bp("LL", V3(1, 2, 1) * k, CF(-0.5 * k, 1 * k, 0), Color3.fromRGB(120, 20, 50))
bp("RL", V3(1, 2, 1) * k, CF(0.5 * k, 1 * k, 0), Color3.fromRGB(120, 20, 50))
mdl.PrimaryPart = hrp
else
for _, d in ipairs(mdl:GetDescendants()) do
if d:IsA("LuaSourceContainer") or d:IsA("Sound") then pcall(function() d:Destroy() end) end
end
pcall(function() mdl:ScaleTo(9) end)
end
for _, d in ipairs(mdl:GetDescendants()) do
if d:IsA("BasePart") then
d.Anchored = true
d.CanCollide = false
d.CanTouch = false
d.CanQuery = false
d.CastShadow = false
end
end
mdl.Parent = fold
local tmp = CF(pos, V3(face.X, pos.Y, face.Z))
mdl:PivotTo(tmp)
local bcf, bsz = mdl:GetBoundingBox()
local shift = (pos.Y) - (bcf.Position.Y - bsz.Y / 2)
local base = tmp + V3(0, shift, 0)
mdl:PivotTo(base)
-- عصا ملونه مع كره متوهجه
local staff = Instance.new("Part")
staff.Anchored = true staff.CanCollide = false staff.CanTouch = false staff.CanQuery = false
staff.Size = V3(2, 70, 2)
staff.Color = Color3.fromRGB(90, 60, 40)
staff.Material = Enum.Material.Wood
staff.Parent = mdl
local orb = Instance.new("Part")
orb.Shape = Enum.PartType.Ball
orb.Anchored = true orb.CanCollide = false orb.CanTouch = false orb.CanQuery = false
orb.Size = V3(12, 12, 12)
orb.Material = Enum.Material.Neon
orb.Color = Color3.fromRGB(255, 60, 180)
orb.Parent = mdl
local pl = Instance.new("PointLight")
pl.Range = 60 pl.Brightness = 4 pl.Color = Color3.fromRGB(255, 80, 200)
pl.Parent = orb
local bb = Instance.new("BillboardGui")
bb.Size = UDim2.fromOffset(240, 50)
bb.StudsOffsetWorldSpace = V3(0, 62, 0)
bb.AlwaysOnTop = true
bb.Adornee = mdl.PrimaryPart or mdl:FindFirstChildWhichIsA("BasePart")
local tl = Instance.new("TextLabel")
tl.BackgroundTransparency = 1
tl.Size = UDim2.fromScale(1, 1)
tl.Text = (name ~= "" and name or "؟")
tl.TextScaled = true
tl.Font = Enum.Font.GothamBlack
tl.TextColor3 = Color3.fromRGB(255, 220, 60)
tl.TextStrokeTransparency = 0
tl.Parent = bb
bb.Parent = mdl
return mdl, base, staff, orb
end

-- ===== معركة العمالقة =====
local function ang(a, b, c) return CFrame.Angles(a or 0, b or 0, c or 0) end
local function lerp(a, b, t) return a + (b - a) * math.max(0, math.min(1, t)) end
local function makeFighter(fold, name, scale, pos, faceTo)
local F = {}
local mdl
local ok = pcall(function()
local id = tonumber(name) or Players:GetUserIdFromNameAsync(name)
local desc = Players:GetHumanoidDescriptionFromUserId(id)
mdl = Players:CreateHumanoidModelFromDescription(desc, Enum.HumanoidRigType.R15)
end)
if ok and mdl then
for _, d in ipairs(mdl:GetDescendants()) do
if d:IsA("LuaSourceContainer") or d:IsA("Sound") then pcall(function() d:Destroy() end) end
end
local hum = mdl:FindFirstChildOfClass("Humanoid")
if hum then
hum.PlatformStand = true
pcall(function() hum.EvaluateStateMachine = false end)
hum.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
end
pcall(function() mdl:ScaleTo(scale) end)
F.J = {}
for _, d in ipairs(mdl:GetDescendants()) do
if d:IsA("BasePart") then
d.CanCollide = false d.CanTouch = false d.CanQuery = false d.CastShadow = false
d.Anchored = (d.Name == "HumanoidRootPart")
elseif d:IsA("Motor6D") then
F.J[d.Name] = d
end
end
F.rig = (F.J.RightShoulder ~= nil)
else
mdl = Instance.new("Model")
local k = scale
local function bp(nm, sz, cf, col)
local p = Instance.new("Part")
p.Name = nm p.Size = sz p.CFrame = cf p.Color = col
p.Material = Enum.Material.SmoothPlastic
p.Anchored = true p.CanCollide = false p.CanTouch = false p.CanQuery = false p.CastShadow = false
p.Parent = mdl
return p
end
local skin = Color3.fromRGB(245, 205, 48)
local c1 = Color3.fromRGB(50, 90, 200)
local hrp = bp("HumanoidRootPart", V3(2, 2, 1) * k, CF(0, 3 * k, 0), c1)
bp("Head", V3(1.2, 1.2, 1.2) * k, CF(0, 4.6 * k, 0), skin)
bp("LA", V3(1, 2, 1) * k, CF(-1.5 * k, 3 * k, 0), skin)
bp("RA", V3(1, 2, 1) * k, CF(1.5 * k, 3 * k, 0), skin)
bp("LL", V3(1, 2, 1) * k, CF(-0.5 * k, 1 * k, 0), c1)
bp("RL", V3(1, 2, 1) * k, CF(0.5 * k, 1 * k, 0), c1)
mdl.PrimaryPart = hrp
F.rig = false
end
mdl.Parent = fold
local tmp = CF(pos, V3(faceTo.X, pos.Y, faceTo.Z))
mdl:PivotTo(tmp)
local bcf, bsz = mdl:GetBoundingBox()
F.base = tmp + V3(0, pos.Y - (bcf.Position.Y - bsz.Y / 2), 0)
mdl:PivotTo(F.base)
F.m = mdl
F.top = bsz.Y
local head = mdl:FindFirstChild("Head") or mdl.PrimaryPart
local bb = Instance.new("BillboardGui")
bb.Size = UDim2.fromOffset(170, 34)
bb.StudsOffsetWorldSpace = V3(0, scale * 1.6, 0)
bb.AlwaysOnTop = true
bb.Adornee = head
local tl = Instance.new("TextLabel")
tl.BackgroundTransparency = 1
tl.Size = UDim2.fromScale(1, 1)
tl.Text = name
tl.TextScaled = true
tl.Font = Enum.Font.GothamBlack
tl.TextColor3 = Color3.fromRGB(255, 220, 60)
tl.TextStrokeTransparency = 0
tl.Parent = bb
bb.Parent = mdl
return F
end
local function burst(fold, pos, col, scale, col2)
local ps = {}
for i = 1, 70 do
local p = Instance.new("Part")
local sz = scale * (0.05 + rnd() * 0.18)
p.Size = V3(sz, sz, sz)
p.Anchored = true p.CanCollide = false p.CanTouch = false p.CanQuery = false p.CastShadow = false
p.Material = Enum.Material.Neon
p.Color = (rnd() < 0.5) and col or (col2 or Color3.fromRGB(255, 255, 255))
p.CFrame = CF(pos)
p.Parent = fold
ps[i] = {p = p, v = V3((rnd() - 0.5) * scale * 14, scale * (3 + rnd() * 9), (rnd() - 0.5) * scale * 14)}
end
local t0 = os.clock()
local conn
conn = RunService.Heartbeat:Connect(function(dt)
local age = os.clock() - t0
for _, b in ipairs(ps) do
if b.p.Parent then
b.v = b.v - V3(0, scale * 18 * dt, 0)
b.p.CFrame = CF(b.p.Position + b.v * dt) * ANG(age * 4, age * 3, 0)
b.p.Transparency = math.min(1, age / 2.2)
end
end
if age > 2.3 then
conn:Disconnect()
for _, b in ipairs(ps) do pcall(function() b.p:Destroy() end) end
end
end)
end
local function ring(fold, pos, scale)
local r = Instance.new("Part")
r.Shape = Enum.PartType.Cylinder
r.Anchored = true r.CanCollide = false r.CanTouch = false r.CanQuery = false r.CastShadow = false
r.Material = Enum.Material.Neon
r.Color = Color3.fromRGB(255, 200, 80)
r.Size = V3(scale * 0.1, scale, scale)
r.CFrame = CF(pos) * ANG(0, 0, pi / 2)
r.Parent = fold
local t0 = os.clock()
local conn
conn = RunService.Heartbeat:Connect(function()
local a = (os.clock() - t0) / 1
if a >= 1 or not r.Parent then conn:Disconnect() pcall(function() r:Destroy() end) return end
local d = scale * (1 + a * 36)
r.Size = V3(scale * 0.15, d, d)
r.CFrame = CF(pos) * ANG(0, 0, pi / 2)
r.Transparency = a
end)
end
local function startFight(fold, cc, skyCol, ex)
local scale = tonumber(ex.z) or 100
ABU.spd = math.max(0.1, math.min(8, tonumber(ex.sp) or 1))
scale = math.max(2, math.min(300, scale))
local sp = workspace:FindFirstChildWhichIsA("SpawnLocation", true)
local origin = sp and sp.Position or V3(0, 0, 0)
local fx0, fz0 = origin.X, origin.Z - 1800
local gy = 0
pcall(function()
local hit = workspace:Raycast(V3(fx0, 3000, fz0), V3(0, -6000, 0), RaycastParams.new())
if hit then gy = hit.Position.Y else gy = origin.Y - 3 end
end)
local mid = V3(fx0, gy, fz0)
local sep = scale * 3.3
local pA = mid - V3(sep / 2, 0, 0)
local pB = mid + V3(sep / 2, 0, 0)
local nA = (ex.c ~= "" and ex.c) or "Player1"
local nB = (ex.c2 ~= "" and ex.c2) or "Player2"
local FA = makeFighter(fold, nA, scale, pA, pB)
local FB = makeFighter(fold, nB, scale, pB, pA)
local fs = {FA, FB}
FA.sx = -1
FB.sx = 1
-- الدنيا هادية بالبداية وتصير حمرا بعدين
local oldL = {}
for _, k in ipairs({"FogColor", "FogStart", "FogEnd", "Ambient", "OutdoorAmbient"}) do oldL[k] = Lighting[k] end
ABU.restore = function() for k, v in pairs(oldL) do pcall(function() Lighting[k] = v end) end end
-- مطر دم حوالين الكاميرا
local cam = workspace.CurrentCamera
local RN = 400
local RS = math.max(1, scale / 25)
local rp, rpos, rcf = {}, {}, {}
local cp0 = cam and cam.CFrame.Position or mid
for i = 1, RN do
local p = Instance.new("Part")
p.Size = V3(0.4 * RS, 4 * RS, 0.4 * RS)
p.Anchored = true p.CanCollide = false p.CanTouch = false p.CanQuery = false p.CastShadow = false
p.Material = Enum.Material.Neon
p.Color = Color3.fromRGB(170 + rnd(0, 50), 0, 0)
p.Transparency = 1
p.Parent = fold
rp[i] = p
rpos[i] = V3(mid.X + (rnd() - 0.5) * 220 * RS, gy + rnd() * 110 * RS, mid.Z + (rnd() - 0.5) * 220 * RS)
rcf[i] = CF(rpos[i])
end
-- السيف الاحمر الدموي
local sw = {}
local function swordPart(sz, col, mat, y)
local p = Instance.new("Part")
p.Size = sz
p.Anchored = true p.CanCollide = false p.CanTouch = false p.CanQuery = false p.CastShadow = false
p.Color = col p.Material = mat
p.Transparency = 1
p.Parent = fold
sw[#sw + 1] = {p = p, y = y}
return p
end
swordPart(V3(scale * 1.3, scale * 7, scale * 0.3), Color3.fromRGB(200, 10, 15), Enum.Material.Neon, scale * 3.5)
swordPart(V3(scale * 0.4, scale * 6.4, scale * 0.36), Color3.fromRGB(255, 110, 50), Enum.Material.Neon, scale * 3.4)
swordPart(V3(scale * 3.8, scale * 0.6, scale * 0.8), Color3.fromRGB(25, 10, 12), Enum.Material.Metal, 0)
swordPart(V3(scale * 0.45, scale * 2.6, scale * 0.45), Color3.fromRGB(40, 15, 15), Enum.Material.Wood, -scale * 1.5)
local orb = swordPart(V3(scale * 0.95, scale * 0.95, scale * 0.95), Color3.fromRGB(255, 80, 20), Enum.Material.Neon, -scale * 3.1)
orb.Shape = Enum.PartType.Ball
local swordX = nil
local shake = 0
local viewOn = false
local rainP = Instance.new("Part")
rainP.Anchored = true rainP.CanCollide = false rainP.CanTouch = false rainP.CanQuery = false rainP.Transparency = 1
rainP.Size = V3(700, 1, 700)
rainP.CFrame = CF(mid + V3(0, 300, 0))
rainP.Parent = fold
local pe = Instance.new("ParticleEmitter")
pe.Rate = 0
pe.Lifetime = NumberRange.new(2.6, 3.2)
pe.Speed = NumberRange.new(260, 300)
pe.EmissionDirection = Enum.NormalId.Bottom
pe.SpreadAngle = Vector2.new(3, 3)
pe.Color = ColorSequence.new(Color3.fromRGB(190, 5, 10))
pe.LightEmission = 0.4
pe.Size = NumberSequence.new(0.6 + scale * 0.02)
pe.Transparency = NumberSequence.new(0.15)
pe.Acceleration = V3(0, -60, 0)
pe.Parent = rainP
local camCF, camFocus, camDist = nil, nil, nil
local camSave = {}
pcall(function() camSave.fov = cam.FieldOfView end)
local ovg = Instance.new("ScreenGui")
ovg.Name = "MCView" ovg.ResetOnSpawn = false ovg.DisplayOrder = 60
pcall(function() ovg.Parent = ctx.gui.Parent end)
if not ovg.Parent then ovg.Parent = LP:WaitForChild("PlayerGui") end
local bar = Instance.new("Frame")
bar.AnchorPoint = Vector2.new(0.5, 0)
bar.Position = UDim2.new(0.5, 0, 0, 54)
bar.Size = UDim2.fromOffset(ctx.isDev and 336 or 232, 36)
bar.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
bar.BackgroundTransparency = 0.3
bar.BorderSizePixel = 0
bar.Parent = ovg
bar.Visible = false
corner(bar, 10)
local function obtn(txt, x, w, bg)
local b = Instance.new("TextButton")
b.Position = UDim2.fromOffset(x, 3) b.Size = UDim2.fromOffset(w, 30)
b.BackgroundColor3 = bg or Color3.fromRGB(45, 45, 45)
b.Text = txt b.TextSize = 14 b.Font = Enum.Font.GothamBold b.TextColor3 = WHITE
b.Parent = bar
corner(b, 8)
return b
end
local function restoreCam()
pcall(function() cam.CameraType = Enum.CameraType.Custom cam.FieldOfView = camSave.fov or 70 end)
end
local vb = obtn("🚫 مشاهدة", 4, 96)
vb.MouseButton1Click:Connect(function()
viewOn = not viewOn
vb.Text = viewOn and "👁 مشاهدة" or "🚫 مشاهدة"
if not viewOn then restoreCam() end
end)
local spLbl = Instance.new("TextLabel")
spLbl.BackgroundTransparency = 1
spLbl.Position = UDim2.fromOffset(ctx.isDev and 150 or 104, 3) spLbl.Size = UDim2.fromOffset(80, 30)
spLbl.TextColor3 = Color3.fromRGB(255, 215, 0) spLbl.Font = Enum.Font.GothamBold spLbl.TextSize = 14
spLbl.Text = "⏱ x1"
spLbl.Parent = bar
local SPDV = {0.25, 0.5, 0.75, 1, 1.5, 2, 3, 5}
if ctx.isDev then
local function bump(d)
local bi, bd = 1, 99
for i, v in ipairs(SPDV) do if math.abs(v - ABU.spd) < bd then bd = math.abs(v - ABU.spd) bi = i end end
local nv = SPDV[math.max(1, math.min(#SPDV, bi + d))]
ABU.spd = nv
if ctx.pubSpd then pcall(ctx.pubSpd, nv) end
end
obtn("➖", 104, 42, Color3.fromRGB(120, 40, 40)).MouseButton1Click:Connect(function() bump(-1) end)
obtn("➕", 232, 42, Color3.fromRGB(40, 120, 60)).MouseButton1Click:Connect(function() bump(1) end)
obtn("⏹", 280, 52, Color3.fromRGB(90, 30, 30)).MouseButton1Click:Connect(function() if ctx.stopAll then pcall(ctx.stopAll) else abuStop() end end)
end
pcall(function()
RunService:BindToRenderStep("MCShake", Enum.RenderPriority.Camera.Value + 1, function()
if not cam then return end
if viewOn and camCF then
cam.CameraType = Enum.CameraType.Scriptable
cam.FieldOfView = 70
local sa = shake * 6
cam.CFrame = camCF * CF((rnd() - 0.5) * sa, (rnd() - 0.5) * sa, 0)
shake = shake * 0.9
elseif shake > 0.02 then
cam.CFrame = cam.CFrame * CF((rnd() - 0.5) * shake, (rnd() - 0.5) * shake, 0)
shake = shake * 0.9
end
end)
end)
ABU.unbind = function()
pcall(function() RunService:UnbindFromRenderStep("MCShake") end)
pcall(function() ovg:Destroy() end)
restoreCam()
end
local function setJ(F, n, cf) if F.J and F.J[n] then F.J[n].Transform = cf end end
local function guard(F, sh1, el1, sh2, el2)
setJ(F, "RightShoulder", ang(sh1, 0, -0.1)) setJ(F, "RightElbow", ang(el1))
setJ(F, "LeftShoulder", ang(sh2, 0, 0.1)) setJ(F, "LeftElbow", ang(el2))
end
local function walk(F, w, amp)
local a = sin(w)
setJ(F, "LeftHip", ang(a * 0.7 * amp, 0, -0.05))
setJ(F, "RightHip", ang(-a * 0.7 * amp, 0, 0.05))
setJ(F, "LeftKnee", ang(-(0.15 + 0.85 * math.max(0, -a)) * amp))
setJ(F, "RightKnee", ang(-(0.15 + 0.85 * math.max(0, a)) * amp))
guard(F, -a * 0.6 * amp, 0.3, a * 0.6 * amp, 0.3)
setJ(F, "Waist", ang(0.12))
setJ(F, "Neck", ang(0.1))
end
local function limp(F)
guard(F, 0.3, 0.2, 0.3, 0.2)
setJ(F, "LeftHip", ang(0, 0, -0.1)) setJ(F, "RightHip", ang(0, 0, 0.1))
setJ(F, "LeftKnee", ang(-0.1)) setJ(F, "RightKnee", ang(-0.1))
setJ(F, "Waist", ang(0)) setJ(F, "Neck", ang(0.1))
end
local BT = 4
local NB = 30
local TF = NB * BT
local TTURN = TF + 0.5
local TWALK = TTURN + 1.5
local TKSTOP = TWALK + 8
local TRED0 = TWALK + 3.5
local TRED1 = TRED0 + 3.5
local TKTURN = TKSTOP + 0.6
local TRISE0 = TKSTOP + 0.8
local TRISE1 = TRISE0 + 2.2
local TPOINT = TRISE1
local TFALLS = TPOINT + 2.2
local TIMP = TFALLS + 1.4
local TKFALL = TIMP + 1.0
local TWK0 = TIMP + 2.8
local dBmax = (TKSTOP - TWALK) * scale * 0.75
local swordXf = pB.X + dBmax
local Dw = (swordXf - pA.X) - 2.6 * scale
local WSP = 0.9 * scale
local TGRAB = TWK0 + Dw / WSP
local TREACH = TGRAB - 1.0
local TPULL = TGRAB + 1.0
local TSHOUT = TPULL + 0.2
local TAWAY = TSHOUT + 1.6
local TEND = TAWAY + 11
local function sm(x) x = math.max(0, math.min(1, x)) return x * x * (3 - 2 * x) end
local function stance(F)
setJ(F, "LeftHip", ang(0, 0, -0.05)) setJ(F, "RightHip", ang(0, 0, 0.05))
setJ(F, "LeftKnee", ang(0)) setJ(F, "RightKnee", ang(0))
end
local function handOf(F)
local h = F.m:FindFirstChild("RightHand") or F.m:FindFirstChild("RA")
return h and h.Position or F.m:GetPivot().Position
end
local RED = {FogColor = Color3.fromRGB(150, 10, 10), FogStart = 700, FogEnd = 8000, Ambient = Color3.fromRGB(120, 20, 20), OutdoorAmbient = Color3.fromRGB(140, 25, 25)}
local lastK, lastN, flashv, evd = -1, -1, 0, {}
local function setRed(k)
if math.abs(k - lastK) < 0.004 then return end
lastK = k
for n, v in pairs(RED) do
local o = oldL[n]
if typeof(v) == "Color3" then Lighting[n] = o:Lerp(v, k) else Lighting[n] = o + (v - o) * k end
end
cc.TintColor = Color3.new(1, 1, 1):Lerp(skyCol or Color3.fromRGB(255, 90, 90), k)
cc.Saturation = 0.35 * k
cc.Contrast = 0.25 * k
end
local function once(key, f) if not evd[key] then evd[key] = true f() end end
local swStuck = CF(swordXf, gy + 4.2 * scale, pB.Z) * ANG(0, 0, pi)
local function swSet(cf) for _, e in ipairs(sw) do e.p.CFrame = cf * CF(0, e.y, 0) end end
local function kf(u, ...)
local a = {...}
if u <= a[1] then return a[2] end
for i = 1, #a - 2, 2 do
if u <= a[i + 2] then
local q = sm((u - a[i]) / (a[i + 2] - a[i]))
return a[i + 1] + (a[i + 3] - a[i + 1]) * q
end
end
return a[#a]
end
local sc = scale
local FXS = {}
local TWS = game:GetService("TweenService")
function FXS.part(sz, col, cf, shape, tr)
local p = Instance.new("Part")
p.Anchored = true p.CanCollide = false p.CanTouch = false p.CanQuery = false p.CastShadow = false
p.Material = Enum.Material.Neon
p.Size = sz p.Color = col p.CFrame = cf p.Transparency = tr or 0
if shape then p.Shape = shape end
p.Parent = fold
return p
end
function FXS.pos(i, up) return fs[i].m:GetPivot().Position + V3(0, sc * (up or 3), 0) end
-- شعاع ضخم
function FXS.beam(s)
local A, B = FXS.pos(s[3], 3), FXS.pos(3 - s[3], 3)
local col = s[4]
local L = (B - A).Magnitude
local core = FXS.part(V3(sc * 0.9, sc * 0.9, L), Color3.fromRGB(255, 255, 255), CF(A, B) * CF(0, 0, -L / 2))
local outer = FXS.part(V3(sc * 2.6, sc * 2.6, L), col, CF(A, B) * CF(0, 0, -L / 2), nil, 0.35)
TWS:Create(core, TweenInfo.new(1.1), {Size = V3(0.05, 0.05, L), Transparency = 1}):Play()
TWS:Create(outer, TweenInfo.new(1.3), {Size = V3(0.05, 0.05, L), Transparency = 1}):Play()
game:GetService("Debris"):AddItem(core, 1.5) game:GetService("Debris"):AddItem(outer, 1.5)
burst(fold, A, col, sc * 1.4, Color3.fromRGB(255, 255, 255))
burst(fold, B, col, sc * 2.2, Color3.fromRGB(255, 220, 120))
ring(fold, V3(B.X, gy + 1, B.Z), sc * 1.6)
shake = sc * 0.03 flashv = 0.7
end
-- برق
function FXS.lightning(s)
local col = s[4]
for who = 1, 2 do
if s[3] == 0 or s[3] == who then
local c = FXS.pos(who, 3)
for b = 1, 7 do
local cur = c
local dir = V3(rnd() - 0.5, rnd() - 0.2, rnd() - 0.5).Unit
for seg = 1, 6 do
local nxt = cur + (dir + V3((rnd() - 0.5) * 0.9, (rnd() - 0.5) * 0.9, (rnd() - 0.5) * 0.9)).Unit * sc * 2.2
local L = (nxt - cur).Magnitude
local p = FXS.part(V3(sc * 0.18, sc * 0.18, L), (rnd() < 0.5) and col or Color3.fromRGB(255, 255, 255), CF(cur, nxt) * CF(0, 0, -L / 2))
TWS:Create(p, TweenInfo.new(0.6 + rnd() * 0.3), {Transparency = 1}):Play()
game:GetService("Debris"):AddItem(p, 1.2)
cur = nxt
end
end
burst(fold, c, col, sc * 1.2, Color3.fromRGB(255, 255, 255))
end
end
shake = sc * 0.02 flashv = 0.5
end
-- كرة طاقة تتشحن وتنفجر
function FXS.orb(s)
local who = s[3]
local col = s[4]
local o = FXS.part(V3(0.5, 0.5, 0.5), col, CF(FXS.pos(who, 9)), Enum.PartType.Ball, 0.1)
local halo = FXS.part(V3(1, 1, 1), col, o.CFrame, Enum.PartType.Ball, 0.7)
local t1 = os.clock()
local cn
cn = RunService.Heartbeat:Connect(function()
local a = (os.clock() - t1) / 2.4
if a >= 1 or not o.Parent then
cn:Disconnect()
if o.Parent then
local p = o.Position
burst(fold, p, col, sc * 2.5, Color3.fromRGB(255, 255, 255))
ring(fold, V3(p.X, gy + 1, p.Z), sc * 2)
shake = sc * 0.03 flashv = 0.8
end
pcall(function() o:Destroy() halo:Destroy() end)
return
end
local pp = FXS.pos(who, 9 + a * 2)
local d = sc * (0.5 + 3.5 * a)
o.Size = V3(d, d, d) o.CFrame = CF(pp)
local hd = d * (1.8 + sin(a * 40) * 0.2)
halo.Size = V3(hd, hd, hd) halo.CFrame = CF(pp)
end)
end
-- بوابه خضراء
function FXS.green(s)
local P = FXS.pos(s[3], 3) + V3(0, 0, 0)
local g = FXS.part(V3(sc * 0.4, sc * 9, sc * 9), Color3.fromRGB(60, 255, 90), CF(P) * ANG(0, 0, 0), Enum.PartType.Cylinder, 0.3)
g.CFrame = CF(P) * ANG(0, pi / 2, 0)
TWS:Create(g, TweenInfo.new(1.4), {Transparency = 1, Size = V3(sc * 0.2, sc * 16, sc * 16)}):Play()
game:GetService("Debris"):AddItem(g, 1.6)
burst(fold, P, Color3.fromRGB(60, 255, 90), sc * 2, Color3.fromRGB(255, 255, 255))
shake = sc * 0.015 flashv = 0.4
end
-- تشقق الارض وصخور
function FXS.crack(s)
local P = V3(mid.X, gy + 0.5, mid.Z)
burst(fold, P, Color3.fromRGB(40, 40, 40), sc * 2.6, Color3.fromRGB(110, 110, 110))
for i = 1, 9 do
local a = rnd() * pi * 2
local L = sc * (6 + rnd() * 9)
local p = FXS.part(V3(sc * 0.25, sc * 0.1, L), Color3.fromRGB(15, 15, 15), CF(P + V3(cos(a) * L / 2, 0.2, sin(a) * L / 2), P + V3(cos(a) * L, 0.2, sin(a) * L)))
p.Material = Enum.Material.Slate
TWS:Create(p, TweenInfo.new(5), {Transparency = 1}):Play()
game:GetService("Debris"):AddItem(p, 5.2)
end
ring(fold, P, sc * 2)
shake = sc * 0.035
end
-- جمجمه
function FXS.skull(s)
local bb = Instance.new("BillboardGui")
bb.Size = UDim2.fromOffset(220, 220) bb.AlwaysOnTop = true
bb.StudsOffsetWorldSpace = V3(0, sc * 5, 0)
bb.Adornee = fs[s[3]].m:FindFirstChild("Head") or fs[s[3]].m.PrimaryPart
local tl = Instance.new("TextLabel")
tl.BackgroundTransparency = 1 tl.Size = UDim2.fromScale(1, 1) tl.Text = "☠" tl.TextScaled = true
tl.TextColor3 = Color3.fromRGB(255, 255, 255) tl.Font = Enum.Font.GothamBlack
tl.TextStrokeTransparency = 0 tl.TextStrokeColor3 = Color3.fromRGB(150, 0, 0)
tl.Parent = bb
bb.Parent = fs[s[3]].m
TWS:Create(tl, TweenInfo.new(2.2), {TextTransparency = 1, TextStrokeTransparency = 1}):Play()
game:GetService("Debris"):AddItem(bb, 2.4)
shake = sc * 0.02 flashv = 0.5
end
local RDC, CYN, GRN, WHT = Color3.fromRGB(255, 30, 30), Color3.fromRGB(60, 230, 255), Color3.fromRGB(60, 255, 90), Color3.fromRGB(255, 255, 255)
local SPEC = {
{12, "orb", 2, RDC}, {15, "beam", 1, RDC}, {24, "lightning", 2, CYN}, {33, "green", 2}, {41, "crack", 0},
{50, "beam", 2, CYN}, {58, "orb", 1, CYN}, {61, "lightning", 1, CYN}, {70, "beam", 1, RDC}, {79, "skull", 2},
{86, "green", 1}, {92, "orb", 2, RDC}, {95, "beam", 2, RDC}, {103, "lightning", 0, CYN}, {110, "crack", 0}, {113, "beam", 1, GRN}
}
local function pose0(t)
return {sh1 = 0.9, el1 = 1.4, sh2 = 0.9, el2 = 1.4, hipL = 0.3, kneeL = -0.5, hipR = -0.25, kneeR = -0.2,
waist = sin(t * 3) * 0.04, neck = 0, zm = 0, y = 0, pitch = 0, yaw = 0, lat = 0}
end
local HIT = {punch = 0.95, uppercut = 0.95, kick = 0.9, spin = 1.0, flipkick = 1.05, slam = 1.05, chop = 0.95}
local ATK = {}
ATK.punch = function(S, u, left)
local sh = kf(u, 0, 0.9, 0.7, -0.8, 0.95, 1.55, 1.9, 0.9)
local el = kf(u, 0, 1.4, 0.7, 1.7, 0.95, 0.05, 1.9, 1.4)
if left then S.sh2, S.el2 = sh, el else S.sh1, S.el1 = sh, el end
S.waist = kf(u, 0, 0, 0.7, 0.3, 0.95, -0.5, 1.9, 0)
S.zm = sc * kf(u, 0, 0, 0.7, 0.25, 0.95, -0.55, 1.9, 0)
end
ATK.uppercut = function(S, u)
S.hipL = kf(u, 0, 0.3, 0.6, 1.0, 0.95, 0.2, 2, 0.3) S.hipR = kf(u, 0, -0.25, 0.6, 0.7, 0.95, -0.3, 2, -0.25)
S.kneeL = kf(u, 0, -0.5, 0.6, -1.4, 0.95, -0.1, 2, -0.5) S.kneeR = kf(u, 0, -0.2, 0.6, -1.3, 0.95, -0.1, 2, -0.2)
S.y = sc * kf(u, 0, 0, 0.6, -0.35, 0.95, 0.6, 1.5, 0.2, 2, 0)
S.sh1 = kf(u, 0, 0.9, 0.6, -0.4, 0.95, 2.7, 2, 0.9) S.el1 = kf(u, 0, 1.4, 0.6, 1.5, 0.95, 0.1, 2, 1.4)
S.waist = kf(u, 0, 0, 0.6, -0.25, 0.95, 0.35, 2, 0)
S.zm = sc * kf(u, 0, 0, 0.6, 0.1, 0.95, -0.45, 2, 0)
end
ATK.kick = function(S, u)
S.hipR = kf(u, 0, -0.25, 0.6, 0.6, 0.9, 1.6, 1.9, -0.25)
S.kneeR = kf(u, 0, -0.2, 0.6, -1.3, 0.9, -0.05, 1.9, -0.2)
S.waist = kf(u, 0, 0, 0.6, 0.2, 0.9, 0.5, 1.9, 0)
S.zm = sc * kf(u, 0, 0, 0.6, 0.1, 0.9, -0.3, 1.9, 0)
end
ATK.spin = function(S, u)
S.yaw = 2 * pi * kf(u, 0, 0, 0.3, 0, 1.0, 1, 2.0, 1)
S.sh1 = kf(u, 0, 0.9, 0.3, 1.5, 1.0, 1.5, 1.6, 0.9) S.sh2 = S.sh1
S.hipR = kf(u, 0, -0.25, 0.5, 0.6, 0.95, 1.5, 1.5, -0.25) S.kneeR = kf(u, 0, -0.2, 0.5, -1.0, 0.95, -0.05, 1.5, -0.2)
S.zm = sc * kf(u, 0, 0, 0.3, 0.2, 1.0, -0.6, 1.8, 0)
end
ATK.flipkick = function(S, u)
S.pitch = 2 * pi * kf(u, 0, 0, 0.35, 0, 1.05, 1, 2, 1)
S.y = sc * kf(u, 0, 0, 0.35, 0, 0.7, 2.4, 1.05, 0.3, 1.4, 0, 2, 0)
S.zm = sc * kf(u, 0, 0, 0.35, 0, 1.05, -1.0, 1.8, 0)
S.hipL = kf(u, 0, 0.3, 0.35, 0.3, 0.7, 1.5, 1.0, 0.6, 1.5, 0.3) S.kneeL = kf(u, 0, -0.5, 0.35, -0.5, 0.7, -2.0, 1.0, -1.0, 1.5, -0.5)
S.hipR = kf(u, 0, -0.25, 0.35, 0.5, 0.7, 1.5, 1.05, 1.6, 1.8, -0.25) S.kneeR = kf(u, 0, -0.2, 0.35, -0.8, 0.7, -2.0, 1.05, -0.05, 1.8, -0.2)
S.sh1 = kf(u, 0, 0.9, 0.5, 2.0, 1.05, 1.0, 2, 0.9) S.sh2 = S.sh1
end
ATK.slam = function(S, u)
S.y = sc * kf(u, 0, 0, 0.3, -0.4, 0.75, 3.0, 1.05, 0, 2, 0)
S.sh1 = kf(u, 0, 0.9, 0.3, 0.9, 0.75, 3.0, 1.05, 0.4, 1.6, 0.9) S.sh2 = S.sh1
S.el1 = kf(u, 0, 1.4, 0.75, 0.2, 1.05, 0.1, 1.6, 1.4) S.el2 = S.el1
S.waist = kf(u, 0, 0, 0.75, 0.4, 1.05, -0.7, 1.8, 0)
S.hipL = kf(u, 0, 0.3, 0.3, 1.0, 0.75, 0.3, 1.05, 0.9, 1.8, 0.3) S.hipR = kf(u, 0, -0.25, 0.3, 0.8, 0.75, -0.2, 1.05, 0.8, 1.8, -0.25)
S.kneeL = kf(u, 0, -0.5, 0.3, -1.4, 0.75, -0.3, 1.05, -1.2, 1.8, -0.5) S.kneeR = kf(u, 0, -0.2, 0.3, -1.3, 0.75, -0.2, 1.05, -1.2, 1.8, -0.2)
S.zm = sc * kf(u, 0, 0, 0.75, -0.3, 1.05, -0.9, 1.8, 0)
end
ATK.chop = function(S, u)
S.sh1 = kf(u, 0, 0.9, 0.7, 2.9, 0.95, 0.3, 1.9, 0.9) S.el1 = kf(u, 0, 1.4, 0.7, 0.05, 0.95, 0.05, 1.9, 1.4)
S.waist = kf(u, 0, 0, 0.7, 0.35, 0.95, -0.6, 1.9, 0)
S.zm = sc * kf(u, 0, 0, 0.7, 0.3, 0.95, -0.7, 1.9, 0)
end
local function DEFP(S, re, u, hitT)
local ud = u - hitT
if re == "dodge" then
local d = sm((u - (hitT - 0.5)) / 1.4)
if d > 0 and d < 1 then
local a = sin(pi * d)
S.pitch = 2 * pi * d
S.y = a * 2.0 * sc
S.zm = a * sc
S.hipL = 0.3 + 1.1 * a S.hipR = -0.25 + 1.5 * a
S.kneeL = -0.5 - 1.3 * a S.kneeR = -0.2 - 1.6 * a
S.sh1 = 0.9 + 0.5 * a S.sh2 = S.sh1
end
return
end
if ud < 0 then return end
local k = sin(pi * math.min(1, ud / 1.4))
if re == "stagger" or re == "sever" then
local m = (re == "sever") and 1.4 or 1
S.zm = sc * 0.9 * k * m S.waist = 0.5 * k S.neck = 0.4 * k
S.sh1 = lerp(0.9, -0.6, k) S.sh2 = S.sh1 S.el1 = 0.3 S.el2 = 0.3
elseif re == "launch" then
local p = math.min(1, ud / 1.8)
S.y = sin(pi * p) * 3.6 * sc
S.pitch = 2 * pi * sm((ud - 0.1) / 1.5)
S.zm = sc * 1.4 * sin(pi * p)
S.hipL = 0.9 S.hipR = 0.5 S.kneeL = -1.2 S.kneeR = -0.8 S.sh1 = 2.2 S.sh2 = 2.2
elseif re == "spinout" then
S.yaw = 2 * pi * sm(ud / 1.4)
S.zm = sc * sin(pi * math.min(1, ud / 1.8))
S.waist = 0.3 * k S.sh1 = 0.2 S.sh2 = 0.2
elseif re == "knockdown" then
local fa = sm(ud / 0.5) * (1 - sm((ud - 1.7) / 1.0))
S.pitch = fa * pi / 2 S.y = -sc * 2.4 * fa S.zm = sc * fa
S.sh1 = 0.3 S.sh2 = 0.3 S.el1 = 0.2 S.el2 = 0.2
elseif re == "crouch" then
S.y = -sc * 0.6 * k
S.hipL = 0.9 S.hipR = 0.7 S.kneeL = -1.4 S.kneeR = -1.2 S.waist = -0.3 * k
end
end
local BEATS = {
{1, "punch", "stagger"}, {2, "punch", "stagger"}, {1, "kick", "spinout"}, {2, "uppercut", "launch"},
{1, "spin", "knockdown"}, {2, "flipkick", "stagger"}, {1, "chop", "sever", {"RArm"}}, {2, "slam", "crouch"},
{1, "punch", "dodge"}, {2, "flipkick", "launch"}, {1, "kick", "spinout"}, {2, "chop", "sever", {"LLeg"}},
{1, "slam", "crouch"}, {2, "spin", "knockdown"}, {1, "punch", "stagger"}, {2, "uppercut", "dodge"},
{1, "chop", "sever", {"LArm", "RLeg"}}, {2, "flipkick", "launch"}, {1, "kick", "spinout"}, {2, "chop", "sever", {"RArm", "LArm"}},
{1, "punch", "stagger"}, {2, "slam", "crouch"}, {1, "spin", "knockdown"}, {2, "uppercut", "launch"},
{1, "flipkick", "stagger"}, {2, "punch", "stagger"}, {1, "slam", "crouch"}, {2, "kick", "spinout"},
{1, "uppercut", "launch"}, {2, "punch", "stagger"},
}
local LIMB = {
RArm = {"RightUpperArm", "RightLowerArm", "RightHand", "RightShoulder"},
LArm = {"LeftUpperArm", "LeftLowerArm", "LeftHand", "LeftShoulder"},
RLeg = {"RightUpperLeg", "RightLowerLeg", "RightFoot", "RightHip"},
LLeg = {"LeftUpperLeg", "LeftLowerLeg", "LeftFoot", "LeftHip"},
}
local limbHolder = Instance.new("Model")
limbHolder.Name = "Limbs"
limbHolder.Parent = fold
local function sever(F, key, tnow)
local L = LIMB[key]
if not L or not F.rig or (F.cut and F.cut[key]) then return end
local mot = F.J[L[4]]
if not mot or not mot.Part0 or not mot.Part1 then return end
F.cut = F.cut or {}
local pos = (mot.Part0.CFrame * mot.C0).Position
mot.Enabled = false
local parts = {}
for i = 1, 3 do
local p = F.m:FindFirstChild(L[i], true)
if p and p:IsA("BasePart") then
p.Parent = limbHolder
p.CanCollide = true
p.Anchored = false
parts[#parts + 1] = p
end
end
local dir = pos - F.m:GetPivot().Position
dir = V3(dir.X, 0, dir.Z)
dir = (dir.Magnitude > 0.1) and dir.Unit or V3(0, 0, 1)
if parts[1] then
pcall(function()
parts[1].AssemblyLinearVelocity = dir * sc * 5 + V3(0, sc * 6, 0)
parts[1].AssemblyAngularVelocity = V3(rnd() * 4 - 2, rnd() * 4 - 2, rnd() * 4 - 2)
end)
end
F.cut[key] = {t = tnow, mot = mot, parts = parts}
burst(fold, pos, Color3.fromRGB(150, 0, 5), sc * 1.3, Color3.fromRGB(230, 25, 25))
end
local function regrow(F, key)
local c = F.cut and F.cut[key]
if not c then return end
F.cut[key] = nil
pcall(function()
for _, p in ipairs(c.parts) do
p.AssemblyLinearVelocity = V3(0, 0, 0) p.AssemblyAngularVelocity = V3(0, 0, 0)
p.CanCollide = false p.Parent = F.m
end
local m = c.mot
m.Part1.CFrame = m.Part0.CFrame * m.C0 * m.Transform * m.C1:Inverse()
m.Enabled = true
end)
pcall(function() burst(fold, (c.mot.Part0.CFrame * c.mot.C0).Position, Color3.fromRGB(255, 80, 80), sc * 0.8) end)
end
local shoutBB, shoutTL
local lastCycle, hit, lastStep = -1, false, 0
local t0 = os.clock()
local acc = 0
local last = t0
local simT = 0
ABU.conn = RunService.Heartbeat:Connect(function(dtr)
local now = os.clock()
simT = simT + dtr * (ABU.spd or 1)
local t = simT
if now - t0 > 1800 or t > TEND then abuStop() return end
acc = acc + (now - last)
last = now
if acc >= 1 / 30 then
local camp = camFocus or mid
for i = 1, RN do
local p = rpos[i]
local ny = p.Y - 130 * RS * acc
if ny < gy - 10 or math.abs(p.X - camp.X) > 115 * RS or math.abs(p.Z - camp.Z) > 115 * RS then
p = V3(camp.X + (rnd() - 0.5) * 220 * RS, gy + (70 + rnd() * 50) * RS, camp.Z + (rnd() - 0.5) * 220 * RS)
else
p = V3(p.X, ny, p.Z)
end
rpos[i] = p
rcf[i] = CF(p)
end
workspace:BulkMoveTo(rp, rcf, Enum.BulkMoveMode.FireCFrameChanged)
acc = 0
end
-- الدنيا تتحول حمرا + مطر دم
local kr = sm((t - TRED0) / (TRED1 - TRED0))
pcall(setRed, kr)
local nvis = math.floor(RN * kr)
if nvis ~= lastN then
lastN = nvis
for i = 1, RN do rp[i].Transparency = (i <= nvis) and 0.2 or 1 end
end
if t >= TRED1 then once("th", function() flashv = 0.9 shake = scale * 0.015 end) end
if flashv > 0.01 then cc.Brightness = flashv flashv = flashv * 0.88 elseif cc.Brightness ~= 0 then cc.Brightness = 0 end
-- القتال (30 جولة × 4 ثواني = دقيقتين)
if t < TF then
for _, s in ipairs(SPEC) do
if t >= s[1] then once("sp" .. s[1], function() pcall(FXS[s[2]], s) end) end
end
end
local bi = math.min(NB, math.floor(t / BT) + 1)
local bt = BEATS[bi]
local bu = t - (bi - 1) * BT
if t < TF and bu >= HIT[bt[2]] and bt[3] ~= "dodge" then
once("h" .. bi, function()
local def = fs[3 - bt[1]]
local hp = def.m:GetPivot().Position + V3(0, sc * 0.8, 0)
burst(fold, hp, Color3.fromRGB(190, 10, 15), sc, Color3.fromRGB(255, 60, 40))
ring(fold, V3(mid.X, gy + 1, mid.Z), sc)
shake = sc * 0.008
if bt[2] == "slam" then shake = sc * 0.02 ring(fold, V3(mid.X, gy + 1, mid.Z), sc * 1.4) end
if bt[4] then for _, k in ipairs(bt[4]) do sever(def, k, t) end end
end)
end
for _, F in ipairs(fs) do
if F.cut then for key, c in pairs(F.cut) do if t - c.t > 7 then regrow(F, key) end end end
end
if t >= TIMP then
once("imp", function()
burst(fold, V3(swordXf, gy + scale * 4, pB.Z), Color3.fromRGB(255, 30, 30), scale * 1.6)
ring(fold, V3(swordXf, gy + 1, pB.Z), scale * 1.5)
shake = scale * 0.03 flashv = 0.9
end)
end
if t >= TFALLS then once("sf", function() for _, e in ipairs(sw) do e.p.Transparency = 0 end flashv = 0.6 end) end
-- الفايترات
local fA = {}
for idx, F in ipairs(fs) do
local isA = (idx == 1)
local yaw, bob, zmove, lat, ydrop, pitch = 0, sin(t * 3 + idx) * scale * 0.03, 0, 0, 0, 0
if t < TF then
local S = pose0(t)
if idx == bt[1] then
ATK[bt[2]](S, bu, (bi % 4 == 3))
else
DEFP(S, bt[3], bu, HIT[bt[2]])
end
guard(F, S.sh1, S.el1, S.sh2, S.el2)
setJ(F, "LeftHip", ang(S.hipL, 0, -0.12)) setJ(F, "RightHip", ang(S.hipR, 0, 0.12))
setJ(F, "LeftKnee", ang(S.kneeL)) setJ(F, "RightKnee", ang(S.kneeR))
setJ(F, "Waist", ang(S.waist)) setJ(F, "Neck", ang(S.neck))
zmove, ydrop, pitch, yaw, lat = S.zm, S.y, S.pitch, S.yaw, S.lat
elseif isA then
-- ====== انا (الخاسر) ======
local fa = (t < TRISE0) and math.min(1, (t - TF) / 2.2) or (1 - math.min(1, (t - TRISE0) / 2.2))
if fa > 0.001 then
limp(F)
pitch = fa * pi / 2
ydrop = -scale * 2.4 * fa
zmove = scale * fa
else
local dA = 0
if t >= TWK0 then dA = math.min(Dw, (t - TWK0) * WSP) end
if t >= TAWAY then dA = Dw + (t - TAWAY) * WSP end
zmove = -dA
if t < TWK0 then
local pt = math.min(1, (t - TPOINT) / 0.7)
guard(F, lerp(0.9, 2.9, pt), lerp(1.4, 0.05, pt), lerp(0.9, 0.4, pt), 0.3)
stance(F)
setJ(F, "Waist", ang(-0.08 * pt)) setJ(F, "Neck", ang(-0.3 * pt))
elseif t < TGRAB then
local rr = sm((t - TREACH) / 0.9)
walk(F, t * 2.2, 1 - rr)
if rr > 0 then guard(F, 1.5 * rr, lerp(0.3, 0.15, rr), 0.9 * rr, 0.3) end
bob = math.abs(sin(t * 2.2)) * scale * 0.12 * (1 - rr)
elseif t < TPULL then
local up = sm((t - TGRAB) / (TPULL - TGRAB))
guard(F, lerp(1.5, 2.7, up), lerp(0.15, 0.3, up), lerp(0.9, 2.7, up), 0.3)
stance(F)
setJ(F, "Waist", ang(-0.1 * up)) setJ(F, "Neck", ang(-0.2 * up))
elseif t < TAWAY then
guard(F, 2.7, 0.3, 2.7, 0.3)
stance(F)
setJ(F, "Waist", ang(-0.12)) setJ(F, "Neck", ang(-0.2))
else
walk(F, t * 2.2, 1)
guard(F, 2.7, 0.3, 2.6, 0.3)
setJ(F, "Waist", ang(-0.08))
bob = math.abs(sin(t * 2.2)) * scale * 0.12
end
end
else
-- ====== العدو ======
local dB = (math.min(t, TKSTOP) - TWALK) * scale * 0.75
if dB < 0 then dB = 0 end
if t >= TTURN then yaw = pi * math.min(1, (t - TTURN) / 1.5) end
if t >= TKTURN then yaw = pi * (1 - math.min(1, (t - TKTURN) / 0.6)) end
zmove = dB
if t < TWALK then
guard(F, 0.9, 1.4, 0.9, 1.4) stance(F)
setJ(F, "Waist", ang(0))
elseif t < TKSTOP then
walk(F, t * 2.0, 1)
bob = math.abs(sin(t * 2.0)) * scale * 0.12
elseif t < TKTURN then
guard(F, 0.9, 1.4, 0.9, 1.4) stance(F)
setJ(F, "Waist", ang(0))
elseif t < TIMP then
local k = sm((t - TKTURN) / 0.5)
guard(F, lerp(0.9, 2.3, k), 0.7, lerp(0.9, 2.1, k), 0.6)
stance(F)
setJ(F, "Waist", ang(-0.28 * k)) setJ(F, "Neck", ang(0.2 * k))
lat = sin(t * 38) * scale * 0.02 * k
else
local s2 = sm((t - TIMP) / 0.8)
guard(F, lerp(2.3, 0.3, s2), 0.2, lerp(2.1, 0.3, s2), 0.2)
setJ(F, "Waist", ang(0.3 + 0.2 * s2)) setJ(F, "Neck", ang(0.5))
local fb = sm((t - TKFALL) / 2.0)
pitch = fb * pi / 2
ydrop = -scale * 2.4 * fb
zmove = dB + scale * fb
end
end
pcall(function() F.m:PivotTo(F.base * CF(lat, bob + ydrop, zmove) * ANG(0, yaw, 0) * ANG(pitch, 0, 0)) end)
end
-- السيف
if t >= TFALLS then
local cf
if t < TIMP then
local e = (t - TFALLS) / (TIMP - TFALLS)
cf = CF(swordXf, lerp(gy + 36 * scale, gy + 4.2 * scale, e * e), pB.Z) * ANG(0, 0, pi)
else
cf = swStuck
if t >= TGRAB then
local kk = sm((t - TGRAB) / (TPULL - TGRAB))
local held = CF(handOf(fs[1])) * ANG(0, 0, -0.52) * CF(0, 1.5 * scale, 0)
cf = swStuck:Lerp(held, kk)
end
end
swSet(cf)
end
-- الله اكبر
if t >= TSHOUT then
once("sh", function()
local hpos = handOf(fs[1])
burst(fold, hpos + V3(0, scale * 3, 0), Color3.fromRGB(255, 215, 0), scale * 2)
ring(fold, V3(hpos.X, gy + 1, pB.Z), scale * 2)
task.delay(0.25, function() pcall(function() ring(fold, V3(hpos.X, gy + 1, pB.Z), scale * 2.4) end) end)
shake = scale * 0.035 flashv = 1

end)
if shoutBB then
local k2 = t - TSHOUT
local f2 = 1 + 0.6 * math.max(0, 1 - k2 / 0.25)
shoutBB.Size = UDim2.fromOffset(560 * f2, 150 * f2)
if k2 > 7 then shoutTL.TextTransparency = math.min(1, (k2 - 7) / 1.5) shoutTL.TextStrokeTransparency = shoutTL.TextTransparency end
end
end
-- كاميرا سينمائية
do
local pa = fs[1].m:GetPivot().Position
local pb = fs[2].m:GetPivot().Position
local fcs = (pa + pb) / 2 + V3(0, scale * 2.4, 0)
local dist = math.max(scale * 10, (pa - pb).Magnitude * 0.8)
if t >= TSHOUT then
local kk = sm((t - TSHOUT) / 1.5)
fcs = fcs:Lerp(pa + V3(scale * 2.5, scale * 3.2, 0), kk)
dist = lerp(dist, scale * 9.5, kk)
end
local al = 1 - math.exp(-dtr * 3)
camFocus = camFocus and camFocus:Lerp(fcs, al) or fcs
camDist = camDist and (camDist + (dist - camDist) * al) or dist
local a2 = 0.35 + sin(t * 0.12) * 0.25
camCF = CF(camFocus + V3(sin(a2) * camDist * 0.35, scale * 1.2, math.cos(a2) * camDist), camFocus)
spLbl.Text = "⏱ x" .. string.format("%.2g", ABU.spd or 1)
local cpos = camCF and camCF.Position or (cam and cam.CFrame.Position) or mid
rainP.CFrame = CF(cpos.X, cpos.Y + 280, cpos.Z)
pe.Rate = 1500 * kr
end
-- خطوات الهيبه
local walkingNow = (t >= TWALK and t < TKSTOP) or (t >= TWK0 and t < TREACH) or (t >= TAWAY)
if walkingNow and t - lastStep > 0.95 then
lastStep = t
shake = math.max(shake, scale * 0.004)
end
end)
end
function api.setSpeed(v) ABU.spd = math.max(0.1, math.min(8, tonumber(v) or 1)) end
function api.abuse(kind, uid, cname, seq, sk, ex)
if ABU.seq == seq then return end
ABU.seq = seq
abuStop()
if kind == 0 then return end
if kind == 5 then
local fold5 = Instance.new("Folder")
fold5.Name = "MCAbuse"
fold5.Parent = workspace
ABU.fold = fold5
local cc5 = Instance.new("ColorCorrectionEffect")
cc5.Parent = Lighting
ABU.cc = cc5
local SKY0 = {Color3.fromRGB(255, 70, 70), Color3.fromRGB(90, 140, 255), Color3.fromRGB(190, 110, 255), Color3.fromRGB(255, 130, 210), Color3.fromRGB(110, 235, 130), Color3.fromRGB(255, 215, 90), Color3.fromRGB(60, 60, 90)}
startFight(fold5, cc5, SKY0[sk or 0], {c = cname or "", c2 = (ex and ex.c2) or "", z = ex and ex.z, sp = ex and ex.sp})
return
end
if kind == 6 or kind == 7 then
local tp6 = Players:GetPlayerByUserId(uid)
local dv6 = Players:GetPlayerByUserId(tonumber(cname) or 0)
local tch6, dch6 = tp6 and tp6.Character, dv6 and dv6.Character
if not (tch6 and dch6) then return end
if tp6 == LP then
if not KILL.allow then return end
elseif not (ctx.isUser and ctx.isUser(uid)) then
return
end
local trhp = tch6:FindFirstChild("HumanoidRootPart")
local dhd = dch6:FindFirstChild("RightHand") or dch6:FindFirstChild("Right Arm") or dch6:FindFirstChild("HumanoidRootPart")
local dh = dch6:FindFirstChild("Head") or dhd
if not (trhp and dhd and dh) then return end
local fold6 = Instance.new("Folder")
fold6.Name = "MCAbuse"
fold6.Parent = workspace
ABU.fold = fold6
local saved = {}
local function hideP(p)
if p:IsA("BasePart") then
saved[#saved + 1] = {p, p.Transparency}
p.Transparency = 1
elseif p:IsA("Decal") or p:IsA("Texture") then
saved[#saved + 1] = {p, p.Transparency}
p.Transparency = 1
end
end
local function hideAll()
for _, d in ipairs(tch6:GetDescendants()) do hideP(d) end
end
ABU.restore = function()
for _, it in ipairs(saved) do pcall(function() it[1].Transparency = it[2] end) end
saved = {}
end
local function mk(sz, col, shape, neon, tr)
local p = Instance.new("Part")
p.Size = sz p.Color = col p.Anchored = true p.CanCollide = false p.CanTouch = false p.CanQuery = false p.CastShadow = false
p.Material = neon and Enum.Material.Neon or Enum.Material.SmoothPlastic
if shape then p.Shape = shape end
if tr then p.Transparency = tr end
p.Parent = fold6
return p
end
local BLOOD = Color3.fromRGB(150, 12, 12)
local t0 = os.clock()
local function alive() return tch6.Parent and dch6.Parent and trhp.Parent and dhd.Parent end

if kind == 6 then
-- مسك + فصل الراس + الحبل الشوكي + اكل اليد (كرتوني ودم خفيف)
local th = tch6:FindFirstChild("Head")
local tt = tch6:FindFirstChild("UpperTorso") or tch6:FindFirstChild("Torso") or trhp
local trh = tch6:FindFirstChild("RightHand") or tch6:FindFirstChild("Right Arm")
if not (th and trh) then return end
local function cl(src)
local c = src:Clone()
for _, ch in ipairs(c:GetChildren()) do
if not (ch:IsA("Decal") or ch:IsA("SpecialMesh") or ch:IsA("MeshPart") or ch:IsA("Texture")) then pcall(function() ch:Destroy() end) end
end
c.Anchored = true c.CanCollide = false c.CanTouch = false c.CanQuery = false
c.Parent = fold6
return c
end
local fh = cl(th)
local fhand = cl(trh)
local hsz = trh.Size
fhand.Parent = nil
local hstart = th.Position
hideAll()
local rig = {}
local dropv = {}
local N = 9
local bead = {}
for i = 1, N do
bead[i] = (i % 2 == 0) and mk(V3(0.34, 0.34, 0.34), Color3.fromRGB(240, 228, 200), Enum.PartType.Ball) or mk(V3(0.6, 0.26, 0.4), Color3.fromRGB(225, 212, 185))
end
local stumpP = mk(V3(0.25, 0.9, 0.9), BLOOD, Enum.PartType.Cylinder)
local function drip(pos, up)
local p = mk(V3(0.2, 0.2, 0.2), BLOOD, Enum.PartType.Ball)
p.Position = pos
dropv[#dropv + 1] = {p = p, v = V3((rnd() - 0.5) * 3, up * (0.5 + rnd()), (rnd() - 0.5) * 3), t = os.clock()}
end
local ground = trhp.Position.Y - 2.9
local lastDrip, hand0, handHidden = 0, nil, false
local once6 = {}
local function onc(k, f) if not once6[k] then once6[k] = true f() end end
ABU.conn = RunService.Heartbeat:Connect(function(dt)
if not alive() then abuStop() return end
local t = os.clock() - t0
for i = #dropv, 1, -1 do
local d = dropv[i]
d.v = d.v + V3(0, -45 * dt, 0)
d.p.Position = d.p.Position + d.v * dt
if os.clock() - d.t > 0.8 then d.p:Destroy() table.remove(dropv, i) end
end
local stump = tt.Position + V3(0, tt.Size.Y / 2, 0)
stumpP.CFrame = CF(stump) * ANG(0, 0, pi / 2)
local hold = dhd.Position + V3(0, 1.4, 0)
local hp
if t < 1.4 then
local u = t / 1.4
hp = hstart:Lerp(hold, u) + V3(0, sin(u * pi) * 4, 0)
fh.CFrame = CF(hp) * ANG(u * 9, u * 6, 0)
elseif t < 5.5 then
hp = hold + V3(sin(t * 20) * 0.03, 0, 0)
fh.CFrame = CF(hp) * ANG(0, t * 1.5, 0)
else
local k = t - 5.5
hp = V3(hold.X, math.max(ground + 0.7, hold.Y - 0.5 * 45 * k * k), hold.Z)
fh.CFrame = CF(hp) * ANG(k * 4, t, 0)
end
onc("b0", function() burst(fold6, stump, BLOOD, 5) end)
onc("b1", function() burst(fold6, stump + V3(0, 0.5, 0), BLOOD, 4, Color3.fromRGB(240, 228, 200)) end)
if t < 4.8 and t - lastDrip > 0.09 then
lastDrip = t
drip(stump, 6)
if t > 1.4 and t < 4.8 then drip(hp - V3(0, 0.5 + N * 0.5, 0), 0) end
end
local H = hp - V3(0, 0.8, 0)
local bl = math.clamp((t - 2.2) / 0.6, 0, 1)
for i = 1, N do
local f = i / N
local stretched = H:Lerp(stump, f) - V3(0, sin(f * pi) * 1.2, 0)
local hang = H + V3(sin(t * 3 + i * 0.6) * 0.25 * f * 2, -i * 0.5, cos(t * 2.4 + i * 0.5) * 0.2 * f * 2)
if hang.Y < ground + 0.18 then hang = V3(hang.X + (i - 4) * 0.12, ground + 0.18, hang.Z) end
local p = stretched:Lerp(hang, bl)
bead[i].CFrame = CF(p) * ANG(0, f * 2, f)
end
if t > 6.2 and not handHidden then
handHidden = true
hand0 = trh.Position
hideP(trh)
fhand.Parent = fold6
burst(fold6, hand0, BLOOD, 4)
end
local M = dh.Position + dh.CFrame.LookVector * 0.9
if t >= 6.2 and t < 7.6 then
local u = (t - 6.2) / 1.4
local p = hand0:Lerp(M, u) + V3(0, sin(u * pi) * 3, 0)
fhand.CFrame = CF(p) * ANG(u * 12, 0, u * 7)
elseif t >= 7.6 and t < 9.6 then
local bt = {7.9, 8.4, 8.9, 9.4}
local sc = 1
for i, b in ipairs(bt) do
if t >= b then
onc("bite" .. i, function() burst(fold6, M, BLOOD, 3) end)
sc = 1 - i * 0.25
end
end
fhand.Size = hsz * math.max(0.02, sc)
fhand.CFrame = CF(M + V3((rnd() - 0.5) * 0.15, (rnd() - 0.5) * 0.15, 0)) * ANG(0, 0, t * 5)
elseif t >= 9.6 then
fhand.Parent = nil
end
if t > 9.5 then fh.Parent = nil for i = 1, N do bead[i].Parent = nil end end
if t > 11 then abuStop() end
end)
return
end

-- الكيان المشوّش (Glitching Entity)
local C = trhp.Position
local ent = nil
local cubes = {}
local palG = {Color3.fromRGB(255, 40, 200), Color3.fromRGB(40, 240, 255), Color3.fromRGB(70, 200, 170), Color3.fromRGB(230, 40, 60), Color3.fromRGB(150, 60, 255)}
local origs = {}
for _, d in ipairs(tch6:GetDescendants()) do
if d:IsA("BasePart") and d ~= trhp and d.Transparency < 0.9 and #origs < 24 then
origs[#origs + 1] = {cf = d.CFrame, sz = d.Size}
end
end
local beam = mk(V3(0.6, 0.6, 1), Color3.fromRGB(255, 30, 220), nil, true)
local core = mk(V3(0.7, 0.7, 0.7), Color3.fromRGB(255, 255, 255), Enum.PartType.Ball, true)
core.Parent = nil
-- كيان
local headE = mk(V3(2.4, 2.4, 2.4), Color3.fromRGB(12, 10, 16))
local eye = mk(V3(1.1, 0.35, 0.2), Color3.fromRGB(255, 30, 220), nil, true)
local limbs = {}
for l = 1, 4 do
local beads = {}
for j = 1, 8 do beads[j] = mk(V3(0.55, 0.55, 0.55), (j % 2 == 0) and Color3.fromRGB(170, 70, 255) or Color3.fromRGB(70, 90, 255), Enum.PartType.Ball, true) end
limbs[l] = {ang = (l - 1) * pi / 2 + 0.6, b = beads}
end
headE.Parent = nil eye.Parent = nil
for _, l in ipairs(limbs) do for _, b in ipairs(l.b) do b.Parent = nil end end
-- قفص
local cc = {}
for i = 0, 7 do cc[i] = V3((i % 2 == 0) and -1 or 1, (math.floor(i / 2) % 2 == 0) and -1 or 1, (math.floor(i / 4) % 2 == 0) and -1 or 1) end
local edges = {}
for i = 0, 7 do
for j = i + 1, 7 do
local x = bit32.bxor(i, j)
if x == 1 or x == 2 or x == 4 then
edges[#edges + 1] = {a = cc[i], b = cc[j], p = mk(V3(0.35, 0.35, 1), (#edges % 5 == 0) and Color3.fromRGB(60, 240, 255) or Color3.fromRGB(140, 60, 255), nil, true)}
end
end
end
local dots = {}
for i = 0, 7 do dots[i] = mk(V3(0.9, 0.9, 0.9), Color3.fromRGB(60, 240, 255), Enum.PartType.Ball, true) end
local panels = {}
for i = 1, 11 do
panels[i] = {p = mk(V3(1, 0.05, 1), Color3.fromRGB(150, 100, 255), nil, true, 0.65), off = V3((rnd() - 0.5) * 1.3, (rnd() - 0.5) * 1.3, (rnd() - 0.5) * 1.3), r = V3(rnd() * 3, rnd() * 3, rnd() * 3)}
end
local function showCage(v)
for _, e in ipairs(edges) do e.p.Parent = v and fold6 or nil end
for i = 0, 7 do dots[i].Parent = v and fold6 or nil end
for _, q in ipairs(panels) do q.p.Parent = v and fold6 or nil end
end
showCage(false)
local nextCol, hid = 0, false
local flashed = {}
local function onc(k, f) if not flashed[k] then flashed[k] = true f() end end
ABU.conn = RunService.Heartbeat:Connect(function(dt)
if not (tch6.Parent and dch6.Parent and dhd.Parent) then abuStop() return end
local t = os.clock() - t0
-- شعاع
if t < 1.1 then
local A = dhd.Position
local len = (C - A).Magnitude * math.min(1, t / 0.35)
beam.Parent = fold6
beam.Size = V3(0.5 + sin(t * 60) * 0.2, 0.5, len)
beam.CFrame = CF(A, C) * CF(0, 0, -len / 2)
else
beam.Parent = nil
end
if t >= 0.9 then
onc("hit", function() hideAll() burst(fold6, C, Color3.fromRGB(255, 40, 220), 8, Color3.fromRGB(40, 240, 255)) end)
end
-- تشويش الجسم
if t >= 0.9 and t < 2.7 then
if #cubes == 0 then for i, o in ipairs(origs) do cubes[i] = mk(o.sz, palG[1], nil, true) end end
local e = math.clamp((t - 0.9) / 1.8, 0, 1) ^ 2
local reroll = t > nextCol
if reroll then nextCol = t + 0.06 end
for i, o in ipairs(origs) do
local c = cubes[i]
local jit = V3(rnd() - 0.5, rnd() - 0.5, rnd() - 0.5) * (0.4 + 1.6 * (1 - e))
c.CFrame = CF(o.cf.Position:Lerp(C, e) + jit) * (o.cf - o.cf.Position) * ANG(rnd() * 0.5, rnd() * 0.5, 0)
c.Size = o.sz * (1 - 0.93 * e)
if reroll then c.Color = palG[rnd(1, #palG)] end
end
elseif t >= 2.7 and #cubes > 0 then
for _, c in ipairs(cubes) do c:Destroy() end
cubes = {}
end
if t >= 2.7 and t < 6.2 then
core.Parent = fold6
core.Size = V3(1, 1, 1) * (0.5 + 0.3 * sin(t * 25))
core.CFrame = CF(C)
else
core.Parent = nil
end
-- الكيان
local H = C + V3(0, 6.5 + sin(t * 2) * 0.5, 0)
if t >= 2.7 and t < 9.6 then
local s = math.clamp((t - 2.7) / 0.5, 0, 1)
headE.Parent = fold6 eye.Parent = fold6
headE.Size = V3(2.4, 2.4, 2.4) * s
headE.CFrame = CF(H) * ANG(t * 0.7, t * 1.1, t * 0.4)
eye.Size = V3(1.1, 0.35, 0.2) * s
eye.CFrame = headE.CFrame * CF(0, 0.2, -1.25 * s)
for _, l in ipairs(limbs) do
for j, b in ipairs(l.b) do
b.Parent = fold6
local f = j / 8
local a = l.ang + sin(t * 2 + j * 0.3) * 0.2
local r = f * 7 * s
local y = sin(f * pi * 0.85) * 4 - f * 2.5
b.Size = V3(0.55, 0.55, 0.55) * s
b.CFrame = CF(H + V3(cos(a) * r, y + sin(t * 4 + j) * 0.3, sin(a) * r))
end
end
else
headE.Parent = nil eye.Parent = nil
for _, l in ipairs(limbs) do for _, b in ipairs(l.b) do b.Parent = nil end end
end
-- القفص
if t >= 6.0 and t < 10.5 then
showCage(true)
local grow = math.clamp((t - 6.0) / 0.8, 0, 1)
local col = math.clamp((t - 9.4) / 0.9, 0, 1)
local s = 7.5 * grow * (1 - col ^ 2)
local tilt = math.clamp((t - 8) / 1.2, 0, 1) * 0.5
local RC = CF(C + V3(0, 3, 0)) * ANG(0, t * 0.6, 0) * ANG(tilt, 0, tilt * 0.7)
local white = Color3.fromRGB(255, 255, 255)
for _, e in ipairs(edges) do
local A, B = RC:PointToWorldSpace(e.a * s), RC:PointToWorldSpace(e.b * s)
local L = math.max(0.2, (B - A).Magnitude)
e.p.Size = V3(0.35, 0.35, L)
e.p.CFrame = CF((A + B) / 2, B)
if col > 0 then e.p.Color = white end
end
for i = 0, 7 do
dots[i].Size = V3(1, 1, 1) * math.max(0.1, 0.9 * (1 - col))
dots[i].CFrame = CF(RC:PointToWorldSpace(cc[i] * s))
end
for _, q in ipairs(panels) do
q.p.Size = V3(0.55 * s, 0.05, 0.45 * s)
q.p.CFrame = RC * CF(q.off * s * 0.6) * ANG(q.r.X + t * 0.3, q.r.Y, q.r.Z)
end
onc("end", function() end)
elseif t >= 10.5 then
showCage(false)
onc("flash", function() burst(fold6, C + V3(0, 3, 0), Color3.fromRGB(255, 255, 255), 10, Color3.fromRGB(255, 40, 220)) end)
end
if t > 11.3 then abuStop() end
end)
return
end
local tp = Players:GetPlayerByUserId(uid)
local tch = tp and tp.Character
local thrp = tch and tch:FindFirstChild("HumanoidRootPart")
if not thrp then return end
local center = thrp.Position
local look = thrp.CFrame.LookVector
local gy = center.Y - 3
local fold = Instance.new("Folder")
fold.Name = "MCAbuse"
fold.Parent = workspace
ABU.fold = fold
local cc = Instance.new("ColorCorrectionEffect")
cc.Parent = Lighting
ABU.cc = cc
local bl = Instance.new("BloomEffect")
bl.Intensity = 1.3 bl.Size = 40 bl.Threshold = 0.85
bl.Parent = Lighting
ABU.bl = bl
local gm, gbase, gstaff, gorb, gcenter
if kind == 2 or kind == 4 then
local gpos = V3(center.X, gy, center.Z) + V3(look.X, 0, look.Z).Unit * 80
local nm = (cname ~= "" and cname) or (tp and tp.Name) or ""
gm, gbase, gstaff, gorb = giant(fold, nm, gpos, center)
ABU.gm = nil
gcenter = gpos + V3(0, 30, 0)
end
local SKY = {Color3.fromRGB(255, 70, 70), Color3.fromRGB(90, 140, 255), Color3.fromRGB(190, 110, 255), Color3.fromRGB(255, 130, 210), Color3.fromRGB(110, 235, 130), Color3.fromRGB(255, 215, 90), Color3.fromRGB(60, 60, 90)}
local skyCol = SKY[sk or 0]
local R = 90
local N = 1000
local parts, cfs = {}, {}
local O = {}
local pal = {Color3.fromRGB(255, 60, 180), Color3.fromRGB(60, 200, 255), Color3.fromRGB(255, 220, 40), Color3.fromRGB(120, 255, 90), Color3.fromRGB(190, 90, 255), Color3.fromRGB(255, 120, 30), Color3.fromRGB(255, 40, 40)}
for i = 1, N do
local p = Instance.new("Part")
local big = (kind == 3) and (2 + rnd() * 3.5) or (0.8 + rnd() * 2.2)
p.Size = V3(big, big, big)
if rnd() < 0.5 then p.Shape = Enum.PartType.Ball end
p.Anchored = true p.CanCollide = false p.CanTouch = false p.CanQuery = false p.CastShadow = false
p.Material = Enum.Material.Neon
p.Color = (kind == 4) and Color3.fromRGB(200 + rnd(0, 55), rnd(0, 90), rnd(0, 90)) or pal[rnd(1, #pal)]
p.Parent = fold
parts[i] = p
cfs[i] = p.CFrame
O[i] = {a = rnd() * 6.28, r = 10 + rnd() * R, h = rnd() * 80, w = (rnd() - 0.5) * 2.4, v = 14 + rnd() * 26}
end
local nb = (kind == 1) and 16 or ((kind == 4) and 14 or 8)
local beams = {}
local L = 700
for i = 1, nb do
local b = Instance.new("Part")
b.Size = V3(1.6, 1.6, L)
b.Anchored = true b.CanCollide = false b.CanTouch = false b.CanQuery = false b.CastShadow = false
b.Material = Enum.Material.Neon
b.Transparency = 0.25
b.Parent = fold
beams[i] = b
end
local bpart = {}
for _, b in ipairs(beams) do bpart[#bpart + 1] = b end
local t0 = os.clock()
local acc = 0
local last = t0
ABU.conn = RunService.Heartbeat:Connect(function()
local now = os.clock()
local dt = now - last
last = now
acc = acc + dt
if acc < 1 / 30 then return end
local step = acc
acc = 0
local t = now - t0
if t > 35 then abuStop() return end
local fade = math.min(1, (35 - t) / 3)
-- الوان وسما
if kind == 1 then cc.TintColor = hsv(t * 0.15) cc.Saturation = 0.6 cc.Contrast = 0.2
elseif kind == 2 then cc.TintColor = Color3.fromRGB(255, 190, 255) cc.Saturation = 0.3 cc.Contrast = 0.1
elseif kind == 3 then cc.TintColor = Color3.fromRGB(255, 200, 150) cc.Saturation = 0.3 cc.Contrast = 0.15
else cc.TintColor = Color3.fromRGB(255, 80 + sin(t * 3) * 30, 80) cc.Saturation = 0.5 cc.Contrast = 0.3 end
if skyCol then cc.TintColor = skyCol if sk == 7 then cc.Brightness = -0.35 * fade cc.Saturation = 0 end else cc.Brightness = -0.1 * fade end
-- الاغراض
local cx, cy, cz
if gcenter and (kind == 2 or kind == 4) then cx, cy, cz = gcenter.X, gy, gcenter.Z else cx, cy, cz = center.X, gy, center.Z end
for i = 1, N do
local o = O[i]
local x, y, z
if kind == 2 then
o.a = o.a + o.w * step * 0.8
local rr = 25 + (i % 10) * 6
x = cx + cos(o.a) * rr
z = cz + sin(o.a) * rr
y = cy + 8 + (i % 7) * 9 + sin(t * 1.5 + i) * 3
elseif kind == 4 then
o.a = o.a + (1.2 + o.w * 0.4) * step
o.h = o.h + o.v * 0.6 * step
if o.h > 110 then o.h = 0 end
local rr = (o.r * 0.9) * (1 - o.h / 150) + 6
x = cx + cos(o.a) * rr
z = cz + sin(o.a) * rr
y = cy + o.h
else
o.h = o.h - o.v * step * (kind == 3 and 1.6 or 0.7)
if o.h < 0 then o.h = 75 + rnd() * 30 end
o.a = o.a + o.w * step * 0.3
x = cx + cos(o.a) * o.r
z = cz + sin(o.a) * o.r
y = cy + o.h
end
cfs[i] = CF(x, y, z) * ANG(t * 2 + i, t * 1.3, 0)
end
workspace:BulkMoveTo(parts, cfs, Enum.BulkMoveMode.FireCFrameChanged)
-- الليزر
for i, b in ipairs(beams) do
local ang = t * (0.5 + (i % 3) * 0.15) * ((i % 2 == 0) and 1 or -1) + i * 6.283 / nb
local el = 0.35 + 0.5 * math.abs(sin(t * 0.7 + i))
local dir = V3(cos(ang) * math.cos(el), math.sin(el), sin(ang) * math.cos(el))
local base = V3(cx + cos(i) * 20, cy, cz + sin(i) * 20)
b.CFrame = CF(base, base + dir) * CF(0, 0, -L / 2)
b.Color = (kind == 4) and Color3.fromHSV(((i % 3) * 0.12 + 0.95 + sin(t) * 0.02) % 1, 1, 1) or hsv(t * 0.2 + i / nb)
b.Transparency = 0.25 + (1 - fade) * 0.75
end
-- العملاق
if gm and gbase then
local sway = gbase * CF(0, sin(t * 1.6) * 1.2, 0) * ANG(0, sin(t * 0.7) * 0.35, 0)
pcall(function() gm:PivotTo(sway) end)
local rh = gm:FindFirstChild("RightHand") or gm:FindFirstChild("RA")
if rh then
local hp = rh.Position
gstaff.CFrame = CF(hp + V3(0, 18, -4))
gorb.CFrame = CF(hp + V3(0, 56, -4))
end
gorb.Color = hsv(t * 0.3)
end
end)
end
end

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
