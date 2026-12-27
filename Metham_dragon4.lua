-- ميثم: تنين VIP (وحدة تنحمّل من GitHub)
return function(ctx)
local LP, Players, RunService, Tween, corner = ctx.LP, ctx.Players, ctx.RunService, ctx.Tween, ctx.corner
local WHITE, BLACK = Color3.fromRGB(255, 255, 255), Color3.fromRGB(0, 0, 0)
local GOLD = Color3.fromRGB(255, 215, 0)
local KEY = ""
local VIP_FILE = "mc_vip.txt"
local api = {}
local dragons = {}
local speed = 60
local lockTurn = false
local lockBtn
local riding = false
local vert = 0
local vip = false
pcall(function()
if isfile and readfile and isfile(VIP_FILE) and readfile(VIP_FILE) == "1" then vip = true end
end)

local function mk(parent, size, color, mat, name)
local p = Instance.new("Part")
p.Size = size
p.Color = color
p.Material = mat or Enum.Material.SmoothPlastic
p.CanCollide = false
p.CanTouch = false
p.CanQuery = false
p.Massless = true
p.TopSurface = Enum.SurfaceType.Smooth
p.BottomSurface = Enum.SurfaceType.Smooth
p.Name = name or "DP"
p.Parent = parent
return p
end
local function weld(root, p, cf)
local w = Instance.new("Weld")
w.Part0 = root
w.Part1 = p
w.C0 = cf
w.Parent = p
return w
end

