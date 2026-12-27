-- ميثم: مؤثرات ووحوش (وحدة تنحمّل من GitHub)
return function(ctx)
local LP, Players, RunService, corner = ctx.LP, ctx.Players, ctx.RunService, ctx.corner
local WHITE, BLACK, GOLD = Color3.fromRGB(255, 255, 255), Color3.fromRGB(0, 0, 0), Color3.fromRGB(255, 215, 0)
local V3, CF, ANG = Vector3.new, CFrame.new, CFrame.Angles
local sin, cos, pi, abs, rnd = math.sin, math.cos, math.pi, math.abs, math.random
local api = {}
local S = {}       -- uid -> {fx = {P=true..}, mo = 0, dn = false}
local R = {}       -- uid -> {e = {letter -> obj}, mon = obj}
local ORDER = "PHLFIT"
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

-- 1) سيرن هيد (طويل كلش)
do
local br, dk = C(96, 72, 54), C(40, 30, 24)
local n = {}
local function add(x) n[#n + 1] = x end
add(N("body", "base", V3(0, 0, 0), V3(0.2, 0.2, 0.2), br, BRICK, nil, "body"))
for _, sd in ipairs({-1, 1}) do
add(N("hip" .. sd, "body", V3(sd * 2, 30, 0), V3(0.3, 0.3, 0.3), br, BRICK, nil, "leg", nil))
n[#n].side = sd
add(N("leg" .. sd, "hip" .. sd, V3(0, -15, 0), V3(1.7, 30, 1.7), br))
add(N("foot" .. sd, "hip" .. sd, V3(0, -30, -1.2), V3(2, 0.8, 4.2), dk))
add(N("sh" .. sd, "body", V3(sd * 3.6, 50, 0), V3(0.3, 0.3, 0.3), br, BRICK, nil, "arm", nil))
n[#n].side = sd
add(N("arm" .. sd, "sh" .. sd, V3(0, -13, 0), V3(1.3, 26, 1.3), br))
for f = -1, 1 do
add(N("fi" .. sd .. f, "sh" .. sd, V3(f * 0.5, -28, 0), V3(0.3, 5, 0.3), dk))
end
end
add(N("pel", "body", V3(0, 31, 0), V3(5.5, 3, 3), br))
add(N("tor", "body", V3(0, 41, 0), V3(5, 17, 3.2), br))
for r = 0, 4 do add(N("rib" .. r, "body", V3(0, 35 + r * 3.2, -1.7), V3(5.4, 0.35, 0.5), C(150, 125, 100))) end
add(N("neck", "body", V3(0, 52, 0), V3(1.3, 6, 1.3), br))
add(N("head", "body", V3(0, 56, 0), V3(0.3, 0.3, 0.3), br, BRICK, nil, "head"))
add(N("hd", "head", V3(0, 0, 0), V3(3.2, 4, 3.2), br))
for _, sd in ipairs({-1, 1}) do
local up = (sd == 1) and 0.45 or -0.25
add(N("hp" .. sd, "head", V3(sd * 1.6, 1, 0), V3(0.2, 0.2, 0.2), br, BRICK, nil, nil, ANG(0, 0, up * sd)))
local offs = {0.6, 1.6, 2.7, 3.9}
local dia = {1.3, 2.6, 4.2, 6.4}
for i = 1, 4 do
add(N("hh" .. sd .. i, "hp" .. sd, V3(sd * offs[i], 0, 0), V3(0.9, dia[i], dia[i]), (i == 4) and dk or br, CYL))
end
add(N("hc" .. sd, "hp" .. sd, V3(sd * 4.5, 0, 0), V3(0.3, 5.4, 5.4), C(15, 12, 10), CYL))
end
MON[1] = {name = "سيرن هيد", nodes = n, cam = 38, speed = 34, foot = 0}
end

-- 2) المغلي
do
local bk, hd, dk = C(18, 12, 12), C(150, 55, 42), C(10, 5, 5)
local n = {}
local function add(x) n[#n + 1] = x end
add(N("body", "base", V3(0, 0, 0), V3(0.2, 0.2, 0.2), bk, BRICK, nil, "body"))
for _, sd in ipairs({-1, 1}) do
add(N("hip" .. sd, "body", V3(sd * 3, 17, 0), V3(0.3, 0.3, 0.3), bk, BRICK, nil, "leg"))
n[#n].side = sd
add(N("leg" .. sd, "hip" .. sd, V3(0, -8.5, 0), V3(4.6, 17, 4.6), bk))
add(N("foot" .. sd, "hip" .. sd, V3(0, -17, -1.5), V3(5, 1, 7), dk))
end
add(N("tor", "body", V3(0, 26, 0), V3(10, 18, 7), bk, BRICK, ANG(0.12, 0, 0)))
add(N("belly", "body", V3(0, 24, -3.6), V3(5, 7, 0.4), C(60, 22, 20)))
add(N("neck", "body", V3(0.5, 37, -1), V3(3.4, 6, 3.4), bk, BRICK, ANG(0.25, 0, 0.1)))
add(N("head", "body", V3(1, 41.5, -2.5), V3(0.3, 0.3, 0.3), bk, BRICK, nil, "head", ANG(0.3, 0, 0.15)))
add(N("hd", "head", V3(0, 0, 0), V3(5.6, 5.2, 5.2), hd, BRICK, nil))
add(N("eyeL", "head", V3(-1.4, 0.6, -2.7), V3(1.1, 1.1, 0.3), dk, BALL))
add(N("eyeR", "head", V3(1.4, 0.6, -2.7), V3(1.1, 1.1, 0.3), dk, BALL))
add(N("mouth", "head", V3(0, -1.2, -2.7), V3(2.2, 1.9, 0.3), dk, BRICK))
for i = 1, 9 do
local a = i * 2.1
add(N("sp" .. i, "body", V3(cos(a) * 5.1, 18 + (i % 5) * 4, sin(a) * 3.6), V3(0.25, 3.2, 0.25), C(30, 25, 22), BRICK, ANG(0, 0, cos(a) * 0.8)))
end
-- ذراع طويله رفيعه (يمين) + ذراع قصيره (يسار)
add(N("shR", "body", V3(5.6, 33, 0), V3(0.3, 0.3, 0.3), bk, BRICK, nil, "arm"))
n[#n].side = 1
add(N("uaR", "shR", V3(0, -7, 0), V3(1.2, 14, 1.2), bk))
add(N("elR", "shR", V3(0, -14, 0), V3(0.3, 0.3, 0.3), bk, BRICK, nil, nil, ANG(-0.9, 0, 0)))
add(N("faR", "elR", V3(0, -7, 0), V3(1.0, 14, 1.0), bk))
for f = -1, 1 do add(N("fgR" .. f, "elR", V3(f * 0.6, -15, 0), V3(0.3, 4, 0.3), C(70, 40, 30))) end
add(N("shL", "body", V3(-5.6, 33, 0), V3(0.3, 0.3, 0.3), bk, BRICK, nil, "arm"))
n[#n].side = -1
add(N("armL", "shL", V3(0, -8, 0), V3(3, 16, 3), bk))
MON[2] = {name = "المغلي", nodes = n, cam = 26, speed = 30, foot = 0}
end

-- 3) المنحني (شاحب، يغطي وجهه)
do
local pl, sh, dk = C(176, 176, 188), C(140, 140, 156), C(25, 20, 28)
local n = {}
local function add(x) n[#n + 1] = x end
add(N("body", "base", V3(0, 0, 0), V3(0.2, 0.2, 0.2), pl, BRICK, nil, "body"))
for _, sd in ipairs({-1, 1}) do
add(N("hip" .. sd, "body", V3(sd * 3.2, 13, 0), V3(0.3, 0.3, 0.3), pl, BRICK, nil, "leg", ANG(-0.7, 0, 0)))
n[#n].side = sd
add(N("th" .. sd, "hip" .. sd, V3(0, -5.5, 0), V3(4.6, 11, 4.6), pl))
add(N("kn" .. sd, "hip" .. sd, V3(0, -11, 0), V3(0.3, 0.3, 0.3), pl, BRICK, nil, nil, ANG(1.4, 0, 0)))
add(N("sn" .. sd, "kn" .. sd, V3(0, -5.5, 0), V3(3.6, 11, 3.6), sh))
add(N("ft" .. sd, "kn" .. sd, V3(0, -11, -1.5), V3(4, 1.2, 6), pl))
end
add(N("tor", "body", V3(0, 19, -2.5), V3(11, 13, 6.5), pl, BRICK, ANG(0.55, 0, 0)))
add(N("back", "body", V3(0, 20, 0.5), V3(10, 11, 1), sh, BRICK, ANG(0.55, 0, 0)))
add(N("head", "body", V3(0, 27, -7), V3(0.3, 0.3, 0.3), pl, BRICK, nil, "head"))
add(N("hd", "head", V3(0, 0, 0), V3(6.4, 7.4, 6.4), pl, BALL))
add(N("eyeL", "head", V3(-1.4, 0.8, -3), V3(1.2, 1.5, 0.3), dk, BALL))
add(N("eyeR", "head", V3(1.4, 0.8, -3), V3(1.2, 1.5, 0.3), dk, BALL))
add(N("mouth", "head", V3(0, -1.6, -3.1), V3(2.2, 2.4, 0.3), C(70, 20, 30), BALL))
for _, sd in ipairs({-1, 1}) do
add(N("sh" .. sd, "body", V3(sd * 6.4, 23, -4), V3(0.3, 0.3, 0.3), pl, BRICK, nil, "armh", ANG(-1.9, 0, sd * 0.15)))
n[#n].side = sd
add(N("ua" .. sd, "sh" .. sd, V3(0, -6, 0), V3(3, 12, 3), pl))
add(N("el" .. sd, "sh" .. sd, V3(0, -12, 0), V3(0.3, 0.3, 0.3), pl, BRICK, nil, nil, ANG(-1.7, 0, -sd * 0.4)))
add(N("fa" .. sd, "el" .. sd, V3(0, -6, 0), V3(2.6, 12, 2.6), sh))
add(N("hnd" .. sd, "el" .. sd, V3(0, -13.5, 0), V3(4.2, 6.5, 1.6), pl))
for f = -1, 1 do add(N("fg" .. sd .. f, "el" .. sd, V3(f * 1.3, -18, 0), V3(0.9, 3.5, 0.9), pl)) end
end
MON[3] = {name = "المنحني", nodes = n, cam = 22, speed = 28, foot = 0}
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
w.C0 = c0
w.Parent = p
by[nd.id] = p
m.parts[#m.parts + 1] = p
m.w[#m.w + 1] = {w = w, nd = nd, c0 = c0}
end
model.Parent = folder
m.model = model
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
for c, o in pairs(r.e) do pcall(o.step, t, pos, head) end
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
panel.Size = UDim2.fromOffset(310, 250)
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
local fxList = {{"P", "🪐"}, {"H", "👑"}, {"L", "❤️"}, {"F", "🔥"}, {"I", "❄️"}, {"T", "⚡"}}
local OFF, ON = Color3.fromRGB(45, 45, 45), GOLD
local fbs = {}
for i, it in ipairs(fxList) do
local b = pbtn(it[2], 12 + (i - 1) * 48, 62, 44, 40, OFF, WHITE)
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
for i = 1, 3 do
local b = pbtn(MON[i].name, 12 + (i - 1) * 98, 136, 94, 38, Color3.fromRGB(70, 20, 90), WHITE)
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
lbl("وانت راكب: زر رقص وزر نزول يطلعون على الشاشة", 184, 12, Color3.fromRGB(150, 150, 150))
local offB = pbtn("اطفاء كل المؤثرات", 12, 210, 286, 32, Color3.fromRGB(60, 60, 60), WHITE)
offB.MouseButton1Click:Connect(function()
local s = st(me)
s.fx = {}
for _, b in pairs(fbs) do b.BackgroundColor3 = OFF b.TextColor3 = WHITE end
push()
end)

---------------------------------------------------------------- واجهه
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