local DATA = {0,0,0.0,0.0,0.0,1.0,0.0,0.0,0.0,1.0,0.0,0.0,0.0,1.0,3.8,3.2,9.0,58,64,74,0,0,0,0,0,0.0,0.1,-3.0,1.0,0.0,0.0,0.0,1.0,0.0,0.0,0.0,1.0,3.5,3.0,4.0,78,84,96,0,0,0,0,0,0.0,0.0,3.3,1.0,0.0,0.0,0.0,1.0,0.0,0.0,0.0,1.0,3.2,2.8,3.8,58,64,74,0,0,0,0,0,0.0,-0.95,0.0,1.0,0.0,0.0,0.0,1.0,0.0,0.0,0.0,1.0,2.5,1.5,8.6,150,60,40,0,0,0,0,0,0.0,-1.5,-3.0,1.0,0.0,0.0,0.0,1.0,0.0,0.0,0.0,1.0,2.0,0.44,1.0,185,90,55,0,0,0,0,0,0.0,-1.5,-2.0,1.0,0.0,0.0,0.0,1.0,0.0,0.0,0.0,1.0,2.0,0.44,1.0,185,90,55,0,0,0,0,0,0.0,-1.5,-1.0,1.0,0.0,0.0,0.0,1.0,0.0,0.0,0.0,1.0,2.0,0.44,1.0,185,90,55,0,0,0,0,0,0.0,-1.5,0.0,1.0,0.0,0.0,0.0,1.0,0.0,0.0,0.0,1.0,2.0,0.44,1.0,185,90,55,0,0,0,0,0,0.0,-1.5,1.0,1.0,0.0,0.0,0.0,1.0,0.0,0.0,0.0,1.0,2.0,0.44,1.0,185,90,55,0,0,0,0,0,0.0,-1.5,2.0,1.0,0.0,0.0,0.0,1.0,0.0,0.0,0.0,1.0,2.0,0.44,1.0,185,90,55,0,0,0,0,0,0.0,-1.5,3.0,1.0,0.0,0.0,0.0,1.0,0.0,0.0,0.0,1.0,2.0,0.44,1.0,185,90,55,0,0,0,0,0,0.0,1.2,-5.15,-1.0,0.0,0.0,0.0,0.852,0.524,0.0,0.524,-0.852,2.4,2.4,2.726,58,64,74,0,0,0,0,0,0.0,2.15,-6.3,-1.0,0.0,0.0,0.0,0.673,0.74,0.0,0.74,-0.673,2.1,2.1,2.537,78,84,96,0,0,0,0,0,0.0,3.25,-7.2,-1.0,0.0,0.0,0.0,0.588,0.809,0.0,0.809,-0.588,1.84,1.84,2.28,58,64,74,0,0,0,0,0,0.0,4.15,-8.1,-1.0,0.0,0.0,0.0,0.819,0.573,0.0,0.573,-0.819,1.6,1.6,2.021,78,84,96,0,0,0,0,0,0.0,0.8,-4.5,1.0,0.0,0.0,0.0,1.0,0.0,0.0,0.0,1.0,2.4,2.4,2.4,58,64,74,0,0,0,0,0,0.0,1.6,-5.8,1.0,0.0,0.0,0.0,1.0,0.0,0.0,0.0,1.0,2.1,2.1,2.1,58,64,74,0,0,0,0,0,0.0,2.7,-6.8,1.0,0.0,0.0,0.0,1.0,0.0,0.0,0.0,1.0,1.84,1.84,1.84,58,64,74,0,0,0,0,0,0.0,3.8,-7.6,1.0,0.0,0.0,0.0,1.0,0.0,0.0,0.0,1.0,1.6,1.6,1.6,58,64,74,0,0,0,0,0,0.0,4.5,-8.6,1.0,0.0,0.0,0.0,1.0,0.0,0.0,0.0,1.0,1.4,1.4,1.4,58,64,74,0,0,0,0,0,0.0,0.42,-5.075,1.0,0.0,0.0,0.0,0.204,-0.979,-0.0,0.979,0.204,0.44,0.44,0.955,150,60,40,0,0,0,0,0,0.0,1.468,-6.225,1.0,0.0,0.0,0.0,0.232,-0.973,-0.0,0.973,0.232,0.44,0.44,0.868,150,60,40,0,0,0,0,0,0.0,2.652,-7.125,1.0,0.0,0.0,0.0,0.262,-0.965,-0.0,0.965,0.262,0.44,0.44,0.792,150,60,40,0,0,0,0,0,0.0,3.63,-8.025,1.0,0.0,0.0,0.0,0.298,-0.954,-0.0,0.954,0.298,0.44,0.44,0.723,150,60,40,0,0,0,0,0,0.0,4.45,-9.35,-1.0,0.0,0.0,0.0,0.993,-0.117,-0.0,-0.117,-0.993,1.7,1.7,2.562,78,84,96,0,0,0,0,0,0.0,4.075,-10.95,-1.0,0.0,0.0,0.0,0.991,-0.13,-0.0,-0.13,-0.991,1.1,1.1,2.466,58,64,74,0,0,0,0,0,0.0,3.9,-12.05,-1.0,0.0,0.0,0.0,0.994,-0.11,-0.0,-0.11,-0.994,0.8,0.8,1.306,58,64,74,0,0,0,0,0,0.0,3.4,-10.8,-1.0,0.0,0.0,0.0,0.995,-0.1,-0.0,-0.1,-0.995,0.72,0.72,2.37,110,25,30,0,0,0,0,0,0.62,4.85,-9.5,1.0,0.0,0.0,0.0,1.0,0.0,0.0,0.0,1.0,0.4,0.4,0.4,255,200,0,1,0,0,0,0,0.6,5.075,-9.5,-0.864,-0.018,0.504,0.0,0.999,0.036,-0.504,0.031,-0.863,0.4,0.4,1.59,58,64,74,0,0,0,0,0,0.28,4.1,-12.25,1.0,0.0,0.0,0.0,1.0,0.0,0.0,0.0,1.0,0.2,0.2,0.2,10,10,10,0,0,0,0,0,0.675,5.425,-8.55,0.894,-0.286,0.344,0.0,0.769,0.639,-0.447,-0.571,0.688,0.44,0.44,1.237,228,216,190,0,0,0,0,0,0.975,5.975,-7.75,0.964,-0.116,0.241,0.0,0.901,0.434,-0.268,-0.418,0.868,0.32,0.32,1.197,228,216,190,0,0,0,0,0,1.125,6.275,-6.9,0.998,-0.011,0.061,0.0,0.983,0.184,-0.062,-0.184,0.981,0.18,0.18,0.905,228,216,190,0,0,0,0,0,0.29,3.6,-11.575,0.928,0.369,0.04,0.0,0.107,-0.994,-0.371,0.923,0.099,0.14,0.14,0.573,228,216,190,0,0,0,0,0,-0.62,4.85,-9.5,1.0,0.0,0.0,0.0,1.0,0.0,0.0,0.0,1.0,0.4,0.4,0.4,255,200,0,1,0,0,0,0,-0.6,5.075,-9.5,-0.864,0.018,-0.504,0.0,0.999,0.036,0.504,0.031,-0.863,0.4,0.4,1.59,58,64,74,0,0,0,0,0,-0.28,4.1,-12.25,1.0,0.0,0.0,0.0,1.0,0.0,0.0,0.0,1.0,0.2,0.2,0.2,10,10,10,0,0,0,0,0,-0.675,5.425,-8.55,0.894,0.286,-0.344,-0.0,0.769,0.639,0.447,-0.571,0.688,0.44,0.44,1.237,228,216,190,0,0,0,0,0,-0.975,5.975,-7.75,0.964,0.116,-0.241,-0.0,0.901,0.434,0.268,-0.418,0.868,0.32,0.32,1.197,228,216,190,0,0,0,0,0,-1.125,6.275,-6.9,0.998,0.011,-0.061,-0.0,0.983,0.184,0.062,-0.184,0.981,0.18,0.18,0.905,228,216,190,0,0,0,0,0,-0.29,3.6,-11.575,0.928,-0.369,-0.04,-0.0,0.107,-0.994,0.371,0.923,0.099,0.14,0.14,0.573,228,216,190,0,0,0,0,0,0.7,5.5,-9.0,1.0,0.0,0.0,0.0,1.0,0.0,0.0,0.0,1.0,0.34,0.24,0.34,255,215,0,1,0,0,0,0,0.7,5.825,-9.0,1.0,0.0,0.0,0.0,0.0,1.0,0.0,-1.0,0.0,0.2,0.2,0.75,255,215,0,1,0,0,0,0,0.495,5.5,-8.505,1.0,0.0,0.0,0.0,1.0,0.0,0.0,0.0,1.0,0.34,0.24,0.34,255,215,0,1,0,0,0,0,0.495,5.725,-8.505,1.0,0.0,0.0,0.0,0.0,1.0,0.0,-1.0,0.0,0.2,0.2,0.55,255,215,0,1,0,0,0,0,0.0,5.5,-8.3,1.0,0.0,0.0,0.0,1.0,0.0,0.0,0.0,1.0,0.34,0.24,0.34,255,215,0,1,0,0,0,0,0.0,5.825,-8.3,1.0,0.0,0.0,0.0,0.0,1.0,0.0,-1.0,0.0,0.2,0.2,0.75,255,215,0,1,0,0,0,0,-0.495,5.5,-8.505,1.0,0.0,0.0,0.0,1.0,0.0,0.0,0.0,1.0,0.34,0.24,0.34,255,215,0,1,0,0,0,0,-0.495,5.725,-8.505,1.0,0.0,0.0,0.0,0.0,1.0,0.0,-1.0,0.0,0.2,0.2,0.55,255,215,0,1,0,0,0,0,-0.7,5.5,-9.0,1.0,0.0,0.0,0.0,1.0,0.0,0.0,0.0,1.0,0.34,0.24,0.34,255,215,0,1,0,0,0,0,-0.7,5.825,-9.0,1.0,0.0,0.0,0.0,0.0,1.0,0.0,-1.0,0.0,0.2,0.2,0.75,255,215,0,1,0,0,0,0,-0.495,5.5,-9.495,1.0,0.0,0.0,0.0,1.0,0.0,0.0,0.0,1.0,0.34,0.24,0.34,255,215,0,1,0,0,0,0,-0.495,5.725,-9.495,1.0,0.0,0.0,0.0,0.0,1.0,0.0,-1.0,0.0,0.2,0.2,0.55,255,215,0,1,0,0,0,0,-0.0,5.5,-9.7,1.0,0.0,0.0,0.0,1.0,0.0,0.0,0.0,1.0,0.34,0.24,0.34,255,215,0,1,0,0,0,0,-0.0,5.825,-9.7,1.0,0.0,0.0,0.0,0.0,1.0,0.0,-1.0,0.0,0.2,0.2,0.75,255,215,0,1,0,0,0,0,0.495,5.5,-9.495,1.0,0.0,0.0,0.0,1.0,0.0,0.0,0.0,1.0,0.34,0.24,0.34,255,215,0,1,0,0,0,0,0.495,5.725,-9.495,1.0,0.0,0.0,0.0,0.0,1.0,0.0,-1.0,0.0,0.2,0.2,0.55,255,215,0,1,0,0,0,0,0.0,1.4,-4.225,1.0,0.0,0.0,0.0,0.401,0.916,0.0,-0.916,0.401,0.32,0.32,1.033,165,25,32,0,0,0,0,0,0.0,2.3,-5.625,1.0,0.0,0.0,0.0,0.401,0.916,0.0,-0.916,0.401,0.32,0.32,1.033,165,25,32,0,0,0,0,0,0.0,3.4,-6.625,1.0,0.0,0.0,0.0,0.401,0.916,0.0,-0.916,0.401,0.32,0.32,1.033,165,25,32,0,0,0,0,0,0.0,4.5,-7.425,1.0,0.0,0.0,0.0,0.401,0.916,0.0,-0.916,0.401,0.32,0.32,1.033,165,25,32,0,0,0,0,0,0.0,1.454,-3.4,1.0,0.0,0.0,0.0,0.388,0.922,0.0,-0.922,0.388,0.4,0.4,1.231,165,25,32,0,0,0,0,0,0.0,1.769,-2.35,1.0,0.0,0.0,0.0,0.388,0.922,0.0,-0.922,0.388,0.4,0.4,1.231,165,25,32,0,0,0,0,0,0.0,1.941,-1.3,1.0,0.0,0.0,0.0,0.388,0.922,0.0,-0.922,0.388,0.4,0.4,1.231,165,25,32,0,0,0,0,0,0.0,2.018,-0.25,1.0,0.0,0.0,0.0,0.388,0.922,0.0,-0.922,0.388,0.4,0.4,1.231,165,25,32,0,0,0,0,0,0.0,2.012,0.8,1.0,0.0,0.0,0.0,0.388,0.922,0.0,-0.922,0.388,0.4,0.4,1.231,165,25,32,0,0,0,0,0,0.0,1.923,1.85,1.0,0.0,0.0,0.0,0.388,0.922,0.0,-0.922,0.388,0.4,0.4,1.231,165,25,32,0,0,0,0,0,0.0,1.735,2.9,1.0,0.0,0.0,0.0,0.388,0.922,0.0,-0.922,0.388,0.4,0.4,1.231,165,25,32,0,0,0,0,0,0.0,1.39,3.95,1.0,0.0,0.0,0.0,0.388,0.922,0.0,-0.922,0.388,0.4,0.4,1.231,165,25,32,0,0,0,1,0,0.0,0.133,5.475,1.0,0.0,0.0,0.0,1.0,-0.03,-0.0,0.03,1.0,2.4,2.4,2.351,58,64,74,0,0,1,1,0,0.0,0.097,6.625,1.0,0.0,0.0,0.0,1.0,-0.03,-0.0,0.03,1.0,2.036,2.036,2.169,58,64,74,0,0,2,1,0,0.0,1.424,6.625,1.0,0.0,0.0,0.0,0.544,0.839,0.0,-0.839,0.544,0.244,0.244,0.857,165,25,32,0,0,2,1,0,0.0,0.062,7.775,1.0,0.0,0.0,0.0,1.0,-0.03,-0.0,0.03,1.0,1.727,1.727,2.014,58,64,74,0,0,3,1,0,0.0,1.199,7.775,1.0,0.0,0.0,0.0,0.591,0.807,0.0,-0.807,0.591,0.207,0.207,0.78,165,25,32,0,0,3,1,0,0.0,0.027,8.925,1.0,0.0,0.0,0.0,1.0,-0.03,-0.0,0.03,1.0,1.465,1.465,1.883,58,64,74,0,0,4,1,0,0.0,1.003,8.925,1.0,0.0,0.0,0.0,0.636,0.772,0.0,-0.772,0.636,0.176,0.176,0.717,165,25,32,0,0,4,1,0,0.0,-0.008,10.075,1.0,0.0,0.0,0.0,1.0,-0.03,-0.0,0.03,1.0,1.243,1.243,1.772,58,64,74,0,0,5,1,0,0.0,0.831,10.075,1.0,0.0,0.0,0.0,0.677,0.736,0.0,-0.736,0.677,0.16,0.16,0.671,165,25,32,0,0,5,1,0,0.0,-0.043,11.225,1.0,0.0,0.0,0.0,1.0,-0.03,-0.0,0.03,1.0,1.055,1.055,1.678,58,64,74,0,0,6,1,0,0.0,0.681,11.225,1.0,0.0,0.0,0.0,0.715,0.7,0.0,-0.7,0.715,0.16,0.16,0.64,165,25,32,0,0,6,1,0,0.0,-0.078,12.375,1.0,0.0,0.0,0.0,1.0,-0.03,-0.0,0.03,1.0,0.895,0.895,1.598,58,64,74,0,0,7,1,0,0.0,0.547,12.375,1.0,0.0,0.0,0.0,0.748,0.664,0.0,-0.664,0.748,0.16,0.16,0.615,165,25,32,0,0,7,1,0,0.0,-0.113,13.525,1.0,0.0,0.0,0.0,1.0,-0.03,-0.0,0.03,1.0,0.759,0.759,1.53,58,64,74,0,0,8,1,0,0.0,0.429,13.525,1.0,0.0,0.0,0.0,0.777,0.629,0.0,-0.629,0.777,0.16,0.16,0.595,165,25,32,0,0,8,1,0,0.0,-0.148,14.675,1.0,0.0,0.0,0.0,1.0,-0.03,-0.0,0.03,1.0,0.644,0.644,1.472,58,64,74,0,0,9,1,0,0.0,0.323,14.675,1.0,0.0,0.0,0.0,0.802,0.597,0.0,-0.597,0.802,0.16,0.16,0.579,165,25,32,0,0,9,1,0,0.0,-0.183,15.825,1.0,0.0,0.0,0.0,1.0,-0.03,-0.0,0.03,1.0,0.546,0.546,1.424,165,25,32,0,0,10,1,0,0.0,0.228,15.825,1.0,0.0,0.0,0.0,0.824,0.567,0.0,-0.567,0.824,0.16,0.16,0.566,165,25,32,0,0,10,1,0,0.0,-0.218,16.975,1.0,0.0,0.0,0.0,1.0,-0.03,-0.0,0.03,1.0,0.463,0.463,1.382,165,25,32,0,0,11,1,0,0.0,0.142,16.975,1.0,0.0,0.0,0.0,0.842,0.539,0.0,-0.539,0.842,0.16,0.16,0.555,165,25,32,0,0,11,1,0,0.0,-0.253,18.125,1.0,0.0,0.0,0.0,1.0,-0.03,-0.0,0.03,1.0,0.393,0.393,1.347,165,25,32,0,0,12,1,0,0.0,0.064,18.125,1.0,0.0,0.0,0.0,0.857,0.515,0.0,-0.515,0.857,0.16,0.16,0.547,165,25,32,0,0,12,1,0,0.0,-0.288,19.275,1.0,0.0,0.0,0.0,1.0,-0.03,-0.0,0.03,1.0,0.333,0.333,1.317,165,25,32,0,0,13,1,0,0.0,-0.008,19.275,1.0,0.0,0.0,0.0,0.87,0.493,0.0,-0.493,0.87,0.16,0.16,0.54,165,25,32,0,0,13,1,0,0.0,-0.323,20.425,1.0,0.0,0.0,0.0,1.0,-0.03,-0.0,0.03,1.0,0.283,0.283,1.292,165,25,32,0,0,14,1,0,0.0,-0.34,21.4,1.0,0.0,0.0,0.0,1.0,0.0,0.0,0.0,1.0,1.1,0.24,1.6,165,25,32,0,0,14,0,0,1.5,-0.7,-2.8,1.0,0.0,0.0,0.0,1.0,0.0,0.0,0.0,1.0,1.32,1.32,1.32,58,64,74,0,0,0,0,0,1.85,-1.35,-3.2,-0.753,0.51,0.417,0.0,0.633,-0.774,-0.659,-0.583,-0.476,1.2,1.2,2.279,78,84,96,0,0,0,0,0,2.1,-2.55,-3.2,0.97,-0.194,-0.145,-0.0,0.6,-0.8,0.243,0.776,0.582,0.84,0.84,1.795,58,64,74,0,0,0,0,0,2.2,-2.0,-3.6,1.0,0.0,0.0,0.0,1.0,0.0,0.0,0.0,1.0,1.14,1.14,1.14,78,84,96,0,0,0,0,0,2.0,-3.55,-3.3,1.0,0.0,0.0,0.0,1.0,0.0,0.0,0.0,1.0,1.1,0.5,1.4,58,64,74,0,0,0,0,0,1.66,-3.775,-4.075,-0.985,-0.084,-0.154,0.0,0.877,-0.48,0.175,-0.472,-0.864,0.18,0.18,0.611,228,216,190,0,0,0,0,0,2.0,-3.775,-4.075,-1.0,0.0,0.0,0.0,0.874,-0.486,-0.0,-0.486,-0.874,0.18,0.18,0.605,228,216,190,0,0,0,0,0,2.34,-3.775,-4.075,-0.985,0.084,0.154,0.0,0.877,-0.48,-0.175,-0.472,-0.864,0.18,0.18,0.611,228,216,190,0,0,0,0,0,1.6,-0.5,3.3,1.0,0.0,0.0,0.0,1.0,0.0,0.0,0.0,1.0,1.716,1.716,1.716,58,64,74,0,0,0,0,0,2.0,-1.1,2.75,-0.809,0.389,0.441,0.0,0.75,-0.662,-0.588,-0.535,-0.606,1.56,1.56,2.594,78,84,96,0,0,0,0,0,2.25,-2.35,2.65,0.949,-0.255,-0.186,-0.0,0.589,-0.808,0.316,0.766,0.559,1.0,1.0,2.109,58,64,74,0,0,0,0,0,2.4,-1.7,2.2,1.0,0.0,0.0,0.0,1.0,0.0,0.0,0.0,1.0,1.482,1.482,1.482,78,84,96,0,0,0,0,0,2.1,-3.55,2.7,1.0,0.0,0.0,0.0,1.0,0.0,0.0,0.0,1.0,1.1,0.5,1.4,58,64,74,0,0,0,0,0,1.76,-3.775,1.925,-0.985,-0.084,-0.154,0.0,0.877,-0.48,0.175,-0.472,-0.864,0.18,0.18,0.611,228,216,190,0,0,0,0,0,2.1,-3.775,1.925,-1.0,0.0,0.0,0.0,0.874,-0.486,-0.0,-0.486,-0.874,0.18,0.18,0.605,228,216,190,0,0,0,0,0,2.44,-3.775,1.925,-0.985,0.084,0.154,0.0,0.877,-0.48,-0.175,-0.472,-0.864,0.18,0.18,0.611,228,216,190,0,0,0,0,0,-1.5,-0.7,-2.8,1.0,0.0,0.0,0.0,1.0,0.0,0.0,0.0,1.0,1.32,1.32,1.32,58,64,74,0,0,0,0,0,-1.85,-1.35,-3.2,-0.753,-0.51,-0.417,0.0,0.633,-0.774,0.659,-0.583,-0.476,1.2,1.2,2.279,78,84,96,0,0,0,0,0,-2.1,-2.55,-3.2,0.97,0.194,0.145,0.0,0.6,-0.8,-0.243,0.776,0.582,0.84,0.84,1.795,58,64,74,0,0,0,0,0,-2.2,-2.0,-3.6,1.0,0.0,0.0,0.0,1.0,0.0,0.0,0.0,1.0,1.14,1.14,1.14,78,84,96,0,0,0,0,0,-2.0,-3.55,-3.3,1.0,0.0,0.0,0.0,1.0,0.0,0.0,0.0,1.0,1.1,0.5,1.4,58,64,74,0,0,0,0,0,-2.34,-3.775,-4.075,-0.985,-0.084,-0.154,0.0,0.877,-0.48,0.175,-0.472,-0.864,0.18,0.18,0.611,228,216,190,0,0,0,0,0,-2.0,-3.775,-4.075,-1.0,0.0,0.0,0.0,0.874,-0.486,-0.0,-0.486,-0.874,0.18,0.18,0.605,228,216,190,0,0,0,0,0,-1.66,-3.775,-4.075,-0.985,0.084,0.154,0.0,0.877,-0.48,-0.175,-0.472,-0.864,0.18,0.18,0.611,228,216,190,0,0,0,0,0,-1.6,-0.5,3.3,1.0,0.0,0.0,0.0,1.0,0.0,0.0,0.0,1.0,1.716,1.716,1.716,58,64,74,0,0,0,0,0,-2.0,-1.1,2.75,-0.809,-0.389,-0.441,0.0,0.75,-0.662,0.588,-0.535,-0.606,1.56,1.56,2.594,78,84,96,0,0,0,0,0,-2.25,-2.35,2.65,0.949,0.255,0.186,0.0,0.589,-0.808,-0.316,0.766,0.559,1.0,1.0,2.109,58,64,74,0,0,0,0,0,-2.4,-1.7,2.2,1.0,0.0,0.0,0.0,1.0,0.0,0.0,0.0,1.0,1.482,1.482,1.482,78,84,96,0,0,0,0,0,-2.1,-3.55,2.7,1.0,0.0,0.0,0.0,1.0,0.0,0.0,0.0,1.0,1.1,0.5,1.4,58,64,74,0,0,0,0,0,-2.44,-3.775,1.925,-0.985,-0.084,-0.154,0.0,0.877,-0.48,0.175,-0.472,-0.864,0.18,0.18,0.611,228,216,190,0,0,0,0,0,-2.1,-3.775,1.925,-1.0,0.0,0.0,0.0,0.874,-0.486,-0.0,-0.486,-0.874,0.18,0.18,0.605,228,216,190,0,0,0,0,0,-1.76,-3.775,1.925,-0.985,0.084,0.154,0.0,0.877,-0.48,-0.175,-0.472,-0.864,0.18,0.18,0.611,228,216,190,0,0,0,2,0,1.4,1.1,-1.8,1.0,0.0,0.0,0.0,1.0,0.0,0.0,0.0,1.0,1.0,1.0,1.0,34,32,38,0,0,0,2,0,3.0,2.4,-2.2,-0.243,-0.601,0.762,0.0,0.785,0.619,-0.97,0.15,-0.19,0.64,0.64,4.52,34,32,38,0,0,0,2,0,6.4,4.25,-3.4,-0.406,-0.246,0.88,0.0,0.963,0.269,-0.914,0.109,-0.391,0.52,0.52,4.35,34,32,38,0,0,0,2,0,4.6,3.7,-2.6,1.0,0.0,0.0,0.0,1.0,0.0,0.0,0.0,1.0,0.68,0.68,0.68,34,32,38,0,0,0,2,0,8.2,4.8,-4.2,1.0,0.0,0.0,0.0,1.0,0.0,0.0,0.0,1.0,0.6,0.6,0.6,34,32,38,0,0,0,2,0,10.7,4.9,-5.5,-0.461,-0.031,0.887,0.0,0.999,0.035,-0.887,0.016,-0.461,0.26,0.26,5.769,34,32,38,0,0,0,2,0,13.2,5.0,-6.8,1.0,0.0,0.0,0.0,1.0,0.0,0.0,0.0,1.0,0.2,0.2,0.56,228,216,190,0,0,0,2,0,10.5,3.5,-3.2,0.399,0.422,0.814,0.0,0.888,-0.46,-0.917,0.183,0.354,0.26,0.26,5.78,34,32,38,0,0,0,2,0,12.8,2.2,-2.2,1.0,0.0,0.0,0.0,1.0,0.0,0.0,0.0,1.0,0.2,0.2,0.56,228,216,190,0,0,0,2,0,9.1,2.1,-1.2,0.958,0.188,0.218,0.0,0.757,-0.653,-0.287,0.625,0.725,0.26,0.26,8.4,34,32,38,0,0,0,2,0,10.0,-0.6,1.8,1.0,0.0,0.0,0.0,1.0,0.0,0.0,0.0,1.0,0.2,0.2,0.56,228,216,190,0,0,0,2,0,4.95,2.55,-0.8,0.723,-0.298,-0.623,-0.0,0.902,-0.432,0.691,0.312,0.652,0.2,0.2,10.528,34,32,38,0,0,0,2,0,8.2,5.4,-4.65,-1.0,0.0,0.0,0.0,0.6,0.8,0.0,0.8,-0.6,0.2,0.2,1.6,228,216,190,0,0,0,2,1,10.7,4.9,-5.5,-0.238,0.53,0.814,-0.82,0.339,-0.46,-0.52,-0.777,0.354,0.06,4.738,3.059,95,20,130,1,0.3,0,2,1,13.0,3.6,-4.5,0.238,0.53,-0.814,0.82,0.339,0.46,0.52,-0.777,-0.354,0.06,4.738,2.591,95,20,130,1,0.3,0,2,1,10.5,3.5,-3.2,-0.151,0.964,0.218,-0.757,0.029,-0.653,-0.636,-0.264,0.725,0.06,3.834,4.15,95,20,130,1,0.3,0,2,1,11.4,0.8,-0.2,0.151,0.964,-0.218,0.757,0.029,0.653,0.636,-0.264,-0.725,0.06,3.834,4.121,95,20,130,1,0.3,0,2,1,9.1,2.1,-1.2,-0.144,0.769,-0.623,-0.757,-0.491,-0.432,-0.638,0.41,0.652,0.06,6.494,5.121,95,20,130,1,0.3,0,2,1,5.85,-0.15,2.2,0.144,0.769,0.623,0.757,-0.491,0.432,0.638,0.41,-0.652,0.06,6.494,5.307,95,20,130,1,0.3,0,2,1,1.55,0.7,0.4,0.417,-0.662,0.623,-0.889,-0.153,0.432,-0.19,-0.734,-0.652,0.06,3.305,3.027,95,20,130,1,0.3,0,2,1,4.8,2.95,-3.0,-0.417,-0.662,-0.623,0.889,-0.153,-0.432,0.19,-0.734,0.652,0.06,3.305,7.4,95,20,130,1,0.3,0,3,0,-1.4,1.1,-1.8,1.0,0.0,0.0,0.0,1.0,0.0,0.0,0.0,1.0,1.0,1.0,1.0,34,32,38,0,0,0,3,0,-3.0,2.4,-2.2,-0.243,0.601,-0.762,0.0,0.785,0.619,0.97,0.15,-0.19,0.64,0.64,4.52,34,32,38,0,0,0,3,0,-6.4,4.25,-3.4,-0.406,0.246,-0.88,0.0,0.963,0.269,0.914,0.109,-0.391,0.52,0.52,4.35,34,32,38,0,0,0,3,0,-4.6,3.7,-2.6,1.0,0.0,0.0,0.0,1.0,0.0,0.0,0.0,1.0,0.68,0.68,0.68,34,32,38,0,0,0,3,0,-8.2,4.8,-4.2,1.0,0.0,0.0,0.0,1.0,0.0,0.0,0.0,1.0,0.6,0.6,0.6,34,32,38,0,0,0,3,0,-10.7,4.9,-5.5,-0.461,0.031,-0.887,0.0,0.999,0.035,0.887,0.016,-0.461,0.26,0.26,5.769,34,32,38,0,0,0,3,0,-13.2,5.0,-6.8,1.0,0.0,0.0,0.0,1.0,0.0,0.0,0.0,1.0,0.2,0.2,0.56,228,216,190,0,0,0,3,0,-10.5,3.5,-3.2,0.399,-0.422,-0.814,-0.0,0.888,-0.46,0.917,0.183,0.354,0.26,0.26,5.78,34,32,38,0,0,0,3,0,-12.8,2.2,-2.2,1.0,0.0,0.0,0.0,1.0,0.0,0.0,0.0,1.0,0.2,0.2,0.56,228,216,190,0,0,0,3,0,-9.1,2.1,-1.2,0.958,-0.188,-0.218,-0.0,0.757,-0.653,0.287,0.625,0.725,0.26,0.26,8.4,34,32,38,0,0,0,3,0,-10.0,-0.6,1.8,1.0,0.0,0.0,0.0,1.0,0.0,0.0,0.0,1.0,0.2,0.2,0.56,228,216,190,0,0,0,3,0,-4.95,2.55,-0.8,0.723,0.298,0.623,0.0,0.902,-0.432,-0.691,0.312,0.652,0.2,0.2,10.528,34,32,38,0,0,0,3,0,-8.2,5.4,-4.65,-1.0,0.0,0.0,0.0,0.6,0.8,0.0,0.8,-0.6,0.2,0.2,1.6,228,216,190,0,0,0,3,1,-10.7,4.9,-5.5,-0.238,-0.53,-0.814,0.82,0.339,-0.46,0.52,-0.777,0.354,0.06,4.738,3.059,95,20,130,1,0.3,0,3,1,-13.0,3.6,-4.5,0.238,-0.53,0.814,-0.82,0.339,0.46,-0.52,-0.777,-0.354,0.06,4.738,2.591,95,20,130,1,0.3,0,3,1,-10.5,3.5,-3.2,-0.151,-0.964,-0.218,0.757,0.029,-0.653,0.636,-0.264,0.725,0.06,3.834,4.15,95,20,130,1,0.3,0,3,1,-11.4,0.8,-0.2,0.151,-0.964,0.218,-0.757,0.029,0.653,-0.636,-0.264,-0.725,0.06,3.834,4.121,95,20,130,1,0.3,0,3,1,-9.1,2.1,-1.2,-0.144,-0.769,0.623,0.757,-0.491,-0.432,0.638,0.41,0.652,0.06,6.494,5.121,95,20,130,1,0.3,0,3,1,-5.85,-0.15,2.2,0.144,-0.769,-0.623,-0.757,-0.491,0.432,-0.638,0.41,-0.652,0.06,6.494,5.307,95,20,130,1,0.3,0,3,1,-1.55,0.7,0.4,0.417,0.662,-0.623,0.889,-0.153,0.432,0.19,-0.734,-0.652,0.06,3.305,3.027,95,20,130,1,0.3,0,3,1,-4.8,2.95,-3.0,-0.417,0.662,0.623,-0.889,-0.153,-0.432,-0.19,-0.734,0.652,0.06,3.305,7.4,95,20,130,1,0.3,0}
local STRIDE = 23
local WS = Vector3.new(1.4, 1.1, -1.8)
local function mkp(kind, size, color, neon, tr)
local p = Instance.new(kind == 1 and "WedgePart" or "Part")
p.Size = size
p.Color = color
p.Material = neon and Enum.Material.Neon or Enum.Material.SmoothPlastic
p.Transparency = tr
p.CanCollide = false
p.CanTouch = false
p.CanQuery = false
p.Massless = true
p.Name = "DP"
if kind == 0 then
local m = Instance.new("SpecialMesh")
m.MeshType = Enum.MeshType.Sphere
m.Parent = p
end
return p
end

local function build(ch, hrp)
local model = Instance.new("Model")
model.Name = "MethamDragon"
local d = {model = model, hrp = hrp, wings = {}, tail = {}, bolts = {}, t1 = 0, t2 = 0}
local roots = {}
local body
for i = 0, #DATA / STRIDE - 1 do
local o = i * STRIDE
local g, kind = DATA[o + 1], DATA[o + 2]
local cf = CFrame.new(DATA[o + 3], DATA[o + 4], DATA[o + 5], DATA[o + 6], DATA[o + 7], DATA[o + 8], DATA[o + 9], DATA[o + 10], DATA[o + 11], DATA[o + 12], DATA[o + 13], DATA[o + 14])
local p = mkp(kind, Vector3.new(DATA[o + 15], DATA[o + 16], DATA[o + 17]), Color3.fromRGB(DATA[o + 18], DATA[o + 19], DATA[o + 20]), DATA[o + 21] == 1, DATA[o + 22])
p.Parent = model
if i == 0 then
body = p
d.body = p
weld(hrp, p, CFrame.new(0, -2.5, 1.5))
elseif g == 0 then
weld(body, p, cf)
elseif g == 1 then
d.tail[#d.tail + 1] = {w = weld(body, p, cf), base = cf, i = DATA[o + 23]}
else
local side = (g == 2) and 1 or -1
local r = roots[g]
if not r then
local rp = mkp(0, Vector3.new(0.2, 0.2, 0.2), BLACK, false, 1)
rp.Parent = model
local base = CFrame.new(WS.X * side, WS.Y, WS.Z)
r = {part = rp, base = base}
roots[g] = r
d.wings[#d.wings + 1] = {w = weld(body, rp, base), side = side, base = base}
end
weld(r.part, p, r.base:Inverse() * cf)
end
end
for _ = 1, 7 do
local b = mk(model, Vector3.new(0.18, 0.18, 5), Color3.fromRGB(130, 210, 255), Enum.Material.Neon, "Bolt")
d.bolts[#d.bolts + 1] = weld(body, b, CFrame.new())
end
model.Parent = ch
return d
end

local function attach(uid)
local plr = Players:GetPlayerByUserId(uid)
local ch = plr and plr.Character
local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
if not hrp then return end
local d = dragons[uid]
if d and d.model.Parent and d.hrp == hrp then return end
if d then pcall(function() d.model:Destroy() end) end
dragons[uid] = build(ch, hrp)
end
local function detach(uid)
local d = dragons[uid]
if d then pcall(function() d.model:Destroy() end) dragons[uid] = nil end
end

local function heart(d)
local bb = Instance.new("BillboardGui")
bb.Adornee = d.body
bb.AlwaysOnTop = true
bb.Size = UDim2.fromOffset(28, 28)
bb.StudsOffsetWorldSpace = Vector3.new(math.random(-4, 4), math.random(2, 4), math.random(-4, 4))
bb.Parent = d.body
local tl = Instance.new("TextLabel")
tl.Size = UDim2.fromScale(1, 1)
tl.BackgroundTransparency = 1
tl.Text = "♥"
tl.TextScaled = true
tl.Font = Enum.Font.GothamBold
tl.TextColor3 = Color3.fromRGB(255, 70, 120)
tl.Parent = bb
local ti = TweenInfo.new(1.5, Enum.EasingStyle.Quad)
Tween:Create(bb, ti, {StudsOffsetWorldSpace = bb.StudsOffsetWorldSpace + Vector3.new(0, 5, 0)}):Play()
Tween:Create(tl, ti, {TextTransparency = 1}):Play()
task.delay(1.6, function() pcall(function() bb:Destroy() end) end)
end

local hb = RunService.Heartbeat:Connect(function(dt)
local t = os.clock()
for uid, d in pairs(dragons) do
if not d.model.Parent then
dragons[uid] = nil
else
local ang = math.sin(t * 5) * 0.5
for _, wg in ipairs(d.wings) do
wg.w.C0 = wg.base * CFrame.Angles(0, 0, wg.side * ang)
end
for _, tl in ipairs(d.tail) do
tl.w.C0 = tl.base * CFrame.new(math.sin(t * 2.5 - tl.i * 0.55) * tl.i * 0.09, 0, 0)
end
d.t1 = d.t1 + dt
d.t2 = d.t2 + dt
if d.t1 > 0.1 then
d.t1 = 0
for _, w in ipairs(d.bolts) do
local dir = Vector3.new(math.random(-100, 100), math.random(-40, 100), math.random(-100, 100))
if dir.Magnitude < 0.1 then dir = Vector3.new(0, 1, 0) end
local pos = dir.Unit * math.random(35, 75) / 10
w.C0 = CFrame.new(pos) * CFrame.Angles(math.rad(math.random(0, 360)), math.rad(math.random(0, 360)), math.rad(math.random(0, 360)))
w.Part1.Transparency = (math.random() < 0.3) and 1 or 0
end
end
if d.t2 > 0.4 then
d.t2 = 0
pcall(heart, d)
end
end
end
end)

-- ركوب التنين (لك أنت)
local bv, bg, rconn
local upBtn, dnBtn
local setStatus = function() end

local function stopRide()
if not riding then return end
riding = false
vert = 0
if rconn then rconn:Disconnect() rconn = nil end
pcall(function() bv:Destroy() end)
pcall(function() bg:Destroy() end)
pcall(function()
local hum = LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
if hum then hum.Sit = false end
end)
detach(LP.UserId)
if upBtn then upBtn.Visible = false dnBtn.Visible = false end
if lockBtn then lockBtn.Visible = false end
ctx.setRider(false)
setStatus("نزلت من التنين")
end

local function startRide()
if riding then return end
local ch = LP.Character
local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
local hum = ch and ch:FindFirstChildOfClass("Humanoid")
if not (hrp and hum) then setStatus("ماكو شخصية") return end
riding = true
attach(LP.UserId)
bv = Instance.new("BodyVelocity")
bv.MaxForce = Vector3.new(1e6, 1e6, 1e6)
bv.Velocity = Vector3.new(0, 0, 0)
bv.Parent = hrp
bg = Instance.new("BodyGyro")
bg.MaxTorque = Vector3.new(1e6, 1e6, 1e6)
bg.P = 9000
bg.D = 500
bg.CFrame = hrp.CFrame
bg.Parent = hrp
if upBtn then upBtn.Visible = true dnBtn.Visible = true end
if lockBtn then lockBtn.Visible = true end
ctx.setRider(true)
rconn = RunService.RenderStepped:Connect(function()
local cam = workspace.CurrentCamera
if not (ch.Parent and hum.Parent and hum.Health > 0 and hrp.Parent) then stopRide() return end
hum.Sit = true
local md = hum.MoveDirection
local v = Vector3.new(0, vert, 0)
if md.Magnitude > 0.05 then
local lo = cam.CFrame:VectorToObjectSpace(md)
v = v + cam.CFrame.LookVector * (-lo.Z) + cam.CFrame.RightVector * lo.X
end
if v.Magnitude > 1 then v = v.Unit end
bv.Velocity = v * speed
if lockTurn then
local look = cam.CFrame.LookVector
bg.CFrame = CFrame.lookAt(hrp.Position, hrp.Position + Vector3.new(look.X, look.Y * 0.4, look.Z))
elseif md.Magnitude > 0.05 then
local fwd = Vector3.new(v.X, v.Y * 0.4, v.Z)
if Vector3.new(fwd.X, 0, fwd.Z).Magnitude > 0.05 then
bg.CFrame = CFrame.lookAt(hrp.Position, hrp.Position + fwd)
end
end
end)
setStatus("اركبت التنين! حرّك العصا للطيران")
end

-- أزرار صعود ونزول عائمة
local function floatBtn(text, yOff, dir)
local b = Instance.new("TextButton")
b.Size = UDim2.fromOffset(64, 64)
b.Position = UDim2.new(1, -90, 0.5, yOff)
b.BackgroundColor3 = BLACK
b.BackgroundTransparency = 0.2
b.Text = text
b.TextSize = 22
b.Font = Enum.Font.GothamBold
b.TextColor3 = WHITE
b.Visible = false
b.ZIndex = 200
b.Parent = ctx.gui
corner(b, 32)
local st = Instance.new("UIStroke")
st.Color = WHITE
st.Thickness = 2
st.Parent = b
b.MouseButton1Down:Connect(function() vert = dir end)
b.MouseButton1Up:Connect(function() vert = 0 end)
b.MouseLeave:Connect(function() vert = 0 end)
return b
end
upBtn = floatBtn("فوق", -80, 1)
dnBtn = floatBtn("تحت", 0, -1)
lockBtn = floatBtn("🔓 حر", -160, 0)
lockBtn.Size = UDim2.fromOffset(74, 50)
lockBtn.TextSize = 15
lockBtn.MouseButton1Down:Connect(function() end)
lockBtn.MouseButton1Click:Connect(function()
lockTurn = not lockTurn
lockBtn.Text = lockTurn and "🔒 قفل" or "🔓 حر"
end)

-- لوحة VIP
local panel = Instance.new("Frame")
panel.Name = "DragonPanel"
panel.AnchorPoint = Vector2.new(0.5, 0.5)
panel.Position = UDim2.fromScale(0.5, 0.55)
panel.Size = UDim2.fromOffset(300, 200)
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

local function txt(text, y, h, size, color)
local l = Instance.new("TextLabel")
l.BackgroundTransparency = 1
l.Size = UDim2.new(1, -20, 0, h)
l.Position = UDim2.fromOffset(10, y)
l.Text = text
l.TextSize = size
l.Font = Enum.Font.GothamBold
l.TextColor3 = color or WHITE
l.ZIndex = 61
l.Parent = panel
return l
end
local function btn(text, x, y, w, h, bg, fg)
local b = Instance.new("TextButton")
b.Position = UDim2.fromOffset(x, y)
b.Size = UDim2.fromOffset(w, h)
b.BackgroundColor3 = bg
b.Text = text
b.TextSize = 14
b.Font = Enum.Font.GothamBold
b.TextColor3 = fg
b.ZIndex = 61
b.Parent = panel
corner(b, 8)
return b
end

txt("تنين VIP", 8, 24, 18, GOLD)
local closeP = btn("x", 262, 6, 30, 26, Color3.fromRGB(40, 40, 40), WHITE)
closeP.MouseButton1Click:Connect(function() panel.Visible = false end)
local status = txt("", 168, 24, 13, Color3.fromRGB(190, 190, 190))
setStatus = function(s) status.Text = s end

local lockF = Instance.new("Frame")
lockF.BackgroundTransparency = 1
lockF.Size = UDim2.fromScale(1, 1)
lockF.ZIndex = 61
lockF.Parent = panel
local lk = Instance.new("TextLabel")
lk.BackgroundTransparency = 1
lk.Size = UDim2.new(1, -20, 0, 24)
lk.Position = UDim2.fromOffset(10, 44)
lk.Text = "ادخل مفتاح VIP حتى تفتح التنين"
lk.TextSize = 13
lk.Font = Enum.Font.GothamBold
lk.TextColor3 = WHITE
lk.ZIndex = 62
lk.Parent = lockF
local keyBox = Instance.new("TextBox")
keyBox.Position = UDim2.fromOffset(20, 78)
keyBox.Size = UDim2.fromOffset(260, 34)
keyBox.BackgroundColor3 = Color3.fromRGB(22, 22, 22)
keyBox.PlaceholderText = "المفتاح..."
keyBox.PlaceholderColor3 = Color3.fromRGB(130, 130, 130)
keyBox.Text = ""
keyBox.TextColor3 = WHITE
keyBox.TextSize = 14
keyBox.Font = Enum.Font.Gotham
keyBox.ClearTextOnFocus = false
keyBox.ZIndex = 62
keyBox.Parent = lockF
corner(keyBox, 8)
local openB = Instance.new("TextButton")
openB.Position = UDim2.fromOffset(100, 122)
openB.Size = UDim2.fromOffset(100, 34)
openB.BackgroundColor3 = GOLD
openB.Text = "فتح"
openB.TextSize = 15
openB.Font = Enum.Font.GothamBold
openB.TextColor3 = BLACK
openB.ZIndex = 62
openB.Parent = lockF
corner(openB, 8)

local mainF = Instance.new("Frame")
mainF.BackgroundTransparency = 1
mainF.Size = UDim2.fromScale(1, 1)
mainF.ZIndex = 61
mainF.Visible = false
mainF.Parent = panel
local sl = Instance.new("TextLabel")
sl.BackgroundTransparency = 1
sl.Size = UDim2.new(1, -20, 0, 22)
sl.Position = UDim2.fromOffset(10, 44)
sl.Text = "سرعة التنين: 60"
sl.TextSize = 14
sl.Font = Enum.Font.GothamBold
sl.TextColor3 = WHITE
sl.ZIndex = 62
sl.Parent = mainF
local track = Instance.new("TextButton")
track.Text = ""
track.AutoButtonColor = false
track.Position = UDim2.fromOffset(20, 76)
track.Size = UDim2.fromOffset(260, 12)
track.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
track.BorderSizePixel = 0
track.ZIndex = 62
track.Parent = mainF
corner(track, 6)
local fill = Instance.new("Frame")
fill.BackgroundColor3 = GOLD
fill.BorderSizePixel = 0
fill.ZIndex = 63
fill.Parent = track
corner(fill, 6)
local function setSpeed(f)
f = math.clamp(f, 0, 1)
speed = math.floor(10 + f * 190)
fill.Size = UDim2.fromScale(f, 1)
sl.Text = "سرعة التنين: " .. speed
end
setSpeed((60 - 10) / 190)
local dragging = false
local UIS = ctx.UIS
local function upd(x) setSpeed((x - track.AbsolutePosition.X) / math.max(track.AbsoluteSize.X, 1)) end
track.InputBegan:Connect(function(i)
if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
dragging = true
upd(i.Position.X)
i.Changed:Connect(function()
if i.UserInputState == Enum.UserInputState.End then dragging = false end
end)
end
end)
UIS.InputChanged:Connect(function(i)
if dragging and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
upd(i.Position.X)
end
end)
local rideB = btn("اركب التنين", 20, 108, 260, 40, GOLD, BLACK)
rideB.TextSize = 16
rideB.MouseButton1Click:Connect(function()
if riding then
stopRide()
rideB.Text = "اركب التنين"
else
startRide()
if riding then rideB.Text = "انزل من التنين" end
end
end)

local function unlock()
lockF.Visible = false
mainF.Visible = true
end
unlock()
local function tryKey()
local k = keyBox.Text:gsub("^%s+", ""):gsub("%s+$", "")
if k == KEY then
vip = true
if writefile then pcall(writefile, VIP_FILE, "1") end
unlock()
setStatus("تم فتح VIP")
else
setStatus("المفتاح غلط")
end
end
openB.MouseButton1Click:Connect(tryKey)
keyBox.FocusLost:Connect(function(enter) if enter then tryKey() end end)

function api.stop() stopRide() end
function api.toggle() panel.Visible = not panel.Visible end
function api.sync(uid, on)
if uid == LP.UserId then return end
if on then attach(uid) else detach(uid) end
end
function api.cleanup()
stopRide()
for uid in pairs(dragons) do detach(uid) end
pcall(function() hb:Disconnect() end)
pcall(function() upBtn:Destroy() dnBtn:Destroy() lockBtn:Destroy() end)
pcall(function() panel:Destroy() end)
end
return api
end
