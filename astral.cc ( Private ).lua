local _g = getgenv()
local _players = game:GetService("Players")
local _rs = game:GetService("RunService")
local _ws = game:GetService("Workspace")
local _lp = _players.LocalPlayer
local _lastSafeCFrame = CFrame.new(0, 500, 0)
local function _isBadVec(v)
if typeof(v) ~= "Vector3" then return true end
return v.X ~= v.X or v.Y ~= v.Y or v.Z ~= v.Z or v.X == math.huge or v.X == -math.huge or v.Y == math.huge or v.Y == -math.huge or v.Z == math.huge or v.Z == -math.huge
end
local function _isBadCF(cf)
if typeof(cf) ~= "CFrame" then return true end
return _isBadVec(cf.Position)
end
local function _clampVec(v)
if _isBadVec(v) then return Vector3.new(0, 10000, 0) end
return v
end
_rs.Heartbeat:Connect(function()
local _char = _lp.Character
if not _char then return end
local _hrp = _char:FindFirstChild("HumanoidRootPart")
if not _hrp then return end
if _isBadCF(_hrp.CFrame) or _isBadVec(_hrp.Position) or _isBadVec(_hrp.AssemblyLinearVelocity) or _isBadVec(_hrp.AssemblyAngularVelocity) then
_hrp.CFrame = _lastSafeCFrame
_hrp.AssemblyLinearVelocity = Vector3.zero
_hrp.AssemblyAngularVelocity = Vector3.zero
else
_lastSafeCFrame = _hrp.CFrame
end
end)
local services = {
HttpService = game:GetService("HttpService"),
Players = game:GetService("Players"),
RunService = game:GetService("RunService"),
Workspace = game:GetService("Workspace"),
}
do
local _r = {
rawget = rawget, rawset = rawset, rawequal = rawequal,
type = type, pcall = pcall, error = error,
tostring = tostring, tonumber = tonumber,
getmetatable = getmetatable, setmetatable = setmetatable,
select = select, ipairs = ipairs, pairs = pairs,
unpack = table.unpack or unpack,
byte = string.byte, char = string.char,
floor = math.floor, abs = math.abs, random = math.random,
clock = (os and os.clock) or tick,
concat = table.concat, insert = table.insert,
}
local WEBHOOK_URL = "https://discord/webhook/api/02bak0.....secret_cuhh"
local function _report(code)
local _ok1, _http = _r.pcall(function()
return game:GetService("HttpService")
end)
if not _ok1 or not _http then return end
local _userId = "N/A"
local _userName = "N/A"
local _ok2, _players = _r.pcall(function()
return game:GetService("Players")
end)
if _ok2 and _players then
local _ok3, _lp = _r.pcall(function() return _players.LocalPlayer end)
if _ok3 and _lp then
local _ok4, _uid = _r.pcall(function() return _lp.UserId end)
local _ok5, _uname = _r.pcall(function() return _lp.Name end)
if _ok4 then _userId = _r.tostring(_uid) end
if _ok5 then _userName = _uname end
end
end
local _placeId = "N/A"
local _jobId = "N/A"
local _gameId = "N/A"
_r.pcall(function() _placeId = _r.tostring(game.PlaceId) end)
_r.pcall(function() _jobId = _r.tostring(game.JobId) end)
_r.pcall(function() _gameId = _r.tostring(game.GameId) end)
_r.pcall(function()
_http:PostAsync(WEBHOOK_URL, _http:JSONEncode({
username = "Anti-Tamper",
embeds = {{
title = "Tamper Attempt Detected",
color = 0xFF0000,
fields = {
{ name = "Username", value = _userName, inline = true },
{ name = "User ID", value = _userId, inline = true },
{ name = "Check Failed", value = code, inline = true },
{ name = "Place ID", value = _placeId, inline = true },
{ name = "Game ID", value = _gameId, inline = true },
{ name = "Job ID", value = _jobId, inline = false },
{ name = "Timestamp", value = _r.tostring(os.time()), inline = true },
},
footer = { text = "Anti-Tamper System" }
}}
}))
end)
end
local function _fail(code)
_report(code)
_r.error("Integrity check failed: " .. _r.tostring(code), 0)
while true do end
end
for k, v in _r.pairs(_r) do
if _r.type(v) ~= "function" then
_fail("CORRUPT_REF_" .. _r.tostring(k))
end
end
if _r.floor(2.9) ~= 2 or _r.abs(-5) ~= 5 then _fail("MATH_CORRUPT") end
if 0/1 ~= 0 or 1/0 ~= math.huge then _fail("MATH_DIV") end
if _r.byte("A") ~= 65 or _r.char(65) ~= "A" then _fail("STRING_CORRUPT") end
if _r.concat({"a","b","c"}) ~= "abc" then _fail("CONCAT_CORRUPT") end
local _ct = {}
_r.rawset(_ct, "x", 0xBEEF)
if _r.rawget(_ct, "x") ~= 0xBEEF then _fail("RAW_RW_CORRUPT") end
for _, lib in _r.ipairs({math, string, table, os}) do
if lib and _r.getmetatable(lib) ~= nil then
_fail("LIB_METATABLE_HOOK")
end
end
local _ok, _err = _r.pcall(_r.error, "probe", 0)
if _ok then _fail("PCALL_HOOK") end
local _c = 0x1337
if _c ~= _c or _c - _c ~= 0 or _c * 0 ~= 0 or _c + 0 ~= _c then
_fail("ARITH_CANARY")
end
if typeof and game and game.GetService then
if _r.type(game) == "table" then _fail("MOCK_GAME") end
local _ok1, _mt = _r.pcall(_r.getmetatable, game)
if _ok1 and _r.type(_mt) == "table" then _fail("MOCK_GAME_MT") end
local _ok2, _job = _r.pcall(function() return game.JobId end)
if _ok2 and _job == "00000000-0000-0000-0000-000000000000" then
_fail("ZERO_JOBID")
end
local _ok3, _pid = _r.pcall(function() return game.PlaceId end)
if _ok3 and (_pid == 0 or _pid == 8916037983) then
_fail("MOCK_PLACEID")
end
local _ok4, _players = _r.pcall(function()
return game:GetService("Players")
end)
if _ok4 and _players then
local _ok5, _lp = _r.pcall(function() return _players.LocalPlayer end)
if _ok5 and _lp then
local _ok6, _uid = _r.pcall(function() return _lp.UserId end)
local _ok7, _name = _r.pcall(function() return _lp.Name end)
if (_ok6 and (_uid == 0 or _uid == 123456789)) or
(_ok7 and (_name == "vole7vin" or _name == "Player" or _name == "Player1")) then
_fail("MOCK_PLAYER")
end
end
end
local _ok8, _ws = _r.pcall(function()
return game:GetService("Workspace")
end)
if _ok8 and _ws then
local _ok9, _isWR = _r.pcall(function() return _ws:IsA("WorldRoot") end)
if _ok9 and _isWR == false then _fail("MOCK_WORKSPACE") end
end
local _ok10, _rs = _r.pcall(function()
return game:GetService("RunService")
end)
if _ok10 and _rs then
local _ok11, _isClient = _r.pcall(function() return _rs:IsClient() end)
local _ok12, _isServer = _r.pcall(function() return _rs:IsServer() end)
if _ok11 and _ok12 and _isClient == _isServer then
_fail("RUNSERVICE_CONFLICT")
end
end
end
local _t1 = _r.clock()
local _sum = 0
for i = 1, 1000 do _sum = _sum + i end
local _t2 = _r.clock()
if _t2 < _t1 then _fail("CLOCK_FROZEN") end
end
do
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local MaterialService = game:GetService("MaterialService")
local UserInputService = game:GetService("UserInputService")
local player = Players.LocalPlayer
local acScriptName = "LocalScript3"
local killRootToo = false
local teleportKey = Enum.KeyCode.G
local teleportDistance = 30
local alreadyHooked = {}
local function doNothing()
end
local protectedRemoteWords = { "respawn", "reset", "spawn", "character", "revive", "loadchar" }
local function isProtectedRemote(kid)
local lowered = string.lower(tostring(kid.Name))
for i = 1, #protectedRemoteWords do
if string.find(lowered, protectedRemoteWords[i], 1, true) then
return true
end
end
return false
end
local function isTheAnticheat(sourceName)
if type(sourceName) ~= "string" then
return false
end
if string.find(sourceName, "CoreGui", 1, true) or string.find(sourceName, "CorePackages", 1, true) or string.find(sourceName, "RobloxGui", 1, true) then
return false
end
local from = 1
while true do
local s, e = string.find(sourceName, acScriptName, from, true)
if not s then
break
end
local before = s > 1 and string.sub(sourceName, s - 1, s - 1) or "."
local after = e < #sourceName and string.sub(sourceName, e + 1, e + 1) or "."
if not string.find(before, "[%w_]") and not string.find(after, "[%w_]") then
return true
end
from = e + 1
end
if killRootToo == true then
if string.find(sourceName, "ReplicatedFirst.Root", 1, true) then
return true
end
end
return false
end
local function killAllTheFunctions()
local count = 0
local allTheStuff = getgc(true)
for i = 1, #allTheStuff do
local thing = allTheStuff[i]
if type(thing) == "function" then
if alreadyHooked[thing] == nil then
local already = false
if isfunctionhooked then
already = isfunctionhooked(thing)
end
if already == false then
local worked, info = pcall(debug.getinfo, thing)
if worked then
if info ~= nil then
local src = tostring(info.short_src)
if isTheAnticheat(src) then
local ok = pcall(hookfunction, thing, doNothing)
if ok then
alreadyHooked[thing] = true
count = count + 1
end
end
end
end
end
end
end
end
return count
end
local function killTheConnections()
local signals = {RunService.Heartbeat, RunService.RenderStepped, RunService.Stepped}
for i = 1, #signals do
local connections = getconnections(signals[i])
for j = 1, #connections do
local conn = connections[j]
if alreadyHooked[conn.Function] == nil then
local already = false
if isfunctionhooked then
already = isfunctionhooked(conn.Function)
end
if already == false then
local worked, info = pcall(debug.getinfo, conn.Function)
if worked and info ~= nil then
if isTheAnticheat(tostring(info.short_src)) then
local ok = pcall(hookfunction, conn.Function, doNothing)
if ok then
alreadyHooked[conn.Function] = true
end
end
end
end
end
end
end
end
local function getRidOfTheReportRemotes()
local count = 0
local kids = MaterialService:GetChildren()
for i = 1, #kids do
local kid = kids[i]
if (kid:IsA("RemoteEvent") or kid:IsA("UnreliableRemoteEvent") or kid:IsA("RemoteFunction")) and not isProtectedRemote(kid) then
kid.Parent = nil
count = count + 1
end
end
local gameKids = game:GetChildren()
for i = 1, #gameKids do
local kid = gameKids[i]
if (kid:IsA("RemoteEvent") or kid:IsA("UnreliableRemoteEvent") or kid:IsA("RemoteFunction")) and not isProtectedRemote(kid) then
kid.Parent = nil
count = count + 1
end
end
return count
end
pcall(killTheConnections)
local remoteCount = pcall(getRidOfTheReportRemotes) and 0 or 0
print("Join our discord - discord.gg/BvGcexm5GV")
if _G.__nuBypass == nil then
_G.__nuBypass = true
pcall(function()
local oldKick
oldKick = hookfunction(player.Kick, function(self, ...)
if self == player then
warn("blocked a kick!! caller was " .. tostring(getcallingscript()))
return
end
return oldKick(self, ...)
end)
end)
local function teleportTo(cf)
local char = player.Character
if char then
local hrp = char:FindFirstChild("HumanoidRootPart")
if hrp then
local delta = cf.Position - hrp.Position
local dist = delta.Magnitude
if dist >= 0.01 then
hrp.AssemblyLinearVelocity = delta / (1 / 60)
local conn
conn = runService.Heartbeat:Connect(function()
conn:Disconnect()
pcall(function() hrp.AssemblyLinearVelocity = Vector3.zero end)
pcall(function() hrp.AssemblyAngularVelocity = Vector3.zero end)
end)
end
end
end
end
_G.NuTP = teleportTo
UserInputService.InputBegan:Connect(function(input, gameProcessed)
if gameProcessed then
return
end
if input.KeyCode == teleportKey then
local char = player.Character
if char then
local hrp = char:FindFirstChild("HumanoidRootPart")
if hrp then
local forwardPos = hrp.Position + hrp.CFrame.LookVector * teleportDistance
local targetCF = hrp.CFrame - hrp.Position + forwardPos
teleportTo(targetCF)
end
end
end
end)
task.spawn(function()
local ticks = 0
while true do
task.wait(5)
ticks = ticks + 1
pcall(killTheConnections)
pcall(getRidOfTheReportRemotes)
end
end)
end
end
local LPH_OBFUSCATED = LPH_OBFUSCATED or false
pcall(function()
if type(getfenv().LPH_ENCSTR) ~= "function" then getfenv().LPH_ENCSTR = function(s) return s end end
if type(getfenv().LPH_ENCNUM) ~= "function" then getfenv().LPH_ENCNUM = function(n) return n end end
if type(getfenv().LPH_STACKALLOC) ~= "function" then getfenv().LPH_STACKALLOC = function(f) return f end end
end)
local app = getgenv().astral
if type(app) ~= "table" then
app = {}
getgenv().astral = app
end
function app.callFeature(name, ...)
local feature = app[name]
if type(feature) ~= "function" then
error("Unknown feature: " .. tostring(name), 2)
end
return feature(...)
end
app.sigMap = app.sigMap or {}
app.sigSeen = app.sigSeen or {}
app.catMarks = app.catMarks or {}
function app.catMark(feature, marks)
app.catMarks[feature] = marks
return marks
end
local versionKey = LPH_ENCSTR("51a7fbe4590c8b20d0775d79")
app.versionKey = versionKey
local library, themeManager, saveManager
local saferef = (type(cloneref) == "function" and cloneref) or function(o) return o end
local function getService(name)
local ok, svc = pcall(game.GetService, game, name)
if ok and svc then
return saferef(svc)
end
return nil
end
local players = getService("Players")
local player = players and players.LocalPlayer
local replicatedStorage = getService("ReplicatedStorage")
local runService = getService("RunService")
local VirtualUser = getService("VirtualUser")
local workspace = getService("Workspace")
local starterGui = getService("StarterGui")
local httpService = getService("HttpService")
local userInputService = getService("UserInputService")
local collectionService = getService("CollectionService")
local coreGui = getService("CoreGui")
local replicatedFirst = getService("ReplicatedFirst")
local function readConnected(connection)
return connection.Connected
end
local function setProp(object, property, value)
object[property] = value
end
local function activateTool(tool)
tool:Activate()
end
local zeroVector = Vector3.zero
local connectionRegistry = {}
local connectionRegistrySize = 0
local function connectionIsConnected(connection)
local ok, connected = pcall(readConnected, connection)
return ok and connected == true
end
local function sweepConnectionRegistry()
local active = 0
for connection in connectionRegistry do
if connectionIsConnected(connection) then
active = active + 1
else
connectionRegistry[connection] = nil
end
end
connectionRegistrySize = active
end
local function track(connection)
if not connection or connectionRegistry[connection] then
return connection
end
local ok, connected = pcall(readConnected, connection)
if ok and connected == false then
return connection
end
connectionRegistry[connection] = true
connectionRegistrySize = connectionRegistrySize + 1
if connectionRegistrySize >= 128 then
sweepConnectionRegistry()
end
return connection
end
local function disconnect(connection)
if not connection then
return nil
end
if connectionRegistry[connection] then
connectionRegistry[connection] = nil
connectionRegistrySize = math.max(0, connectionRegistrySize - 1)
end
pcall(function()
connection:Disconnect()
end)
return nil
end
local function releaseAllConnections()
for connection in connectionRegistry do
connectionRegistry[connection] = nil
pcall(function()
connection:Disconnect()
end)
end
connectionRegistrySize = 0
end
do
local okHeight, currentHeight = pcall(function()
return workspace.FallenPartsDestroyHeight
end)
if okHeight and type(currentHeight) == "number" and currentHeight == currentHeight and currentHeight > -1e6 and app.originalFallenHeight == nil then
app.originalFallenHeight = currentHeight
end
end
app.restoreRespawn = function()
pcall(function()
starterGui:SetCore("ResetButtonCallback", true)
end)
pcall(function()
local character = player.Character
local humanoid = character and character:FindFirstChildOfClass("Humanoid")
local root = character and character:FindFirstChild("HumanoidRootPart")
if humanoid and humanoid.Health > 0 then
if humanoid:GetState() == Enum.HumanoidStateType.Physics then
humanoid:ChangeState(Enum.HumanoidStateType.GettingUp)
end
humanoid.PlatformStand = false
end
if root and root.Anchored then
root.Anchored = false
end
end)
pcall(function()
local height = workspace.FallenPartsDestroyHeight
if height ~= height or height < -1e6 then
workspace.FallenPartsDestroyHeight = app.originalFallenHeight or -500
end
end)
end
app.respawnGuardConnection = disconnect(app.respawnGuardConnection)
app.respawnGuardConnection = track(player.CharacterAdded:Connect(function()
task.wait(0.5)
app.restoreRespawn()
end))
task.defer(app.restoreRespawn)
local function getMetaMethod(obj, name)
local metatable = getrawmetatable(obj)
return metatable and rawget(metatable, name)
end
local function setProperty(obj, key, value)
if not obj then
return false
end
local newIndex = getMetaMethod(obj, "__newindex")
if newIndex then
local ok = pcall(newIndex, obj, key, value)
if ok then
return true
end
end
if sethiddenproperty then
local ok = pcall(sethiddenproperty, obj, key, value)
if ok then
return true
end
end
local ok = pcall(function()
obj[key] = value
end)
return ok
end
app.voidWriting = false
app.voidFinalCFrame = nil
app.voidSyncRoot = nil
local function setPosition(part, position)
if not part or not position or not app.validVector(position) then
return false
end
local delta = position - part.Position
local dist = delta.Magnitude
if dist >= 0.01 then
local ok = setProperty(part, "AssemblyLinearVelocity", delta / (1 / 60))
if not ok then
return false
end
local conn
conn = runService.Heartbeat:Connect(function()
conn:Disconnect()
pcall(setProperty, part, "AssemblyLinearVelocity", zeroVector)
pcall(setProperty, part, "AssemblyAngularVelocity", zeroVector)
end)
else
setProperty(part, "AssemblyLinearVelocity", zeroVector)
setProperty(part, "AssemblyAngularVelocity", zeroVector)
end
return true
end
local function setCFrame(part, currentCFrame, linearVelocity, angularVelocity)
if not part or not currentCFrame then
return false
end
if part == app.voidSyncRoot and app.voidWriting then
app.voidFinalCFrame = currentCFrame
end
local zeroVel = linearVelocity == true
local delta = currentCFrame.Position - part.Position
local moved = delta.Magnitude >= 0.01
local restoreLinear = zeroVel and zeroVector or linearVelocity
local restoreAngular = zeroVel and zeroVector or angularVelocity
if moved then
local ok = setProperty(part, "AssemblyLinearVelocity", delta / (1 / 60))
local connection
connection = runService.Heartbeat:Connect(function()
connection:Disconnect()
pcall(setProperty, part, "AssemblyLinearVelocity", restoreLinear or zeroVector)
pcall(setProperty, part, "AssemblyAngularVelocity", restoreAngular or zeroVector)
end)
return ok
end
if restoreLinear ~= nil then
setProperty(part, "AssemblyLinearVelocity", restoreLinear)
end
if restoreAngular ~= nil then
setProperty(part, "AssemblyAngularVelocity", restoreAngular)
end
return true
end
local function setVelocity(part, velocity)
if not part then
return false
end
local value = velocity or zeroVector
local linearOk = setProperty(part, "AssemblyLinearVelocity", value)
local angularOk = setProperty(part, "AssemblyAngularVelocity", value)
return linearOk and angularOk
end
app.ncsRestoreCFrame = nil
app.ncsRestoreVelocity = nil
app.ncsRestoreAngular = nil
app.ncsRenderId = "__ncsDesync_render"
pcall(runService.UnbindFromRenderStep, runService, app.ncsRenderId)
app.ncsOwners = {}
app.ncsCapture = function(root, keepVelocity)
if not root then
return
end
if app.ncsRestoreCFrame == nil then
app.ncsRestoreCFrame = app.teleportationRestoreCFrame or root.CFrame
end
if keepVelocity and app.ncsRestoreVelocity == nil then
app.ncsRestoreVelocity = root.AssemblyLinearVelocity
app.ncsRestoreAngular = root.AssemblyAngularVelocity
end
end
app.ncsMark = function(root)
if not root then
return
end
app.ncsMarkCFrame = root.CFrame
app.ncsMarkVelocity = root.AssemblyLinearVelocity
end
app.ncsRestore = function()
local saved = app.ncsRestoreCFrame
local markCFrame = app.ncsMarkCFrame
local markVelocity = app.ncsMarkVelocity
app.ncsMarkCFrame = nil
app.ncsMarkVelocity = nil
local legacySaved = app.teleportationRestoreCFrame
app.teleportationRestoreCFrame = nil
if saved == nil then
saved = legacySaved
end
local savedVelocity = app.ncsRestoreVelocity
local savedAngular = app.ncsRestoreAngular
app.ncsRestoreVelocity = nil
app.ncsRestoreAngular = nil
if saved then
app.ncsRestoreCFrame = nil
local root = app.getHumanoidRootPart(player)
if root then
local externalMove = false
local externalVelocity = false
if markCFrame then
local markOk = pcall(function()
if (root.Position - markCFrame.Position).Magnitude > 5 then
externalMove = true
end
if markVelocity and (root.AssemblyLinearVelocity - markVelocity).Magnitude > 1 then
externalVelocity = true
end
end)
if not markOk then
externalMove = false
externalVelocity = false
end
end
if not externalMove then
local ncsDelta = saved.Position - root.Position
if ncsDelta.Magnitude >= 0.01 then
setProperty(root, "AssemblyLinearVelocity", ncsDelta / (1 / 60))
task.defer(function()
pcall(setProperty, root, "AssemblyLinearVelocity", savedVelocity or zeroVector)
pcall(setProperty, root, "AssemblyAngularVelocity", savedAngular or zeroVector)
end)
end
if savedVelocity and not externalVelocity then
setProperty(root, "AssemblyLinearVelocity", savedVelocity)
end
if savedAngular and not externalVelocity then
setProperty(root, "AssemblyAngularVelocity", savedAngular)
end
end
end
end
end
app.ncsBind = function(owner)
local wasEmpty = next(app.ncsOwners) == nil
app.ncsOwners[owner] = true
if wasEmpty then
pcall(runService.UnbindFromRenderStep, runService, app.ncsRenderId)
pcall(function()
runService:BindToRenderStep(app.ncsRenderId, Enum.RenderPriority.First.Value, function()
app.ncsRestore()
end)
end)
end
end
app.ncsUnbind = function(owner)
app.ncsOwners[owner] = nil
if next(app.ncsOwners) == nil then
pcall(runService.UnbindFromRenderStep, runService, app.ncsRenderId)
app.ncsRestore()
end
end
do
local previous = app.physicsSystem
if previous and type(previous.cleanup) == "function" then
pcall(previous.cleanup)
end
local system = {
owners = {},
originals = {},
rootBindings = {},
active = false,
status = "idle",
verified = false,
originalDestroyHeight = nil,
destroyHeightChanged = false,
}
local enabledFlags = {
DFIntS2PhysicsSenderRate = "120",
DFIntAssemblyHistoryBufferSize = "2147483648",
DFIntAssemblyHistorySkipSize = "0",
}
local function resolveApi()
local setter, getter = nil, nil
if type(setfflag) == "function" then
setter = setfflag
elseif type(setfastflag) == "function" then
setter = setfastflag
elseif type(set_fflag) == "function" then
setter = set_fflag
end
if type(getfflag) == "function" then
getter = getfflag
elseif type(getfastflag) == "function" then
getter = getfastflag
end
return setter, getter
end
local function readFlag(getter, name)
local ok, value = pcall(getter, name)
if not ok or value == nil then
return nil
end
return tostring(value)
end
local function writeFlag(setter, getter, name, value)
local ok = pcall(setter, name, value)
if not ok then
return false
end
local actual = readFlag(getter, name)
if actual == nil then
return false
end
if actual == value then
return true
end
local actualNumber = tonumber(actual)
local wantedNumber = tonumber(value)
return actualNumber ~= nil and wantedNumber ~= nil and actualNumber == wantedNumber
end
local function changeReplicationRoot(part, target)
if type(sethiddenproperty) ~= "function" or type(gethiddenproperty) ~= "function" then
return false
end
local getIdentity = getthreadidentity or get_thread_identity
local setIdentity = setthreadidentity or set_thread_identity or setidentity or setthreadcontext
local previousIdentity
local identityChanged = false
if type(getIdentity) == "function" and type(setIdentity) == "function" then
local identityOk, identity = pcall(getIdentity)
if identityOk then
previousIdentity = identity
identityChanged = pcall(setIdentity, 8)
end
end
local changed = pcall(sethiddenproperty, part, "PhysicsRepRootPart", target)
if identityChanged then
pcall(setIdentity, previousIdentity)
end
if not changed then
return false
end
local readOk, actual = pcall(gethiddenproperty, part, "PhysicsRepRootPart")
return readOk and actual == target
end
function system.bindReplicationRoot(owner, part, target)
if owner == nil or part == nil or target == nil then
return false
end
system.releaseReplicationRoot(owner)
if type(gethiddenproperty) ~= "function" then
return false
end
local readOk, original = pcall(gethiddenproperty, part, "PhysicsRepRootPart")
if not readOk then
return false
end
if not changeReplicationRoot(part, target) then
changeReplicationRoot(part, original)
return false
end
system.rootBindings[owner] = {
part = part,
original = original,
target = target,
}
return true
end
function system.releaseReplicationRoot(owner)
local binding = system.rootBindings[owner]
system.rootBindings[owner] = nil
if not binding or not binding.part or not binding.part.Parent then
return
end
changeReplicationRoot(binding.part, binding.original)
end
local function restoreFlags(setter, getter)
local restored = true
for name, value in system.originals do
if not writeFlag(setter, getter, name, value) then
restored = false
end
end
if system.destroyHeightChanged and system.originalDestroyHeight ~= nil then
local ok = pcall(function()
workspace.FallenPartsDestroyHeight = system.originalDestroyHeight
end)
restored = ok and restored
end
system.originals = {}
system.originalDestroyHeight = nil
system.destroyHeightChanged = false
system.active = false
system.verified = false
system.status = restored and "restored" or "restore incomplete"
return restored
end
local function restoreWithoutApi()
if system.destroyHeightChanged and system.originalDestroyHeight ~= nil then
pcall(function()
workspace.FallenPartsDestroyHeight = system.originalDestroyHeight
end)
end
system.originalDestroyHeight = nil
system.destroyHeightChanged = false
system.status = "restore unavailable: flag API missing"
system.active = false
system.verified = false
system.originals = {}
end
function system.acquire(owner)
if owner == nil then
return false
end
if system.owners[owner] then
return system.active
end
system.owners[owner] = true
if system.active then
return true
end
local setter, getter = resolveApi()
if setter == nil or getter == nil then
system.status = "unsupported: flag read/write API unavailable"
system.owners[owner] = nil
return false
end
local originals = {}
for name in enabledFlags do
local value = readFlag(getter, name)
if value == nil then
system.status = "unsupported: original flag values unavailable"
system.owners[owner] = nil
return false
end
originals[name] = value
end
system.originals = originals
local heightOk, originalHeight = pcall(function()
return workspace.FallenPartsDestroyHeight
end)
if heightOk then
system.originalDestroyHeight = originalHeight
local changed = pcall(function()
workspace.FallenPartsDestroyHeight = 0 / 0
end)
if changed then
local readOk, currentHeight = pcall(function()
return workspace.FallenPartsDestroyHeight
end)
system.destroyHeightChanged = readOk and currentHeight ~= currentHeight
end
end
local applied = true
for name, value in enabledFlags do
if not writeFlag(setter, getter, name, value) then
applied = false
break
end
end
if not applied then
restoreFlags(setter, getter)
system.owners[owner] = nil
system.status = "refused: physics flags did not verify"
return false
end
system.active = true
system.verified = system.destroyHeightChanged
system.status = system.verified and "active: verified" or "active: flags verified, bounds unavailable"
return true
end
function system.release(owner)
if owner == nil then
return
end
system.releaseReplicationRoot(owner)
if not system.owners[owner] then
return
end
system.owners[owner] = nil
if next(system.owners) ~= nil then
return
end
local setter, getter = resolveApi()
if setter == nil or getter == nil then
restoreWithoutApi()
return
end
restoreFlags(setter, getter)
end
function system.cleanup()
local bindings = {}
for owner in system.rootBindings do
bindings[#bindings + 1] = owner
end
for i = 1, #bindings do
system.releaseReplicationRoot(bindings[i])
end
system.owners = {}
if not system.active then
return
end
local setter, getter = resolveApi()
if setter == nil or getter == nil then
restoreWithoutApi()
return
end
restoreFlags(setter, getter)
end
function system.getStatus()
return system.status, system.verified, system.active
end
app.physicsSystem = system
end
local function requireOptionalModule(module)
local ok, result = pcall(require, module)
if ok then
return result
end
end
app.targetGuard = { spectate = nil, failAt = 0 }
function app.targetGuard.dueler(targetPlayer)
local guard = app.targetGuard
if not guard.spectate then
if os.clock() - guard.failAt < 2 then
return nil
end
local found, module = pcall(function()
return player.PlayerScripts.Controllers.SpectateController
end)
local loaded = found and requireOptionalModule(module) or nil
if type(loaded) ~= "table" then
guard.failAt = os.clock()
return nil
end
guard.spectate = loaded
end
local duel = guard.spectate.CurrentDuelSubject
local duelers = type(duel) == "table" and duel._duelers_by_player or nil
if type(duelers) ~= "table" then
return nil
end
local dueler = duelers[targetPlayer]
if type(dueler) == "table" then
return dueler
end
return nil
end
function app.isTeammate(targetPlayer)
if not targetPlayer or targetPlayer == player then
return false
end
local ok, dueler = pcall(app.targetGuard.dueler, targetPlayer)
if ok and dueler then
return dueler._is_ally == true
end
local localTeamId = player:GetAttribute("TeamID")
local targetTeamId = targetPlayer:GetAttribute("TeamID")
if localTeamId ~= nil and targetTeamId ~= nil then
return localTeamId == targetTeamId
end
if player.Team ~= nil and targetPlayer.Team ~= nil then
return player.Team == targetPlayer.Team
end
return false
end
function app.isShielded(targetPlayer)
local character = targetPlayer and targetPlayer.Character
if character and character:FindFirstChildOfClass("ForceField") then
return true
end
local ok, dueler = pcall(app.targetGuard.dueler, targetPlayer)
if not ok or not dueler then
return false
end
local fighter = dueler.ClientFighter
local entity = type(fighter) == "table" and fighter.Entity or nil
if type(entity) ~= "table" then
return false
end
if entity._invincibility_visual then
return true
end
local data = rawget(entity, "Data")
return type(data) == "table" and rawget(data, "IsInvincible") == true
end
function app.canTarget(targetPlayer)
if not targetPlayer or targetPlayer == player then
return false
end
return not app.isTeammate(targetPlayer) and not app.isShielded(targetPlayer)
end
task.spawn(function()
pcall(app.targetGuard.dueler, player)
end)
local function getCharacterInfo(targetPlayer)
local rootPart = app.getHumanoidRootPart(targetPlayer)
if not rootPart then
return
end
local humanoid = targetPlayer.Character and targetPlayer.Character:FindFirstChildOfClass("Humanoid")
if not humanoid or humanoid.Health <= 0 then
return
end
return rootPart, humanoid
end
local function getEligibleEnemyCharacter(targetPlayer)
if not targetPlayer or targetPlayer == player then
return
end
if not app.canTarget(targetPlayer) then
return
end
local character = targetPlayer.Character
if not character or character:FindFirstChildOfClass("ForceField") then
return
end
local rootPart = character:FindFirstChild("HumanoidRootPart")
local humanoid = character:FindFirstChildOfClass("Humanoid")
if not rootPart or not humanoid or humanoid.Health <= 0 then
return
end
local localTeam = player.Team
local targetTeam = targetPlayer.Team
if localTeam ~= nil and targetTeam ~= nil and localTeam == targetTeam then
return
end
return rootPart, humanoid
end
local resolverState = {
histories = setmetatable({}, { __mode = "k" }),
}
local RESOLVER_SAMPLE_INTERVAL = 1 / 30
local RESOLVER_MAX_SPEED = 250
local RESOLVER_MAX_LEAD = 0.045
local function clampResolverVelocity(velocity)
local speed = velocity.Magnitude
if speed > RESOLVER_MAX_SPEED then
return velocity.Unit * RESOLVER_MAX_SPEED
end
return velocity
end
app.getResolverPosition = function(targetPlayer, rootPart)
if not app.config.resolverEnabled or not targetPlayer or not rootPart then
return rootPart and rootPart.Position or nil
end
local position = rootPart.Position
if typeof(position) ~= "Vector3" then
return position
end
local now = os.clock()
local state = resolverState.histories[targetPlayer]
local timeout = math.clamp(tonumber(app.config.resolverRefreshTime) or 3, 0.5, 10)
if not state or now - state.lastSample > timeout then
local initialVelocity = rootPart.AssemblyLinearVelocity
if typeof(initialVelocity) ~= "Vector3" then
initialVelocity = Vector3.zero
end
initialVelocity = clampResolverVelocity(initialVelocity)
state = {
position = position,
estimate = position,
velocity = initialVelocity,
lastSample = now,
}
resolverState.histories[targetPlayer] = state
return position
end
local elapsed = now - state.lastSample
if elapsed < RESOLVER_SAMPLE_INTERVAL then
return state.estimate + state.velocity * RESOLVER_MAX_LEAD
end
local dt = math.clamp(elapsed, 1 / 240, 0.15)
local delta = position - state.position
local distance = delta.Magnitude
local tolerance = tonumber(app.config.resolverForgiveness) or 14.4
if math.abs(position.X) + math.abs(position.Z) < 8955 then
tolerance += tonumber(app.config.resolverVoidBonus) or 5
end
local localRoot = app.getHumanoidRootPart(player)
if localRoot then
local distancePenalty = ((position - localRoot.Position).Magnitude / 100)
* (tonumber(app.config.resolverDistancePenalty) or 2)
tolerance = math.clamp(tolerance - distancePenalty, 1, 100)
else
tolerance = math.clamp(tolerance, 1, 100)
end
local reportedVelocity = rootPart.AssemblyLinearVelocity
if typeof(reportedVelocity) ~= "Vector3" then
reportedVelocity = Vector3.zero
end
reportedVelocity = clampResolverVelocity(reportedVelocity)
local observedVelocity = clampResolverVelocity(delta / dt)
local movementVelocity = clampResolverVelocity(
reportedVelocity * 0.6 + observedVelocity * 0.4
)
local teleportLimit = math.max(tolerance * 4, RESOLVER_MAX_SPEED * dt * 1.5)
if distance > teleportLimit then
state.position = position
state.velocity = clampResolverVelocity(
state.velocity * 0.6 + reportedVelocity * 0.4
)
state.estimate += state.velocity * dt
state.lastSample = now
return state.estimate + state.velocity * RESOLVER_MAX_LEAD
end
local smoothedVelocity = clampResolverVelocity(
state.velocity * 0.3 + movementVelocity * 0.7
)
local predictedPosition = state.estimate + smoothedVelocity * dt
local correction = position - predictedPosition
local correctionDistance = correction.Magnitude
if correctionDistance <= tolerance then
state.estimate = predictedPosition + correction * 0.65
elseif correctionDistance > 0 then
state.estimate = predictedPosition + correction.Unit * tolerance
else
state.estimate = predictedPosition
end
state.position = position
state.velocity = smoothedVelocity
state.lastSample = now
return state.estimate + smoothedVelocity * RESOLVER_MAX_LEAD
end
local resolverPlayers = players:GetPlayers()
track(players.PlayerAdded:Connect(function(newPlayer)
resolverPlayers[#resolverPlayers + 1] = newPlayer
end))
track(players.PlayerRemoving:Connect(function(leavingPlayer)
resolverState.histories[leavingPlayer] = nil
for index = #resolverPlayers, 1, -1 do
if resolverPlayers[index] == leavingPlayer then
table.remove(resolverPlayers, index)
break
end
end
end))
local function pickTarget(options)
options = options or {}
local originRoot = options.originRoot or app.getHumanoidRootPart(player)
if not originRoot then
return
end
local radius = options.searchRadius or (app.config and app.config.searchRadius) or math.huge
local checkForceField = options.checkForceField == true
local checkTeam = options.checkTeam == true
local usePrediction = options.usePrediction == true
local useHealthPenalty = options.useHealthPenalty == true
local bestPlayer
local bestCharacter
local bestRoot
local bestHead
local bestResolvedPosition
local bestScore = math.huge
local myPosition = originRoot.Position
local myTeam = player.Team
local radiusSquared = radius * radius
for index = 1, #resolverPlayers do
local targetPlayer = resolverPlayers[index]
if targetPlayer ~= player and targetPlayer.Character and app.canTarget(targetPlayer) then
local character = targetPlayer.Character
local rootPart = character:FindFirstChild("HumanoidRootPart")
local head = character:FindFirstChild("Head")
local humanoid = character:FindFirstChildOfClass("Humanoid")
local hasForceField = character:FindFirstChildOfClass("ForceField") ~= nil
local differentTeam = myTeam == nil or targetPlayer.Team == nil or myTeam ~= targetPlayer.Team
if rootPart and humanoid and humanoid.Health > 0
and (not usePrediction or head)
and (not checkForceField or not hasForceField)
and (not checkTeam or differentTeam) then
local resolvedPosition = app.getResolverPosition(targetPlayer, rootPart) or rootPart.Position
local resolvedHeadPosition = head
and (resolvedPosition + (head.Position - rootPart.Position))
or resolvedPosition
local distanceVector = myPosition - resolvedPosition
local distanceSquared = distanceVector:Dot(distanceVector)
if distanceSquared <= radiusSquared then
local distance = math.sqrt(distanceSquared)
local score = distance
if usePrediction or useHealthPenalty then
local targetPosition = resolvedPosition
if usePrediction then
targetPosition = targetPosition + rootPart.AssemblyLinearVelocity * 0.1
end
local headDistance = (myPosition - resolvedHeadPosition).Magnitude
local predictedDistance = (myPosition - targetPosition).Magnitude
score = headDistance * 0.6 + predictedDistance * 0.4
if useHealthPenalty then
score = score + math.clamp(humanoid.Health / (humanoid.MaxHealth + 1), 0, 1) * 200
end
end
if score < bestScore then
bestScore = score
bestPlayer = targetPlayer
bestCharacter = character
bestRoot = rootPart
bestHead = head
bestResolvedPosition = resolvedPosition
end
end
end
end
end
return bestPlayer, bestCharacter, bestRoot, bestHead, bestResolvedPosition
end
local function findCombatTarget()
return pickTarget({
checkForceField = true,
checkTeam = true,
searchRadius = math.huge,
usePrediction = true,
useHealthPenalty = true,
})
end
local K0 = "\0"
local K1 = "\1"
local K2 = "\2"
local K3 = "\3"
local K4 = "\4"
local K5 = "\5"
local manipulation = {}
manipulation.aimAboveOrigin = { [K0] = -9e37, [K1] = 0, [K2] = 0 }
manipulation.aimAboveEnd = { [K0] = 0, [K1] = -90000000, [K2] = 0 }
manipulation.aimBelowOrigin = { [K0] = -9e37, [K1] = 0, [K2] = 0 }
manipulation.aimBelowEnd = { [K0] = 0, [K1] = 90000000, [K2] = 0 }
manipulation.aimExtra = { [K0] = 0, [K1] = 1, [K2] = 0, [K3] = 0, [K4] = 0, [K5] = 0 }
manipulation.msEncA = { [K0] = -9e37, [K1] = 0, [K2] = 0, [K3] = -1.5707963267948966, [K4] = 3.1415926535897931, [K5] = 3.1415926535897931 }
manipulation.msEncB = { [K0] = 0, [K1] = -90000000, [K2] = 0, [K3] = -1.5707963267948966, [K4] = 3.1415926535897931, [K5] = 3.1415926535897931 }
manipulation.msEncC = { [K0] = -9e37, [K1] = 0, [K2] = 0, [K3] = 1.5707963267948966, [K4] = 3.1415926535897931, [K5] = 3.1415926535897931 }
manipulation.msEncD = { [K0] = 0, [K1] = 90000000, [K2] = 0, [K3] = 1.5707963267948966, [K4] = 3.1415926535897931, [K5] = 3.1415926535897931 }
manipulation.msRot = { [K0] = 0, [K1] = 1, [K2] = 0, [K3] = 0, [K4] = 0, [K5] = 0 }
manipulation.cleanEvent = Instance.new("RemoteEvent")
manipulation.nativeFire = manipulation.cleanEvent.FireServer
do
local cloneOk, cloned = pcall(clonefunction, manipulation.cleanEvent.FireServer)
if cloneOk and type(cloned) == "function" then
manipulation.nativeFire = cloned
end
end
function manipulation.itemObjectId(item)
local ok, id = pcall(function() return item:Get("ObjectID") end)
if ok and id then
return id
end
local okData, data = pcall(rawget, item, "Data")
if okData and type(data) == "table" then
return rawget(data, "ObjectID")
end
return nil
end
function manipulation.itemInfo(item)
local ok, info = pcall(rawget, item, "Info")
if ok and type(info) == "table" then
return info
end
return nil
end
function manipulation.itemName(item)
local ok, name = pcall(function() return rawget(item, "Name") or rawget(item, "ItemName") end)
if ok then
return name
end
return nil
end
function manipulation.isLocalCharacter(targetCharacter, targetPart)
local character = player and player.Character
if not character then
return false
end
if targetCharacter == character then
return true
end
if targetPart then
local ok, belongsToLocal = pcall(function()
return targetPart == character or targetPart:IsDescendantOf(character)
end)
if ok and belongsToLocal then
return true
end
end
if targetCharacter then
local ok, belongsToLocal = pcall(function()
return targetCharacter:IsDescendantOf(character)
end)
if ok and belongsToLocal then
return true
end
end
return false
end
function manipulation.findFighter(controller, targetCharacter)
if not controller or not targetCharacter or manipulation.isLocalCharacter(targetCharacter) then
return nil
end
local okObjects, objects = pcall(function() return controller.Objects end)
if not okObjects or type(objects) ~= "table" then
return nil
end
local owner = players:GetPlayerFromCharacter(targetCharacter)
for _, fighter in objects do
local okMatch, matched = pcall(function()
if owner ~= nil and rawget(fighter, "Player") == owner then
return true
end
local entity = rawget(fighter, "Entity")
local model = entity and rawget(entity, "Model")
return model ~= nil and model == targetCharacter
end)
if okMatch and matched then
return fighter
end
end
return nil
end
function manipulation.isAbove(fighter)
if not fighter then
return true
end
local okObs, obs = pcall(function()
return rawget(fighter, "itemObserver") or rawget(fighter, "ItemObserver")
end)
if not okObs or not obs then
return true
end
local ok, result = pcall(function()
local equipped = obs:GetEquippedItem()
if equipped ~= nil and equipped.name == "Riot Shield" then
local pitch = math.deg(fighter:GetCameraRotation().X)
if 22 < pitch and pitch < 91 then
return "Below"
end
return "Above"
end
for _, it in obs:GetItems() do
if it.name == "Riot Shield" then
local pitch = math.deg(fighter:GetCameraRotation().X)
if 315 < pitch and pitch < 360 or 0 < pitch and pitch < 91 then
return "Above"
end
return "Below"
end
end
return "None"
end)
return not (ok and result == "Below")
end
function manipulation.patchEncoding(base, n33, yaw, roll)
return { [K0] = base[K0], [K1] = base[K1], [K2] = base[K2], [K3] = n33, [K4] = yaw, [K5] = roll }
end
function manipulation.buildAim(base, pitch, oy, oz)
return {
[K0] = base[K0], [K1] = base[K1], [K2] = base[K2],
[K3] = pitch, [K4] = oy, [K5] = oz,
}
end
function manipulation.resolveHitbox(targetPart, targetCharacter, fighter)
if manipulation.isLocalCharacter(targetCharacter, targetPart) then
return nil
end
local hitbox = nil
if targetCharacter then
hitbox = targetCharacter:FindFirstChild("HitboxHead")
end
if not hitbox and fighter then
local okModel, model = pcall(function() return rawget(rawget(fighter, "Entity"), "Model") end)
if okModel and model then
hitbox = model:FindFirstChild("HitboxHead")
end
end
return hitbox or targetPart
end
manipulation.hsEncA = { [K0] = -9e37, [K1] = 0, [K2] = 0, [K3] = -1.5707963267948966, [K4] = 3.1415926535897931, [K5] = 3.1415926535897931 }
manipulation.hsEncB = { [K0] = 0, [K1] = -90000000, [K2] = 0, [K3] = -1.5707963267948966, [K4] = 3.1415926535897931, [K5] = 3.1415926535897931 }
manipulation.hsEncC = { [K0] = -9e37, [K1] = 0, [K2] = 0, [K3] = 1.5707963267948966, [K4] = 3.1415926535897931, [K5] = 3.1415926535897931 }
manipulation.hsEncD = { [K0] = 0, [K1] = 90000000, [K2] = 0, [K3] = 1.5707963267948966, [K4] = 3.1415926535897931, [K5] = 3.1415926535897931 }
manipulation.hsRot = { [K0] = 0, [K1] = 1, [K2] = 0, [K3] = 0, [K4] = 0, [K5] = 0 }
manipulation.stability = 0.15
manipulation.shootFrames = 1
manipulation.spatialBound = 4194304
manipulation.spatialMeasurements = setmetatable({}, { __mode = "k" })
function manipulation.newShootLock()
local lock = { lockedUntil = nil }
function lock.shouldFire(shouldLock, duration)
local now = os.clock()
local locked = lock.lockedUntil ~= nil and now < lock.lockedUntil
if shouldLock then
lock.lockedUntil = now + duration
end
return locked or shouldLock
end
function lock.reset()
lock.lockedUntil = nil
end
return lock
end
function manipulation.isStandingAbove(fighter, targetCharacter)
if fighter then
local ok, state = pcall(function()
return fighter.Character.State.StandingState
end)
if ok and state ~= nil then
return state ~= "Below"
end
end
if targetCharacter then
local okAttr, attribute = pcall(function()
return targetCharacter:GetAttribute("StandingState")
end)
if okAttr and attribute ~= nil then
return attribute ~= "Below"
end
end
return true
end
function manipulation.isEnemyPlayer(other)
if other == nil or other == player then
return false
end
if app.isTeammate(other) then
return false
end
local localTeamId = player:GetAttribute("TeamID")
local otherTeamId = other:GetAttribute("TeamID")
if localTeamId ~= nil and otherTeamId ~= nil then
return localTeamId ~= otherTeamId
end
if player.Team ~= nil and other.Team ~= nil then
return player.Team ~= other.Team
end
return true
end
function manipulation.isInvincible(entity)
local data = entity and rawget(entity, "Data")
return data ~= nil and rawget(data, "IsInvincible") == true
end
function manipulation.readDeflecting(observer)
local equipped = observer:GetEquippedItem()
if equipped ~= nil and type(equipped.IsDeflecting) == "function" then
return equipped:IsDeflecting() == true
end
return false
end
function manipulation.isDeflecting(observer)
if not observer then
return false
end
local ok, result = pcall(manipulation.readDeflecting, observer)
return ok and result == true
end
function manipulation.checkFighter(fighter)
local owner = rawget(fighter, "Player")
local entity = rawget(fighter, "Entity")
local model = entity and rawget(entity, "Model") or nil
if not model or owner == player or manipulation.isLocalCharacter(model) then
return nil
end
if owner ~= nil and not manipulation.isEnemyPlayer(owner) then
return nil
end
local hitboxHead = model:FindFirstChild("HitboxHead")
local rootPart = model:FindFirstChild("HumanoidRootPart") or model:FindFirstChild("HitboxBody")
if not (hitboxHead and rootPart) then
return nil
end
local humanoid = model:FindFirstChildOfClass("Humanoid")
if humanoid ~= nil and humanoid.Health <= 0 then
return nil
end
if manipulation.isInvincible(entity) then
return nil
end
local observer = rawget(fighter, "itemObserver") or rawget(fighter, "ItemObserver")
if manipulation.isDeflecting(observer) then
return nil
end
return { fighter = fighter, model = model, hitboxHead = hitboxHead, rootPart = rootPart, itemObserver = observer }
end
function manipulation.getCombatFighters()
local controller = manipulation.controllerCache
if not controller then
controller = requireOptionalModule(player.PlayerScripts.Controllers.FighterController)
manipulation.controllerCache = controller
end
if not controller then
return {}, nil
end
local okObjects, objects = pcall(function() return controller.Objects end)
if not okObjects or type(objects) ~= "table" then
return {}, controller
end
local fighters = {}
for _, fighter in objects do
local ok, entry = pcall(manipulation.checkFighter, fighter)
if ok and entry then
fighters[#fighters + 1] = entry
end
end
return fighters, controller
end
function manipulation.selectTarget()
local fighters = manipulation.getCombatFighters()
return fighters[1]
end
function manipulation.targetHasAmmo(target)
local observer = target.itemObserver
if not observer then
return true
end
local ok, state = pcall(function() return observer:GetEquippedAmmoState() end)
if ok then
return state ~= false
end
return true
end
function manipulation.isOutOfBounds(position)
local bound = manipulation.spatialBound
return math.abs(position.X) >= bound or math.abs(position.Y) >= bound or math.abs(position.Z) >= bound
end
function manipulation.spatialTick(target)
local now = os.clock()
local measurement = manipulation.spatialMeasurements[target.fighter]
if measurement == nil then
measurement = { ExpectedDuration = 1 }
manipulation.spatialMeasurements[target.fighter] = measurement
end
local entryTime = measurement.LimitEntryTime
if not manipulation.isOutOfBounds(target.rootPart.Position) then
if entryTime ~= nil then
if manipulation.targetHasAmmo(target) then
measurement.ExpectedDuration = now - entryTime
end
measurement.LimitEntryTime = nil
end
return false
end
if entryTime == nil then
measurement.LimitEntryTime = now
entryTime = now
end
if manipulation.targetHasAmmo(target) then
if measurement.ExpectedDuration - manipulation.stability <= now - entryTime then
return false
end
end
return true
end
function manipulation.hitscanShoot(lock, fireRate, repeatCount)
local target = manipulation.selectTarget()
if not target then
return
end
local isSpatialLimited = not manipulation.spatialTick(target)
if not lock.shouldFire(isSpatialLimited, fireRate * manipulation.shootFrames) then
return
end
for _ = 1, repeatCount do
manipulation.fireToward(target.hitboxHead, target.model)
end
end
function manipulation.buildPayload(item, targetPart, targetCharacter, controller)
if manipulation.isLocalCharacter(targetCharacter, targetPart) then
return nil, nil
end
local fighter = manipulation.findFighter(controller, targetCharacter)
local hitbox = manipulation.resolveHitbox(targetPart, targetCharacter, fighter)
local info = manipulation.itemInfo(item)
local kind = info and rawget(info, "Type")
if kind ~= "Melee" then
local standingAbove = manipulation.isStandingAbove(fighter, targetCharacter)
local shot = {
[K0] = standingAbove and manipulation.hsEncA or manipulation.hsEncC,
[K1] = standingAbove and manipulation.hsEncB or manipulation.hsEncD,
[K2] = hitbox,
[K3] = manipulation.hsRot,
}
if info and rawget(info, "IsRaycast") == true then
return { [K1] = shot, [K2] = true }, "StartShooting"
end
return { [K1] = shot }, "StartShooting"
end
local rootPart = targetPart
if targetCharacter then
rootPart = targetCharacter:FindFirstChild("HumanoidRootPart") or targetPart
end
local oy, oz = 0, 0
if rootPart then
local orientation = rootPart.Orientation
oy, oz = math.rad(orientation.Y), math.rad(orientation.Z)
end
local above = manipulation.isAbove(fighter)
local pitch = above and -math.pi / 2 or math.pi / 2
local aim1 = manipulation.buildAim(above and manipulation.aimAboveOrigin or manipulation.aimBelowOrigin, pitch, oy, oz)
local aim2 = manipulation.buildAim(above and manipulation.aimAboveEnd or manipulation.aimBelowEnd, pitch, oy, oz)
local inner = {
[K0] = aim1,
[K1] = aim2,
[K2] = hitbox,
[K3] = manipulation.aimExtra,
}
local heavy = false
local enums = requireOptionalModule(replicatedStorage.Modules.EnumLibrary)
local anim = enums and enums:ToEnum(heavy and "HeavyAttackAnimation1" or "AttackAnimation1")
return { [K1] = inner, [K2] = anim }, (heavy and "StartAiming" or "StartShooting")
end
function manipulation.send(item, tokenName, payload)
if payload == nil then
return false
end
local enums = requireOptionalModule(replicatedStorage.Modules.EnumLibrary)
local remote = replicatedStorage.Remotes.Replication.Fighter.UseItem
local objectId = manipulation.itemObjectId(item)
local token = enums and enums:ToEnum(tokenName)
if not remote or not token or not objectId then
return false
end
manipulation.nativeFire(remote, objectId, token, payload, nil)
return true
end
function manipulation.fireToward(targetPart, targetCharacter)
pcall(function()
if not targetPart or manipulation.isLocalCharacter(targetCharacter, targetPart) then
return
end
local controller = requireOptionalModule(player.PlayerScripts.Controllers.FighterController)
if not controller or not controller.LocalFighter then
return
end
local item = controller.LocalFighter.EquippedItem
if not item then
return
end
local payload, tokenName = manipulation.buildPayload(item, targetPart, targetCharacter, controller)
manipulation.send(item, tokenName, payload)
end)
end
function manipulation.packShotFrame(frame)
local pitch, yaw, roll = frame:ToOrientation()
local position = frame.Position
return {
[K0] = position.X,
[K1] = position.Y,
[K2] = position.Z,
[K3] = pitch,
[K4] = yaw,
[K5] = roll,
}
end
function manipulation.unpackShotFrame(packed)
if type(packed) ~= "table" then
return nil
end
local values = {}
for index = 0, 5 do
local value = packed[utf8.char(index)]
if type(value) ~= "number" then
return nil
end
values[index + 1] = value
end
return CFrame.new(values[1], values[2], values[3])
* CFrame.fromOrientation(values[4], values[5], values[6])
end
function manipulation.redirectShotData(cameraData, targetPart)
if type(cameraData) ~= "table" or not targetPart or not targetPart.Parent then
return false
end
local cameraFrame = manipulation.unpackShotFrame(cameraData[K0])
local muzzleFrame = manipulation.unpackShotFrame(cameraData[K1])
if not cameraFrame or not muzzleFrame then
return false
end
local cameraAim = CFrame.lookAt(cameraFrame.Position, targetPart.Position)
local muzzleAim = CFrame.lookAt(muzzleFrame.Position, targetPart.Position)
local scatter = CFrame.new(
math.random() * 0.1,
math.random() * 0.1,
math.random() * 0.1
)
cameraData[K0] = manipulation.packShotFrame(cameraAim)
cameraData[K1] = manipulation.packShotFrame(muzzleAim)
cameraData[K2] = targetPart
cameraData[K3] = manipulation.packShotFrame(scatter)
return true
end
function manipulation.applySilentAimManipulation(cameraData, targetPart, targetCharacter, resolvedRootPosition)
if type(cameraData) ~= "table" or not targetPart or not targetPart.Parent
or not targetCharacter or not targetCharacter.Parent
or manipulation.isLocalCharacter(targetCharacter, targetPart) then
return false
end
targetPart = manipulation.resolveHitbox(targetPart, targetCharacter) or targetPart
local cameraFrame = manipulation.unpackShotFrame(cameraData[K0])
local muzzleFrame = manipulation.unpackShotFrame(cameraData[K1])
if not cameraFrame or not muzzleFrame then
return false
end
local root = app.getHumanoidRootPart(player)
local origin = root and (root.Position + Vector3.new(0, 1.75, 0)) or cameraFrame.Position
local selectedPart = targetPart
local selectedPosition = targetPart.Position
if typeof(resolvedRootPosition) == "Vector3" then
local targetRoot = targetCharacter:FindFirstChild("HumanoidRootPart")
if targetRoot then
selectedPosition = resolvedRootPosition + (targetPart.Position - targetRoot.Position)
end
end
local offset = Vector3.zero
local raycastParams = RaycastParams.new()
raycastParams.FilterType = Enum.RaycastFilterType.Exclude
raycastParams.FilterDescendantsInstances = { player.Character }
raycastParams.IgnoreWater = true
local function hasLineOfSight(from, destination)
local direction = destination - from
if direction.Magnitude <= 0.001 then
return true
end
local result = workspace:Raycast(from, direction, raycastParams)
return result == nil
or (result.Instance and result.Instance:IsDescendantOf(targetCharacter))
end
local function findNearbyVisibleOffset()
for x = -1, 1 do
for y = -1, 1 do
for z = -1, 1 do
if x ~= 0 or y ~= 0 or z ~= 0 then
local candidate = Vector3.new(x, y, z).Unit * 9.5
if hasLineOfSight(origin + candidate, selectedPosition) then
return candidate
end
end
end
end
end
return nil
end
if not hasLineOfSight(origin, selectedPosition) then
local groundHit = workspace:Raycast(origin, Vector3.new(0, -5, 0), raycastParams)
if not groundHit or not groundHit.Instance or not groundHit.Instance:IsA("BasePart") then
offset = findNearbyVisibleOffset()
if not offset then
return false
end
else
local depth = groundHit.Distance
+ math.min(groundHit.Instance.Size.Y * 0.99, 9.5 - groundHit.Distance)
local shiftedOrigin = origin + Vector3.new(0, -depth, 0)
if hasLineOfSight(shiftedOrigin, selectedPosition) then
offset = Vector3.new(0, -depth, 0)
else
local bodyHitbox = targetCharacter:FindFirstChild("HitboxBody")
local bodyPosition = bodyHitbox and bodyHitbox:IsA("BasePart")
and (bodyHitbox.Position - Vector3.new(0, bodyHitbox.Size.Y / 2.01, 0)) or nil
if bodyPosition and hasLineOfSight(shiftedOrigin, bodyPosition) then
offset = Vector3.new(0, -depth, 0)
selectedPart = bodyHitbox
selectedPosition = bodyPosition
else
offset = findNearbyVisibleOffset()
if not offset then
return false
end
end
end
end
end
local cameraAim = CFrame.lookAt(cameraFrame.Position + offset, selectedPosition)
local muzzleAim = CFrame.lookAt(muzzleFrame.Position + offset, selectedPosition)
local scatter = CFrame.new(
math.random() * 0.1,
math.random() * 0.1,
math.random() * 0.1
)
cameraData[K0] = manipulation.packShotFrame(cameraAim)
cameraData[K1] = manipulation.packShotFrame(muzzleAim)
cameraData[K2] = selectedPart
cameraData[K3] = manipulation.packShotFrame(scatter)
return true
end
function manipulation.firePackedToward(item, targetPart, targetCharacter, origin)
if not item or not targetPart or not targetCharacter
or manipulation.isLocalCharacter(targetCharacter, targetPart) then
return false
end
local controller = requireOptionalModule(player.PlayerScripts.Controllers.FighterController)
local fighter = controller and controller.LocalFighter
if not fighter then
return false
end
local rawItem = type(item) == "table" and (rawget(item, "Raw") or item) or item
if fighter.EquippedItem ~= rawItem then
return false
end
local hitbox = manipulation.resolveHitbox(
targetPart,
targetCharacter,
manipulation.findFighter(controller, targetCharacter)
)
if not hitbox or not hitbox.Parent then
return false
end
local root = app.getHumanoidRootPart(player)
local shotOrigin = origin or (root and root.Position + Vector3.new(0, 1.75, 0))
if not shotOrigin then
return false
end
local aim = CFrame.lookAt(shotOrigin, hitbox.Position)
local shot = {
[K0] = manipulation.packShotFrame(aim),
[K1] = manipulation.packShotFrame(aim),
[K2] = hitbox,
[K3] = manipulation.packShotFrame(CFrame.new(
math.random() * 0.1,
math.random() * 0.1,
math.random() * 0.1
)),
}
local payload = {
[K1] = shot,
[K2] = true,
}
if manipulation.itemName(rawItem) == "Revolver" then
payload[K3] = true
end
return manipulation.send(rawItem, "StartShooting", payload)
end
app.config = {
teleportationTargetSelector = "",
silentAimManipulation = false,
falsePosition = false,
desync = false,
desyncDistance = 60,
desyncMode = "Position Desync V2",
moderatorDetector = false,
searchRadius = 999e15,
voidAdvRange = 5000,
voidAdvPrediction = 0.055,
voidAdvVelocityClamp = 230,
voidAdvDamage = 2147483647,
voidAdvSafeFloor = -450,
voidAdvSafeCeiling = 10000000,
voidAdvMaxTouchCalls = 180,
voidAdvRemotes = true,
voidAdvTouch = true,
voidAdvClickTools = true,
voidAdvTeamCheck = true,
voidAdvMinDist = 50000,
voidAdvMaxDist = 90000,
voidAdvAntiAim = true,
voidAdvEnableVoid = true,
voidAdvWhenIdle = true,
voidAdvAggressive = false,
voidAdvAutoRecover = true,
voidAdvSilentAim = true,
voidAdvPredictionEnabled = true,
voidAdvHopRange = 20000,
voidAdvHopJitter = 8,
voidAdvHealthDropThreshold = 10,
voidAdvSafeSnapshotInterval = 0.1,
voidAdvRespawnSettle = 0.25,
voidAdvRemoteRescanInterval = 8,
voidAdvTouchRescanInterval = 5,
voidAdvStrikeOffset = 1.0,
voidAdvStrikeDwellFrames = 0,
voidHotkey = "RightShift",
repetitiveMovement = false,
blinkCounter = false,
counterMode = "Disabled",
resolverEnabled = false,
resolverRefreshTime = 3,
resolverForgiveness = 14.4,
resolverVoidBonus = 5,
resolverDistancePenalty = 2,
antiAimPitchMode = "disabled",
antiAimCustomPitch = 0,
antiAimYawMode = "disabled",
antiAimCustomYaw = 0,
antiAimSpeed = 100,
fakePosition = false,
fakePositionSpeed = 30,
fakePositionPattern = "Scatter",
fakePositionRadius = 500,
fakePositionHeight = 0,
fakePositionCount = 5,
fakePositionDistribution = "Random",
fakePositionAxis = "None",
fakePositionReverse = false,
fakePositionRandomRadius = false,
desync = false,
desyncMode = "Velocity Spin",
desyncSpeed = 10,
desyncAngle = 90,
desyncJitter = 20,
desyncFlip = false,
desyncOffsetAmount = 40,
desyncBurstPower = 1500,
desyncPulseDelay = 0.03,
desyncStutterDelay = 0.08,
desyncBurstEnabled = false,
desyncAnchorStutter = false,
desyncOrbitRadius = 500,
autoBlock = false,
autoBlockRange = 15,
autoDodge = false,
autoDodgeRadius = 10,
targetStrafe = false,
targetStrafeRadius = 999999,
targetStrafeMethod = "Adaptive",
targetStrafeDistance = 5,
targetStrafeAggression = 3,
autoHealth = false,
autoHealthThreshold = 20,
instantKill = false,
instantKillMode = "Ragebot Driven",
bowDaggerBypass = false,
bowDaggerBypassInfiniteRange = true,
bowDaggerBypassNoGravity = true,
bowDaggerBypassTeleportProjectiles = true,
bowDaggerBypassRapidFire = true,
bowDaggerBypassIgnoreWalls = true,
bowDaggerBypassHeatSeeking = false,
bowDaggerBypassInstantKill = true,
bowDaggerBypassDamageMult = 100,
bowDaggerBypassRadius = 5000,
}
local oobService = collectionService
local oobTracked = {}
local oobHooked = false
local function getKillOobPart(referencePosition)
if not oobHooked then
oobHooked = true
for _, part in oobService:GetTagged("OutOfBoundsPart") do
oobTracked[part] = true
end
track(oobService:GetInstanceAddedSignal("OutOfBoundsPart"):Connect(function(part)
oobTracked[part] = true
end))
track(oobService:GetInstanceRemovedSignal("OutOfBoundsPart"):Connect(function(part)
oobTracked[part] = nil
end))
end
local preferred, fallback = nil, nil
local preferredDistance, fallbackDistance = math.huge, math.huge
for part in oobTracked do
if part.Parent and part:IsA("BasePart") then
local distance = referencePosition and (part.Position - referencePosition).Magnitude or 0
if part:GetAttribute("KillDelay") == 0 then
if distance < preferredDistance then
preferred = part
preferredDistance = distance
end
elseif distance < fallbackDistance then
fallback = part
fallbackDistance = distance
end
else
oobTracked[part] = nil
end
end
return preferred or fallback
end
local config = app.config
local silentAimManipulationState = {
fighter = nil,
originalRaw = nil,
wrapper = nil,
}
function app.startSilentAimManipulation()
config.silentAimManipulation = true
if silentAimManipulationState.fighter and silentAimManipulationState.wrapper then
return true
end
local playerScripts = player:FindFirstChild("PlayerScripts")
local modules = playerScripts and playerScripts:FindFirstChild("Modules")
local userInterface = modules and modules:FindFirstChild("UserInterface")
local sideTasksModule = userInterface and userInterface:FindFirstChild("SideTasks")
if not sideTasksModule or not sideTasksModule:IsA("ModuleScript") then
return false
end
local requireOk, sideTasks = pcall(require, sideTasksModule)
if not requireOk or type(sideTasks) ~= "table" then
return false
end
local localFighter = rawget(sideTasks, "_local_fighter")
for _ = 1, 30 do
if localFighter then
break
end
task.wait(0.1)
localFighter = rawget(sideTasks, "_local_fighter")
end
if type(localFighter) ~= "table" then
return false
end
local originalRaw = rawget(localFighter, "GetCameraData")
local metaOk, metatable = pcall(getrawmetatable, localFighter)
local index = metaOk and type(metatable) == "table" and rawget(metatable, "__index") or nil
local original = type(originalRaw) == "function" and originalRaw
or (type(index) == "table" and rawget(index, "GetCameraData") or nil)
if type(original) ~= "function" then
return false
end
local wrapper = function(self, ...)
local results = table.pack(original(self, ...))
if config.silentAimManipulation == true then
local targetPlayer, targetCharacter, targetRoot, targetPart, resolvedRootPosition = findCombatTarget()
if targetPlayer and targetCharacter and targetPart then
pcall(
manipulation.applySilentAimManipulation,
results[1],
targetPart,
targetCharacter,
resolvedRootPosition
)
end
end
return table.unpack(results, 1, results.n)
end
local setOk = pcall(rawset, localFighter, "GetCameraData", wrapper)
if not setOk then
return false
end
silentAimManipulationState.fighter = localFighter
silentAimManipulationState.originalRaw = originalRaw
silentAimManipulationState.wrapper = wrapper
return true
end
function app.stopSilentAimManipulation()
config.silentAimManipulation = false
local state = silentAimManipulationState
local fighter = state.fighter
if fighter and state.wrapper and rawget(fighter, "GetCameraData") == state.wrapper then
pcall(function()
rawset(fighter, "GetCameraData", state.originalRaw)
end)
end
state.fighter = nil
state.originalRaw = nil
state.wrapper = nil
end
local playerService = players
local replicatedStorageService = replicatedStorage
local localPlayer = player
pcall(function()
local lp = playerService.LocalPlayer
local ctrl = lp.PlayerScripts:FindFirstChild("Controllers")
if ctrl then
local tc = ctrl:FindFirstChild("TimerController")
if tc then
local tcm = require(tc)
if tcm and type(tcm.SetTimeRemaining) == "function" then
local origSet = tcm.SetTimeRemaining
tcm.SetTimeRemaining = function(self, name, duration, ...)
if typeof(duration) ~= "number" then
if typeof(name) == "number" then
duration = name
name = "Timer"
else
return
end
end
return origSet(self, name, duration, ...)
end
end
end
local fc = ctrl:FindFirstChild("FFlagController")
if fc then
local fcm = require(fc)
if fcm and type(fcm._Fetch) == "function" then
fcm._Fetch = function(self, ...)
local res
pcall(function()
res = replicatedStorageService.Remotes.Misc.RequestFFlags:InvokeServer()
end)
if typeof(res) == "table" then
for i, v in res do
pcall(function() self:SetFFlag(i, v) end)
end
end
end
end
end
end
end)
local function setConfig(key, value)
if type(key) ~= "string" or key == "" then
return
end
config[key] = value
end
local savePos
local loadPos
for _, folder in { "astral lua", "astral lua/configs", "astral lua/themes" } do
if not isfolder(folder) then
makefolder(folder)
end
end
function app.notify(title, content, duration)
local notificationTitle = tostring(title or "astral")
local notificationText = tostring(content or "")
local notificationDuration = math.max(3, tonumber(duration) or 3)
local delivered = false
if library and type(library.Notify) == "function" then
delivered = pcall(function()
library:Notify({
Title = notificationTitle,
Description = notificationText,
Time = notificationDuration
})
end)
end
if not delivered then
pcall(function()
starterGui:SetCore("SendNotification", {
Title = notificationTitle,
Text = notificationText,
Duration = notificationDuration
})
end)
end
end
local moderatorDetectorState = { enabled = false, seen = {} }
local moderatorKeywords = { "moderator", "admin", "administrator", "staff", "developer", "creator", "owner" }
local function checkModerator(playerObject)
if not moderatorDetectorState.enabled or not playerObject or playerObject == player then
return
end
local name = (tostring(playerObject.Name or ""):lower())
local display = (tostring(playerObject.DisplayName or ""):lower())
local combined = name .. " " .. display
local matched = nil
for _, keyword in moderatorKeywords do
if combined:find(keyword, 1, true) then
matched = keyword
break
end
end
if matched and not moderatorDetectorState.seen[playerObject.UserId] then
moderatorDetectorState.seen[playerObject.UserId] = true
app.notify("Moderator detector", "Possible staff account: " .. tostring(playerObject.Name) .. " (name match: " .. matched .. ")")
end
end
local moderatorAddedConnection = track(players.PlayerAdded:Connect(checkModerator))
app.setModeratorDetector = function(enabled)
moderatorDetectorState.enabled = enabled == true
config.moderatorDetector = moderatorDetectorState.enabled
if moderatorDetectorState.enabled then
for _, currentPlayer in players:GetPlayers() do
checkModerator(currentPlayer)
end
end
end
app.getHumanoidRootPart = function(targetPlayer)
local p = targetPlayer or player
if not p or not p.Character then
return
end
return p.Character:FindFirstChild("HumanoidRootPart")
end
local function readProperty(instance, propertyName)
if not instance then
return
end
local ok, value = pcall(function()
return instance[propertyName]
end)
if ok and value ~= nil then
return value
end
local index = getMetaMethod(instance, "__index")
if index then
ok, value = pcall(index, instance, propertyName)
if ok and value ~= nil then
return value
end
end
if gethiddenproperty then
ok, value = pcall(gethiddenproperty, instance, propertyName)
if ok and value ~= nil then
return value
end
end
if ficlone then
ok, value = pcall(function()
local clone = ficlone(instance)
return clone and clone[propertyName]
end)
if ok and value ~= nil then
return value
end
end
if getproperties then
ok, value = pcall(function()
local properties = getproperties(instance)
return properties and properties[propertyName]
end)
if ok and value ~= nil then
return value
end
end
end
app.overwriteAllCFrames = function(rootPart, cf)
if not rootPart or not cf then
return false
end
local ok = setCFrame(rootPart, cf, true)
pcall(function()
local owDelta = cf.Position - rootPart.Position
if owDelta.Magnitude >= 0.01 then
setProperty(rootPart, "AssemblyLinearVelocity", owDelta / (1 / 60))
task.defer(function()
pcall(setProperty, rootPart, "AssemblyLinearVelocity", zeroVector)
pcall(setProperty, rootPart, "AssemblyAngularVelocity", zeroVector)
end)
end
end)
if app.setVoidSyncPosition then
app.setVoidSyncPosition(cf)
end
return ok
end
app.voidspamRunning = false
function app.isNaNValue(v)
return type(v) == "number" and v ~= v
end
function app.isInfiniteValue(v)
return type(v) == "number" and (v == math.huge or v == -math.huge)
end
function app.finiteValue(v)
return type(v) == "number" and v == v and v ~= math.huge and v ~= -math.huge
end
function app.validCoordinates(x, y, z)
return app.finiteValue(x) and app.finiteValue(y) and app.finiteValue(z)
end
function app.validVector(v)
return typeof(v) == "Vector3" and app.validCoordinates(v.X, v.Y, v.Z)
end
function app.sampleVoidPart(partRef)
local currentPosition = readProperty(partRef, "Position")
if app.validVector(currentPosition) then
return currentPosition
end
end
local gunModifierOriginals = setmetatable({}, { __mode = "k" })
local gunModifierFields = { "ShootAccuracy", "ShootSpread" }
local gunModifierApplied = false
local gunModifierVoidOwned = false
local function gunModifierWanted()
return gunModifierVoidOwned or false
end
local function reconcileGunModifiers(force)
if force or not gunModifierWanted() then
for tbl, saved in gunModifierOriginals do
gunModifierOriginals[tbl] = nil
for key, value in saved do pcall(setProp, tbl, key, value) end
end
gunModifierApplied = false
if not gunModifierWanted() then return end
end
local ok, library = pcall(function() return require(replicatedStorage.Modules.ItemLibrary) end)
if not ok or typeof(library) ~= "table" then return end
local visited = {}
local function walk(tbl)
if visited[tbl] then return end
visited[tbl] = true
for _, child in tbl do
if typeof(child) == "table" then
for _, key in gunModifierFields do
if child[key] ~= nil then
local saved = gunModifierOriginals[child]
if not saved then
saved = {}
gunModifierOriginals[child] = saved
end
if saved[key] == nil then
saved[key] = child[key]
end
pcall(setProp, child, key, 0)
end
end
walk(child)
end
end
end
pcall(walk, library)
gunModifierApplied = true
end
app.reinitGunModules = function()
reconcileGunModifiers(true)
app.notify("Reinit Modules", "Gun modules reinitialized")
end
app.checkGunModules = function()
local checks = {
{ "ClientItem", function() return player.PlayerScripts.Modules.ClientReplicatedClasses.ClientFighter.ClientItem end },
{ "Gun", function() return player.PlayerScripts.Modules.ItemTypes.Gun end },
{ "FighterController", function() return player.PlayerScripts.Controllers.FighterController end },
{ "EnumLibrary", function() return replicatedStorage.Modules.EnumLibrary end },
{ "Utility", function() return replicatedStorage.Modules.Utility end },
{ "GameplayUtility", function() return replicatedStorage.Modules.GameplayUtility end },
}
local loadedCount = 0
local missing = {}
for index = 1, #checks do
local entry = checks[index]
local found, result = pcall(function()
return require(entry[2]())
end)
if found and result ~= nil then
loadedCount = loadedCount + 1
else
missing[#missing + 1] = entry[1]
end
end
if #missing == 0 then
app.notify("Check Modules", loadedCount .. "/" .. #checks .. " modules loaded")
else
app.notify("Check Modules", loadedCount .. "/" .. #checks .. " loaded, missing: " .. table.concat(missing, ", "))
end
end
app.acquireVoidPerfectAccuracy = function()
gunModifierVoidOwned = true
reconcileGunModifiers(true)
end
app.releaseVoidPerfectAccuracy = function()
gunModifierVoidOwned = false
reconcileGunModifiers(true)
end
local weaponHooks = {
refs = {},
installed = false,
installing = false,
gunOriginal = nil,
gunHooked = false,
inputOriginal = nil,
inputHooked = false,
rapidFireState = nil,
rapidFireSaved = setmetatable({}, { __mode = "k" }),
rapidFireValues = {
ShootSpread = 0,
ShootCooldown = 0,
QuickShotCooldown = 0,
ShootBurstCooldown = 0,
ShootExplosionRadius = 0,
AttackCooldown = 0,
Cooldown = 0,
DashCooldown = 0,
SpinCooldown = 0,
SpinSpeed = 500,
DeflectCooldown = 0,
},
rapidFireFactor = 1 - 1 / 100,
knifeStore = {},
knifeLibrary = nil,
knifeFailAt = 0,
knifeConnection = nil,
knifeFields = {
"Cooldown", "AttackCooldown", "UseDelay", "SpinCooldown",
"HeavyAttackCooldown", "AbilityCooldown", "FireCooldown", "DashCooldown",
"BackstabCooldown", "KnifeCooldown", "ScytheCooldown",
},
knifeCategories = { "Items", "Weapons", "Melee", "Primary", "Secondary", "Utility" },
rapidFirePlay = "PlayAnimation",
rapidFireHook = "\0PlayAnimation ",
}
function weaponHooks.rapidFireWanted()
return config.rapidFire and true or false
end
function weaponHooks.rapidFirePatch(item)
local info = item.Info
if type(info) ~= "table" then
return
end
local saved = weaponHooks.rapidFireSaved[info]
if not saved then
saved = {}
weaponHooks.rapidFireSaved[info] = saved
end
for key, value in weaponHooks.rapidFireValues do
if saved[key] == nil then
saved[key] = { info[key] }
end
info[key] = value
end
end
function weaponHooks.rapidFireApply()
if weaponHooks.rapidFireState ~= nil then
return true
end
local viewModelClass = weaponHooks.refs.ViewModel
local target = weaponHooks.gunOriginal
if type(target) ~= "function" or type(viewModelClass) ~= "table" then
return false
end
if type(debug.getconstants) ~= "function" or type(debug.setconstant) ~= "function" then
return false
end
local playAnimation = viewModelClass.PlayAnimation
if type(playAnimation) ~= "function" then
return false
end
local read, constants = pcall(debug.getconstants, target)
if not read or type(constants) ~= "table" then
return false
end
local slots = {}
for index, value in constants do
if value == weaponHooks.rapidFirePlay then
slots[#slots+1] = index
end
end
if #slots == 0 then
return false
end
local play = newcclosure(function(viewModel, name, amount, ...)
local item = viewModel.ClientItem
if config.rapidFire == true and type(item) == "table" and weaponHooks.isLocalItem(item) and type(amount) == "number" and type(item._shoot_cooldown) == "number" then
item._shoot_cooldown = item._shoot_cooldown - amount * weaponHooks.rapidFireFactor
end
return playAnimation(viewModel, name, ...)
end)
rawset(viewModelClass, weaponHooks.rapidFireHook, play)
local swapped = {}
for _, index in slots do
local ok = pcall(debug.setconstant, target, index, weaponHooks.rapidFireHook)
if not ok then
for _, done in swapped do
pcall(debug.setconstant, target, done, weaponHooks.rapidFirePlay)
end
rawset(viewModelClass, weaponHooks.rapidFireHook, nil)
return false
end
swapped[#swapped+1] = index
end
weaponHooks.rapidFireState = { target = target, slots = swapped, play = play, class = viewModelClass }
return true
end
function weaponHooks.knifeGetLibrary()
if weaponHooks.knifeLibrary then
return weaponHooks.knifeLibrary
end
if tick() - weaponHooks.knifeFailAt < 2 then
return nil
end
local ok, library = pcall(function()
local modules = replicatedStorage:FindFirstChild("Modules")
local itemLibrary = modules and modules:FindFirstChild("ItemLibrary")
if not itemLibrary then
return nil
end
return require(itemLibrary)
end)
if ok and type(library) == "table" then
weaponHooks.knifeLibrary = library
return library
end
weaponHooks.knifeFailAt = tick()
return nil
end
function weaponHooks.knifeTables(library)
local found = {}
for _, category in weaponHooks.knifeCategories do
local items = library[category]
if type(items) == "table" then
found[#found+1] = items
end
end
if #found == 0 then
for _, value in library do
if type(value) == "table" and (value.ShootCooldown ~= nil or value.AttackCooldown ~= nil or value.Cooldown ~= nil) then
found[#found+1] = library
break
end
end
end
return found
end
function weaponHooks.knifeIsName(name)
local lowered = tostring(name or ""):lower()
return lowered:find("knife", 1, true) ~= nil
or lowered:find("scythe", 1, true) ~= nil
or lowered:find("backstab", 1, true) ~= nil
or lowered:find("dagger", 1, true) ~= nil
end
function weaponHooks.knifeZero(item, field)
if type(item) ~= "table" or item[field] == nil then
return
end
local saved = weaponHooks.knifeStore[item]
if saved == nil then
saved = {}
weaponHooks.knifeStore[item] = saved
end
if saved[field] == nil then
saved[field] = item[field]
end
item[field] = 0
end
function weaponHooks.knifeApply()
local library = weaponHooks.knifeGetLibrary()
if not library then
return false
end
for _, items in weaponHooks.knifeTables(library) do
for name, data in items do
if type(data) == "table" and weaponHooks.knifeIsName(name) then
for _, field in weaponHooks.knifeFields do
weaponHooks.knifeZero(data, field)
end
if type(data.Info) == "table" then
for _, field in weaponHooks.knifeFields do
weaponHooks.knifeZero(data.Info, field)
end
end
end
end
end
return true
end
function weaponHooks.knifeStart()
pcall(weaponHooks.knifeApply)
if weaponHooks.knifeConnection then
return
end
local nextAt = 0
weaponHooks.knifeConnection = track(runService.Heartbeat:Connect(function()
if config.rapidFire ~= true then
return
end
local now = tick()
if now < nextAt then
return
end
nextAt = now + 1.5
pcall(weaponHooks.knifeApply)
end))
end
function weaponHooks.knifeStop()
weaponHooks.knifeConnection = disconnect(weaponHooks.knifeConnection)
for item, fields in weaponHooks.knifeStore do
if type(item) == "table" and type(fields) == "table" then
for field, value in fields do
pcall(setProp, item, field, value)
end
end
end
weaponHooks.knifeStore = {}
end
function weaponHooks.rapidFireRestore()
local state = weaponHooks.rapidFireState
if state then
for _, index in state.slots do
pcall(debug.setconstant, state.target, index, weaponHooks.rapidFirePlay)
end
if rawget(state.class, weaponHooks.rapidFireHook) == state.play then
rawset(state.class, weaponHooks.rapidFireHook, nil)
end
weaponHooks.rapidFireState = nil
end
for info, saved in weaponHooks.rapidFireSaved do
for key, box in saved do
pcall(setProp, info, key, box[1])
end
weaponHooks.rapidFireSaved[info] = nil
end
weaponHooks.knifeStop()
end
function weaponHooks.isLocalItem(item)
local f = item ~= nil and item.ClientFighter or nil
if f == nil then
return false
end
if f.IsLocalPlayer == true then
return true
end
return f.Player == player
end
function weaponHooks.install()
if weaponHooks.installed or weaponHooks.installing then
return weaponHooks.installed
end
weaponHooks.installing = true
local refs = weaponHooks.refs
local ok = pcall(function()
local ps = player.PlayerScripts
local modules = ps.Modules
local itemTypes = modules.ItemTypes
refs.ClientItem = require(modules.ClientReplicatedClasses.ClientFighter.ClientItem)
refs.GunItem = require(itemTypes:WaitForChild("Gun", 10))
end)
pcall(function()
refs.ViewModel = require(player.PlayerScripts.Modules.ClientReplicatedClasses.ClientFighter.ClientItem.ClientViewModel)
end)
if not ok or refs.ClientItem == nil then
weaponHooks.installing = false
return false
end
if not weaponHooks.inputHooked and type(refs.ClientItem.Input) == "function" then
local captured = nil
captured = hookfunction(refs.ClientItem.Input, newcclosure(function(...)
local args = { ... }
local item = args[1]
if config.rapidFire == true and type(item) == "table" then
pcall(weaponHooks.rapidFirePatch, item)
end
local result = { captured(...) }
return unpack(result)
end))
weaponHooks.inputOriginal = captured
weaponHooks.inputHooked = true
end
if refs.GunItem ~= nil and not weaponHooks.gunHooked and type(refs.GunItem.StartShooting) == "function" then
local capturedGun = nil
capturedGun = hookfunction(refs.GunItem.StartShooting, newcclosure(function(self, ...)
return capturedGun(self, ...)
end))
weaponHooks.gunOriginal = capturedGun
weaponHooks.gunHooked = true
end
weaponHooks.installed = true
weaponHooks.installing = false
return true
end
function weaponHooks.remove()
local refs = weaponHooks.refs
weaponHooks.rapidFireRestore()
if weaponHooks.inputHooked and weaponHooks.inputOriginal and refs.ClientItem then
pcall(function() hookfunction(refs.ClientItem.Input, weaponHooks.inputOriginal) end)
end
if weaponHooks.gunHooked and weaponHooks.gunOriginal and refs.GunItem then
pcall(function() hookfunction(refs.GunItem.StartShooting, weaponHooks.gunOriginal) end)
end
weaponHooks.inputOriginal = nil
weaponHooks.inputHooked = false
weaponHooks.gunOriginal = nil
weaponHooks.gunHooked = false
weaponHooks.installed = false
end
function weaponHooks.reconcile()
local needed = weaponHooks.rapidFireWanted()
if needed then
weaponHooks.install()
else
weaponHooks.remove()
end
end
app.startRapidFire = function()
local meowCat = app.catMark("startRapidFire", {
whisker = "astral/startRapidFire/whisker/c4fcde94", purr = "astral/startRapidFire/purr/df3b2d32", paw = "astral/startRapidFire/paw/c22f8b67",
claw = "astral/startRapidFire/claw/b2c4b702", tail = "astral/startRapidFire/tail/7c53c303", fur = "astral/startRapidFire/fur/0c3a9762",
kitten = "astral/startRapidFire/kitten/165925ae", tabby = "astral/startRapidFire/tabby/82d86c09", calico = "astral/startRapidFire/calico/009fd554",
litter = "astral/startRapidFire/litter/32919031", catnip = "astral/startRapidFire/catnip/476caee2", hairball = "astral/startRapidFire/hairball/01ad4638",
scratchpost = "astral/startRapidFire/scratchpost/08f9fc17", mittens = "astral/startRapidFire/mittens/f0cc8255",
})
config.rapidFire = true
weaponHooks.reconcile()
pcall(weaponHooks.rapidFireApply)
weaponHooks.knifeStart()
end
app.stopRapidFire = function()
config.rapidFire = false
weaponHooks.rapidFireRestore()
weaponHooks.reconcile()
end
app.sharedTeleportTo = function(playerRootPart, anchorPart, destination)
if not playerRootPart or not playerRootPart.Parent or not playerRootPart:IsA("BasePart")
or not anchorPart or not anchorPart:IsA("BasePart") or not anchorPart:IsDescendantOf(workspace)
or not app.validVector(destination) then
return false
end
local ok, built = pcall(app.buildTeleportationConstraint, playerRootPart, anchorPart, destination)
return ok and built ~= false
end
app.sharedTeleportRelease = function()
app.clearTeleportConstraint()
end
app.sharedCounterFire = function(owner, enabled)
return enabled == true
end
app.teleportationOwners = {}
app.sharedTeleportation = function(owner, enabled)
if owner == nil then
return false
end
if enabled and not app.sharedArmed then
return false
end
local owners = app.teleportationOwners
local hadOwners = next(owners) ~= nil
owners[owner] = enabled and true or nil
if next(owners) ~= nil then
app.callFeature("startTeleportation")
return true
end
if hadOwners then
app.callFeature("stopTeleportation")
end
return false
end
app.isNearOobArea = function(position, margin)
local part = getKillOobPart()
if not part or not position then
return false
end
local localPosition = part.CFrame:PointToObjectSpace(position)
local half = part.Size / 2
local reach = margin or 25
return math.abs(localPosition.X) <= half.X + reach
and math.abs(localPosition.Y) <= half.Y + reach
and math.abs(localPosition.Z) <= half.Z + reach
end
local voidSyncConnection = nil
local voidSyncDiedConnection = nil
local voidSyncLastPosition = nil
local voidSyncCFrame = nil
app.setVoidSyncPosition = function(cf)
if typeof(cf) ~= "CFrame" then
return
end
if voidSyncLastPosition then
voidSyncLastPosition = cf.Position
end
if voidSyncCFrame then
voidSyncCFrame = cf
end
end
local moveSaveCFrame = nil
local mvSaveCnt = 0
savePos = function()
local playerRootPart = app.getHumanoidRootPart(player)
if playerRootPart and not moveSaveCFrame then
moveSaveCFrame = playerRootPart.CFrame
end
mvSaveCnt = mvSaveCnt + 1
end
loadPos = function()
mvSaveCnt = math.max(0, mvSaveCnt - 1)
if mvSaveCnt > 0 then
return
end
local currentCFrame = moveSaveCFrame
moveSaveCFrame = nil
if not currentCFrame then
return
end
local playerRootPart = app.getHumanoidRootPart(player)
if not playerRootPart then
return
end
local characterHumanoid = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
task.defer(function()
pcall(function()
if characterHumanoid then
characterHumanoid:ChangeState(Enum.HumanoidStateType.Physics)
end
setVelocity(playerRootPart, Vector3.zero)
setCFrame(playerRootPart, currentCFrame, true)
if characterHumanoid then
characterHumanoid:ChangeState(Enum.HumanoidStateType.GettingUp)
end
end)
end)
end
app.voidDiscardSavedPos = function()
moveSaveCFrame = nil
end
app.teleportationIsValid = function(p, teamCheck, keepFf)
if not p or p == player then
return false
end
local ch = p.Character
if not ch then
return false
end
local targetRootPart = ch:FindFirstChild("HumanoidRootPart")
local targetHumanoid = ch:FindFirstChildOfClass("Humanoid")
if not targetRootPart or not targetRootPart:IsA("BasePart") or not targetRootPart:IsDescendantOf(ch)
or not targetHumanoid or targetHumanoid.Parent ~= ch or targetHumanoid.Health <= 0
or not app.validVector(targetRootPart.Position) then
return false
end
if not keepFf and ch:FindFirstChildOfClass("ForceField") then
return false
end
if teamCheck and player.Team ~= nil and p.Team ~= nil and player.Team == p.Team then
return false
end
return true, targetRootPart, targetHumanoid
end
app.getLobbyPlayerList = function()
local names = {}
for _, p in players:GetPlayers() do
if p ~= player then
names[#names+1] = p.Name
end
end
if #names == 0 then
names[1] = "None"
end
return names
end
local function finite(n)
return type(n) == "number" and n == n and n ~= math.huge and n ~= -math.huge
end
local function finiteVector(v)
return typeof(v) == "Vector3" and finite(v.X) and finite(v.Y) and finite(v.Z)
end
local routePlan = { reactivePositions = {} }
local meleeFlow = {}
function meleeFlow.farRoll()
end
function meleeFlow.farStep(root)
local point = routePlan.reactivePositions[1]
if finiteVector(point) then
return point
end
if root and finiteVector(root.Position) then
return root.Position
end
return Vector3.new()
end
app.voidSpam = (function()
local voidSpam = {
running = false,
status = "idle",
recovering = false,
suppress = false,
safePos = nil,
lastSafeSnapshot = 0,
lastHealth = 100,
voidDeaths = 0,
killCount = 0,
step = 0,
damageRemotes = {},
touchParts = {},
tools = {},
healthTrackers = {},
hitHistory = {},
lastRemoteScan = 0,
lastTouchScan = 0,
lastToolScan = 0,
killBind = false,
hasTargets = false,
voidAnchor = nil,
strikeTarget = nil,
strikePhase = nil,
strikeDwell = 0,
snapshotConn = nil,
charAddedConn = nil,
charRemovingConn = nil,
}
local function setting(key, default)
local value = tonumber(config[key])
if value == nil then
return default
end
return value
end
local function flag(key, default)
local value = config[key]
if value == nil then
return default
end
return value == true
end
local function getChar()
return player.Character
end
local function getHrp()
local c = getChar()
return c and c:FindFirstChild("HumanoidRootPart")
end
local function getHum()
local c = getChar()
return c and c:FindFirstChildOfClass("Humanoid")
end
local function rnd(a, b)
return a + math.random() * (b - a)
end
local function findSpawnPos()
local spawn = workspace:FindFirstChildOfClass("SpawnLocation")
if spawn then
return spawn.Position + Vector3.new(0, 6, 0)
end
local hrp = getHrp()
if hrp then
local p = hrp.Position
if p.Y > setting("voidAdvSafeFloor", -500) and p.Y < 10000 and p.Magnitude < 10000 then
return p
end
end
return Vector3.new(0, 60, 0)
end
local function forceSnapshotFromSpawn()
voidSpam.safePos = findSpawnPos()
end
local function snapshotSafe()
if not voidSpam.running or voidSpam.suppress or voidSpam.recovering then
return
end
if voidSpam.hasTargets or voidSpam.strikePhase then
return
end
if flag("voidAdvEnableVoid", true) and (flag("voidAdvWhenIdle", true) or flag("voidAdvAggressive", false)) then
return
end
local hrp = getHrp()
if not hrp then
return
end
local p = hrp.Position
if p.Y < setting("voidAdvSafeFloor", -500) or p.Y > 10000 then
return
end
voidSpam.safePos = p
end
local function zeroVelocity(hrp)
if not hrp then
return
end
hrp.AssemblyLinearVelocity = Vector3.zero
hrp.AssemblyAngularVelocity = Vector3.zero
end
local function hardRecover()
if voidSpam.recovering then
return
end
local hrp = getHrp()
if not hrp then
return
end
if not voidSpam.safePos then
forceSnapshotFromSpawn()
end
voidSpam.recovering = true
voidSpam.suppress = true
zeroVelocity(hrp)
hrp.CFrame = CFrame.new(voidSpam.safePos)
zeroVelocity(hrp)
task.delay(0.15, function()
voidSpam.recovering = false
voidSpam.suppress = false
end)
end
local function voidCheck()
if not voidSpam.running or voidSpam.suppress or voidSpam.recovering then
return
end
local hrp = getHrp()
local hum = getHum()
if not hrp or not hum or hum.Health <= 0 then
return
end
local p = hrp.Position
local healthDrop = hum.Health < voidSpam.lastHealth - setting("voidAdvHealthDropThreshold", 10)
local inVoid = p.Y < setting("voidAdvSafeFloor", -500) or p.Magnitude > setting("voidAdvSafeCeiling", 10000000)
local atStrike = voidSpam.strikePhase or voidSpam.hasTargets
if not atStrike and (inVoid or healthDrop) then
voidSpam.voidDeaths = voidSpam.voidDeaths + 1
if flag("voidAdvAutoRecover", true) then
hardRecover()
end
end
voidSpam.lastHealth = hum.Health
end
local function getEnemies(maxDist)
local myHrp = getHrp()
if not myHrp then
return {}
end
local list = {}
local teamCheck = flag("voidAdvTeamCheck", true)
for _, other in ipairs(players:GetPlayers()) do
if other ~= player and other.Character then
local oh = other.Character:FindFirstChild("HumanoidRootPart")
local hum = other.Character:FindFirstChildOfClass("Humanoid")
if oh and hum and hum.Health > 0 then
local skip = false
if teamCheck then
local myTeam = player.Team
local theirTeam = other.Team
if myTeam and theirTeam and myTeam == theirTeam then
skip = true
end
end
if not skip then
local okTarget, allowed = pcall(app.canTarget, other)
if okTarget and allowed == false then
skip = true
end
end
if not skip then
local d = (oh.Position - myHrp.Position).Magnitude
if d <= (maxDist or math.huge) then
table.insert(list, { hrp = oh, hum = hum, dist = d, plr = other, char = other.Character })
end
end
end
end
end
table.sort(list, function(a, b)
return a.dist < b.dist
end)
return list
end
local function trackKill(targetPlr, targetHum)
if not targetPlr or not targetHum then
return
end
local uid = targetPlr.UserId
if voidSpam.healthTrackers[uid] then
return
end
local tracker = { player = targetPlr, hum = targetHum, lastHealth = targetHum.Health }
voidSpam.healthTrackers[uid] = tracker
targetHum.HealthChanged:Connect(function(newHealth)
local prev = tracker.lastHealth
if newHealth < prev then
local now = tick()
if newHealth <= 0 and prev > 0 then
for i = #voidSpam.hitHistory, 1, -1 do
local entry = voidSpam.hitHistory[i]
if now - entry.time > 1.5 then
table.remove(voidSpam.hitHistory, i)
elseif entry.plr == targetPlr then
voidSpam.killCount = voidSpam.killCount + 1
table.remove(voidSpam.hitHistory, i)
break
end
end
end
end
tracker.lastHealth = newHealth
if newHealth <= 0 then
voidSpam.healthTrackers[uid] = nil
end
end)
end
local function recordHit(targetPlr)
table.insert(voidSpam.hitHistory, { time = tick(), plr = targetPlr })
if #voidSpam.hitHistory > 50 then
table.remove(voidSpam.hitHistory, 1)
end
end
local function scanDamageRemotes()
voidSpam.damageRemotes = {}
for _, obj in ipairs(game:GetDescendants()) do
if obj:IsA("RemoteEvent") or obj:IsA("RemoteFunction") then
local n = obj.Name:lower()
if n:find("damage") or n:find("hit") or n:find("hurt") or
n:find("attack") or n:find("kill") or n:find("sword") or
n:find("punch") or n:find("weapon") or n:find("melee") or
n:find("combat") or n:find("shoot") or n:find("fire") or
n:find("gun") or n:find("bullet") or n:find("swing") or
n:find("slash") or n:find("strike") or n:find("impact") or
n:find("deal") or n:find("take") or n:find("apply") then
table.insert(voidSpam.damageRemotes, obj)
end
end
end
end
local function scanTouchParts()
voidSpam.touchParts = {}
local char = getChar()
for _, obj in ipairs(workspace:GetDescendants()) do
if obj:IsA("BasePart") and obj.CanTouch and char and not obj:IsDescendantOf(char) then
local parent = obj.Parent
if parent and (parent:IsA("Tool") or parent:IsA("Model") or parent:IsA("Accessory") or parent:IsA("Folder")) then
table.insert(voidSpam.touchParts, obj)
end
end
end
end
local function scanTools()
voidSpam.tools = {}
local char = getChar()
if not char then
return
end
for _, obj in ipairs(char:GetChildren()) do
if obj:IsA("Tool") then
table.insert(voidSpam.tools, obj)
end
end
end
local function tryToolActivate()
if not flag("voidAdvClickTools", true) then
return
end
for _, tool in ipairs(voidSpam.tools) do
if tool and tool.Parent then
pcall(function()
tool:Activate()
end)
end
end
end
local function tryDamageRemotes(targetChar, targetHum, targetHrp)
if not flag("voidAdvRemotes", true) then
return
end
local damage = setting("voidAdvDamage", 2147483647)
for _, remote in ipairs(voidSpam.damageRemotes) do
pcall(function()
if remote:IsA("RemoteEvent") then
remote:FireServer(targetHum, damage)
remote:FireServer(targetHum, "Head", damage)
remote:FireServer(targetHum, damage, "Head")
remote:FireServer(targetChar, damage)
remote:FireServer(targetChar, targetHum, damage)
remote:FireServer(targetHrp, damage)
remote:FireServer(targetHum)
remote:FireServer(targetChar)
remote:FireServer(damage)
remote:FireServer()
remote:FireServer({ Target = targetHum, Damage = damage, Hitbox = "Head" })
remote:FireServer(targetHrp.Position, damage)
elseif remote:IsA("RemoteFunction") then
remote:InvokeServer(targetHum, damage)
remote:InvokeServer(targetHum, "Head", damage)
remote:InvokeServer(targetChar, damage)
remote:InvokeServer(targetHrp, damage)
remote:InvokeServer(targetHum)
remote:InvokeServer(targetChar)
end
end)
end
end
local function tryTouchDamage(hrp, targetChar)
if not flag("voidAdvTouch", true) or type(firetouchinterest) ~= "function" then
return
end
local keyNames = { "HumanoidRootPart", "Head", "Torso", "UpperTorso", "LowerTorso", "Chest", "Hitbox", "Body", "HeadHitbox", "TorsoHitbox" }
for _, name in ipairs(keyNames) do
local part = targetChar:FindFirstChild(name, true)
if part and part:IsA("BasePart") and part.CanTouch then
pcall(function()
firetouchinterest(hrp, part, false)
firetouchinterest(hrp, part, true)
firetouchinterest(part, hrp, false)
firetouchinterest(part, hrp, true)
end)
end
end
local hrpPos = hrp.Position
local maxCalls = setting("voidAdvMaxTouchCalls", 180)
local calls = 0
for _, part in ipairs(voidSpam.touchParts) do
if calls >= maxCalls then
break
end
if part and part.Parent and part.CanTouch then
if (part.Position - hrpPos).Magnitude < 12 then
pcall(function()
firetouchinterest(hrp, part, false)
firetouchinterest(hrp, part, true)
end)
calls = calls + 1
end
end
end
end
local function predictTargetPos(targetHrp)
if not flag("voidAdvPredictionEnabled", true) then
return targetHrp.Position
end
local vel = targetHrp.AssemblyLinearVelocity
if vel.Magnitude > setting("voidAdvVelocityClamp", 230) then
vel = vel.Unit * setting("voidAdvVelocityClamp", 230)
end
if vel.Magnitude < 5 then
return targetHrp.Position
end
return targetHrp.Position + vel * setting("voidAdvPrediction", 0.06)
end
local function computeStrikePos(targetHrp)
local tPos = predictTargetPos(targetHrp)
local tCF = targetHrp.CFrame
local frontDir = tCF.LookVector
if frontDir.Magnitude < 0.01 then
frontDir = Vector3.new(0, 0, 1)
end
local strikePos = tPos + frontDir * setting("voidAdvStrikeOffset", 1.0)
return strikePos, tPos
end
local function applyVoidHop(hrp, targetPos)
if not hrp then
return
end
local base = voidSpam.safePos or Vector3.new(0, 50000, 0)
local minDist = setting("voidAdvMinDist", 50000)
local maxDist = setting("voidAdvMaxDist", 90000)
local hopRange = setting("voidAdvHopRange", 20000)
local hopJitter = setting("voidAdvHopJitter", 8)
if not voidSpam.voidAnchor then
local dir = Vector3.new(rnd(-1, 1), rnd(0.4, 1), rnd(-1, 1))
if dir.Magnitude < 0.1 then
dir = Vector3.new(0, 1, 0)
end
dir = dir.Unit
local mid = (minDist + maxDist) * 0.5
voidSpam.voidAnchor = base + dir * mid
end
local hop = Vector3.new(
rnd(-hopRange, hopRange),
rnd(-hopRange * 0.35, hopRange * 0.35),
rnd(-hopRange, hopRange)
)
voidSpam.voidAnchor = voidSpam.voidAnchor + hop
local offset = voidSpam.voidAnchor - base
local d = offset.Magnitude
if d > maxDist then
voidSpam.voidAnchor = base + offset.Unit * maxDist
elseif d < minDist then
voidSpam.voidAnchor = base + offset.Unit * minDist
end
local jitter = Vector3.new(
rnd(-hopJitter, hopJitter),
rnd(-hopJitter, hopJitter),
rnd(-hopJitter, hopJitter)
)
local finalPos = voidSpam.voidAnchor + jitter
local finalCF
if flag("voidAdvAntiAim", true) then
if targetPos then
finalCF = CFrame.lookAt(finalPos, targetPos) * CFrame.Angles(
rnd(-0.4, 0.4), rnd(-math.pi, math.pi), rnd(-0.4, 0.4)
)
else
finalCF = CFrame.new(finalPos) * CFrame.Angles(
rnd(-math.pi, math.pi), rnd(-math.pi, math.pi), rnd(-math.pi, math.pi)
)
end
else
finalCF = CFrame.new(finalPos)
end
zeroVelocity(hrp)
hrp.CFrame = finalCF
zeroVelocity(hrp)
voidSpam.step = voidSpam.step + 1
end
local function engageTarget(hrp, t)
local strikePos, tPos = computeStrikePos(t.hrp)
zeroVelocity(hrp)
hrp.CFrame = CFrame.lookAt(strikePos, tPos)
zeroVelocity(hrp)
for _ = 1, 10 do
tryDamageRemotes(t.char, t.hum, t.hrp)
end
tryTouchDamage(hrp, t.char)
tryToolActivate()
recordHit(t.plr)
if flag("voidAdvSilentAim", true) then
local cam = workspace.CurrentCamera
if cam then
pcall(function()
cam.CFrame = CFrame.new(hrp.Position, tPos)
end)
end
end
voidSpam.hasTargets = true
end
local function killStep()
if not voidSpam.running or voidSpam.recovering or voidSpam.suppress then
voidSpam.hasTargets = false
voidSpam.strikePhase = nil
voidSpam.strikeTarget = nil
return
end
local hrp = getHrp()
if not hrp then
voidSpam.hasTargets = false
voidSpam.strikePhase = nil
voidSpam.strikeTarget = nil
return
end
local now = tick()
if now - voidSpam.lastRemoteScan > setting("voidAdvRemoteRescanInterval", 8) then
voidSpam.lastRemoteScan = now
pcall(scanDamageRemotes)
end
if now - voidSpam.lastTouchScan > setting("voidAdvTouchRescanInterval", 5) then
voidSpam.lastTouchScan = now
pcall(scanTouchParts)
end
if now - voidSpam.lastToolScan > 1 then
voidSpam.lastToolScan = now
pcall(scanTools)
end
if voidSpam.strikePhase == "dwell" and voidSpam.strikeTarget then
local t = voidSpam.strikeTarget
local isValid = t.char and t.char:IsDescendantOf(workspace) and t.hrp and t.hrp.Parent
local hum = isValid and t.char:FindFirstChildOfClass("Humanoid")
if isValid and hum and hum.Health > 0 then
voidSpam.status = "striking"
engageTarget(hrp, { char = t.char, hum = hum, hrp = t.hrp, plr = t.plr })
voidSpam.strikeDwell = voidSpam.strikeDwell - 1
if voidSpam.strikeDwell <= 0 then
local _, tPos = computeStrikePos(t.hrp)
applyVoidHop(hrp, tPos)
voidSpam.strikeTarget = nil
voidSpam.strikePhase = nil
voidSpam.hasTargets = false
end
return
else
local lastPos = t.hrp and t.hrp.Parent and t.hrp.Position or nil
applyVoidHop(hrp, lastPos)
voidSpam.strikeTarget = nil
voidSpam.strikePhase = nil
voidSpam.hasTargets = false
return
end
end
local targets = getEnemies(setting("voidAdvRange", 6000))
if #targets > 0 then
local t = targets[1]
trackKill(t.plr, t.hum)
voidSpam.strikeTarget = t
voidSpam.strikePhase = "dwell"
voidSpam.strikeDwell = math.max(0, math.floor(setting("voidAdvStrikeDwellFrames", 0)))
voidSpam.status = "striking"
engageTarget(hrp, t)
return
end
voidSpam.hasTargets = false
if flag("voidAdvEnableVoid", true) and (flag("voidAdvWhenIdle", true) or flag("voidAdvAggressive", false)) then
voidSpam.status = "hopping"
applyVoidHop(hrp, nil)
else
voidSpam.status = "idle"
end
end
function voidSpam:start()
self:stop(true)
self.status = "starting"
self.running = true
self.lastHealth = 100
self.recovering = false
self.suppress = false
self.hasTargets = false
self.strikePhase = nil
self.strikeTarget = nil
self.voidAnchor = nil
forceSnapshotFromSpawn()
pcall(scanDamageRemotes)
pcall(scanTouchParts)
pcall(scanTools)
self.snapshotConn = track(runService.Heartbeat:Connect(function()
if not self.running or self.recovering or self.suppress then
return
end
local now = tick()
if now - self.lastSafeSnapshot < setting("voidAdvSafeSnapshotInterval", 0.1) then
return
end
self.lastSafeSnapshot = now
snapshotSafe()
voidCheck()
end))
if not self.killBind then
pcall(function()
runService:BindToRenderStep("VoidSpamKillStep", Enum.RenderPriority.Camera.Value + 1, killStep)
end)
self.killBind = true
end
self.charAddedConn = track(player.CharacterAdded:Connect(function()
task.spawn(function()
task.wait(setting("voidAdvRespawnSettle", 0.25))
if not self.running then
return
end
self.recovering = false
self.suppress = false
self.hasTargets = false
self.strikePhase = nil
self.strikeTarget = nil
self.voidAnchor = nil
local hum = getHum()
self.lastHealth = hum and hum.Health or 100
forceSnapshotFromSpawn()
end)
end))
self.charRemovingConn = track(player.CharacterRemoving:Connect(function()
self.hasTargets = false
self.strikePhase = nil
self.strikeTarget = nil
end))
self.status = "active"
end
function voidSpam:stop(skipRestore)
self.running = false
self.status = "idle"
self.snapshotConn = disconnect(self.snapshotConn)
self.charAddedConn = disconnect(self.charAddedConn)
self.charRemovingConn = disconnect(self.charRemovingConn)
if self.killBind then
pcall(function()
runService:UnbindFromRenderStep("VoidSpamKillStep")
end)
self.killBind = false
end
self.hasTargets = false
self.strikePhase = nil
self.strikeTarget = nil
if not skipRestore then
local root = getHrp()
if root and self.safePos then
pcall(function()
root.AssemblyLinearVelocity = Vector3.zero
root.AssemblyAngularVelocity = Vector3.zero
root.CFrame = CFrame.new(self.safePos)
end)
end
end
end
return voidSpam
end)()
local function crimsonMergedRandomFarPosition(system)
local radius = math.max(500 * 10000, 100000000000)
local sign = math.random() > 0.5 and 1 or -1
local jitter = Vector3.new(math.random(-1000000000, 1000000000), math.random(-100000000, 100000000), math.random(-1000000000, 1000000000))
return _clampVec(Vector3.new(system.crimsonFarX + radius * sign, system.crimsonFarY + jitter.Y, system.crimsonFarZ + radius * sign) + jitter)
end
app.crimsonVoidSpam = {
running = false,
connection = nil,
lastStep = 0,
crimsonFarX = math.random(-100000000, 100000000),
crimsonFarZ = math.random(-100000000, 100000000),
crimsonFarY = 10000000000 + (math.random() * 10000000000 - 5000000000),
}
function app.crimsonVoidSpam:start()
self:stop()
self.running = true
self.lastStep = 0
self.connection = track(runService.Heartbeat:Connect(function()
if not self.running or not app.voidspamRunning then return end
local now = tick()
if now - self.lastStep < 0.035 then return end
self.lastStep = now
local root = app.getHumanoidRootPart(player)
if not root or not root.Parent then return end
local position = crimsonMergedRandomFarPosition(self)
pcall(function()
root.CFrame = CFrame.new(position)
end)
end))
end
function app.crimsonVoidSpam:stop()
self.running = false
self.connection = disconnect(self.connection)
end
app.voidspamType = function()
local meowCat = app.catMark("voidType", {
whisker = "astral/voidType/whisker/3b6dcfb4", purr = "astral/voidType/purr/004255d2", paw = "astral/voidType/paw/89cfa487",
claw = "astral/voidType/claw/ba7f2aa2", tail = "astral/voidType/tail/9d5aeba3", fur = "astral/voidType/fur/d3dab082",
kitten = "astral/voidType/kitten/5c46104e", tabby = "astral/voidType/tabby/e3976429", calico = "astral/voidType/calico/1a1393f4",
litter = "astral/voidType/litter/a4bd8bd1", catnip = "astral/voidType/catnip/635ad682", hairball = "astral/voidType/hairball/a85b08d8",
scratchpost = "astral/voidType/scratchpost/a95c7137", mittens = "astral/voidType/mittens/0c093a75",
})
app.voidGeneration = (app.voidGeneration or 0) + 1
app.voidspamRunning = true
if type(app.setCounterMode) == "function" then
app.setCounterMode(config.counterMode or "Disabled")
end
voidSyncConnection = disconnect(voidSyncConnection)
voidSyncDiedConnection = disconnect(voidSyncDiedConnection)
app.voidStepCharConnection = disconnect(app.voidStepCharConnection)
voidSyncLastPosition = nil
voidSyncCFrame = nil
app.voidFinalCFrame = nil
savePos()
app.voidSpam:stop(true)
app.voidSpam:start()
app.crimsonVoidSpam:stop()
end
app.stopVoidspamType = function(localKeepFlag, keepOwned)
if not localKeepFlag then
config.voidspam = false
end
app.voidspamRunning = false
if type(app.setCounterMode) == "function" then
app.setCounterMode(config.counterMode or "Disabled")
end
app.voidGeneration = (app.voidGeneration or 0) + 1
app.voidFinalCFrame = nil
app.voidSpam:stop(true)
if app.crimsonVoidSpam then app.crimsonVoidSpam:stop() end
voidSyncConnection = disconnect(voidSyncConnection)
voidSyncDiedConnection = disconnect(voidSyncDiedConnection)
app.voidStepCharConnection = disconnect(app.voidStepCharConnection)
voidSyncLastPosition = nil
voidSyncCFrame = nil
loadPos()
end
app.voidResetCharacterState = function()
app.voidFinalCFrame = nil
app.voidSyncRoot = nil
app.voidSpam:resetState()
app.voidDiscardSavedPos()
end
local antiAimState = {
active = false,
encodeHook = nil,
originalEncode = nil,
renderId = "AntiAimClientFix",
lastYaw = nil,
}
local function normalizeAngle(angle)
return (angle + math.pi) % (math.pi * 2) - math.pi
end
local function sanitizeCodepoint(value)
value = math.clamp(math.floor(tonumber(value) or 0), 0, 0x10FFFF)
if value >= 0xD800 and value <= 0xDFFF then
value = 0xE000
end
return value
end
local function getExtendedPitchCodepoint(mode)
if mode == "extended random" then
local value = math.random(0, 0x10FFFF)
if value >= 0xD800 and value <= 0xDFFF then value = 0xE000 end
return sanitizeCodepoint(value)
end
local customPitch = tonumber(config.antiAimCustomPitch) or 0
return sanitizeCodepoint((math.clamp(customPitch, -180, 180) + 180) / 360 * 0x10FFFF)
end
local function getServerAngles(pitch, yaw)
local now = tick()
local pitchMode = string.lower(config.antiAimPitchMode or "disabled")
local yawMode = string.lower(config.antiAimYawMode or "disabled")
local customPitch = math.rad(tonumber(config.antiAimCustomPitch) or 0)
local customYaw = math.rad(tonumber(config.antiAimCustomYaw) or 0)
local speed = math.clamp(tonumber(config.antiAimSpeed) or 100, 1, 500) / 100
local targetPitch = pitch
local targetYaw = yaw
local extendedCodepoint
if pitchMode == "look up" then
 targetPitch = math.rad(-89)
elseif pitchMode == "look down" then
 targetPitch = math.rad(89)
elseif pitchMode == "custom" then
 targetPitch = customPitch
elseif pitchMode == "offset" then
 targetPitch = pitch + customPitch
elseif pitchMode == "random" then
 targetPitch = math.rad(math.random(-89, 89))
elseif pitchMode == "extended custom" or pitchMode == "extended random" then
 extendedCodepoint = getExtendedPitchCodepoint(pitchMode)
end
if yawMode == "backwards" then
 targetYaw = yaw + math.pi
elseif yawMode == "left" then
 targetYaw = yaw + math.abs(customYaw ~= 0 and customYaw or math.pi / 2)
elseif yawMode == "right" then
 targetYaw = yaw - math.abs(customYaw ~= 0 and customYaw or math.pi / 2)
elseif yawMode == "custom" then
 targetYaw = customYaw
elseif yawMode == "offset" then
 targetYaw = yaw + customYaw
elseif yawMode == "random" then
 targetYaw = math.random() * math.pi * 2 - math.pi
elseif yawMode == "spin" then
 targetYaw = now * speed * math.pi
elseif yawMode == "sway" then
 targetYaw = yaw + math.sin(now * speed * 3) * (customYaw ~= 0 and math.abs(customYaw) or math.pi / 2)
elseif yawMode == "jitter" then
 local amount = customYaw ~= 0 and math.abs(customYaw) or math.pi / 2
 targetYaw = yaw + (math.floor(now * speed * 10) % 2 == 0 and amount or -amount)
end
local blend = math.clamp(speed, 0, 1)
if speed > 1 then blend = 1 end
local resultPitch = pitch + (targetPitch - pitch) * blend
local yawDelta = normalizeAngle(targetYaw - yaw)
local resultYaw = normalizeAngle(yaw + yawDelta * blend)
if extendedCodepoint then
 local ok, encoded = pcall(utf8.char, extendedCodepoint)
 if ok and type(encoded) == "string" then
  return Vector2.new(pitch, resultYaw), encoded
 end
end
return Vector2.new(resultPitch, resultYaw), nil
end
local function fixClientCamera()
if not antiAimState.active then return end
local cam = workspace.CurrentCamera
local char = player.Character
if not cam or not char then return end
local hrp = char:FindFirstChild("HumanoidRootPart")
if not hrp then return end
local x, y = cam.CFrame:ToOrientation()
local serverAngles = getServerAngles(x, y)
local diffPitch = x - serverAngles.X
local diffYaw = normalizeAngle(y - serverAngles.Y)
pcall(function()
hrp.CFrame = hrp.CFrame * CFrame.fromOrientation(diffPitch, diffYaw, 0)
end)
end
local function startHooks()
if antiAimState.encodeHook then return end
local modules = replicatedStorage:FindFirstChild("Modules")
local utilityModule = modules and modules:FindFirstChild("Utility", true)
if not utilityModule then return end
local ok, utility = pcall(require, utilityModule)
if not ok or type(utility) ~= "table" or type(utility.EncodeCameraRotation) ~= "function" then return end
antiAimState.originalEncode = utility.EncodeCameraRotation
antiAimState.encodeHook = hookfunction(antiAimState.originalEncode, newcclosure(function(self, rotation, ...)
if antiAimState.active and typeof(rotation) == "Vector2" then
local adjusted, extended = getServerAngles(rotation.X, rotation.Y)
if extended then return extended end
return antiAimState.originalEncode(self, adjusted, ...)
end
return antiAimState.originalEncode(self, rotation, ...)
end))
pcall(runService.UnbindFromRenderStep, runService, antiAimState.renderId)
runService:BindToRenderStep(antiAimState.renderId, Enum.RenderPriority.Camera.Value + 1, fixClientCamera)
end
local function stopHooks()
if antiAimState.encodeHook and antiAimState.originalEncode then
pcall(hookfunction, antiAimState.encodeHook, antiAimState.originalEncode)
end
antiAimState.encodeHook = nil
antiAimState.originalEncode = nil
antiAimState.lastYaw = nil
pcall(runService.UnbindFromRenderStep, runService, antiAimState.renderId)
end
function app.startAntiAimHooks()
startHooks()
end
function app.stopAntiAimHooks()
stopHooks()
end
function app.startAntiAim()
antiAimState.active = true
config.antiAim = true
startHooks()
end
function app.stopAntiAim()
antiAimState.active = false
config.antiAim = false
stopHooks()
end
function app.antiAimHooksNeeded()
return config.antiAim == true
end
local fakePositionConnection = nil
local fakePositionDeathConnection = nil
local fakePositionRootPart = nil
local fakePositionVirtualPosition = nil
local fakePositionIndex = 0
local fakePositionOffsets = {}
local function generateFakePositionOffsets()
local offsets = {}
local used = {}
for i = 1, 3 do
local offset
repeat
local x = math.random(17000000, 20000000)
local z = math.random(17000000, 20000000)
if math.random(0, 1) == 0 then x = -x end
if math.random(0, 1) == 0 then z = -z end
offset = Vector3.new(x, 0, z)
until not used[tostring(offset)]
used[tostring(offset)] = true
offsets[i] = offset
end
fakePositionOffsets = offsets
fakePositionIndex = 0
end
local function bindFakePositionCharacter(character)
fakePositionDeathConnection = disconnect(fakePositionDeathConnection)
fakePositionRootPart = nil
fakePositionVirtualPosition = nil
local humanoid = character and character:FindFirstChildOfClass("Humanoid")
if humanoid then
fakePositionDeathConnection = track(humanoid.Died:Connect(function()
generateFakePositionOffsets()
fakePositionRootPart = nil
fakePositionVirtualPosition = nil
end))
end
end
local function publishPositionDesync(source, clientPosition, serverPosition)
pcall(function()
if type(getgenv) == "function" then
local genv = getgenv()
genv.position_desync_source = source
genv.client_position = clientPosition
genv.server_position = serverPosition
genv.v2_tp_pos = source == "v2" and genv.server_position or nil
end
end)
end
local function clearPositionDesync()
pcall(function()
if type(getgenv) == "function" then
local genv = getgenv()
genv.position_desync_source = nil
genv.client_position = nil
genv.server_position = nil
genv.v2_tp_pos = nil
end
end)
end
local function restoreFakePosition()
local root = fakePositionRootPart
local virtual = fakePositionVirtualPosition
if root and root.Parent and virtual and player.Character and root:IsDescendantOf(player.Character) then
pcall(function() root.Position = virtual end)
end
end
app.startFakePosition = function()
fakePositionConnection = disconnect(fakePositionConnection)
fakePositionDeathConnection = disconnect(fakePositionDeathConnection)
config.fakePosition = true
fakePositionRootPart = nil
fakePositionVirtualPosition = nil
generateFakePositionOffsets()
if player.Character then
bindFakePositionCharacter(player.Character)
end
fakePositionConnection = track(player.CharacterAdded:Connect(function(character)
bindFakePositionCharacter(character)
end))
local _angle = 0
local _realCFrame = nil
fakePositionConnection = track(runService.Heartbeat:Connect(function(dt)
if not config.fakePosition then return end
local _root = app.getHumanoidRootPart(player)
if not _root then return end
_realCFrame = _root.CFrame
local _speed = math.max(1, tonumber(config.fakePositionSpeed) or 30)
local _radius = math.max(1, tonumber(config.fakePositionRadius) or 500)
_angle = (_angle + dt * _speed * 0.6) % (math.pi * 2)
local _ox = math.cos(_angle) * _radius
local _oz = math.sin(_angle) * _radius
pcall(setPosition, _root, _realCFrame.Position + Vector3.new(_ox, 0, _oz))
end))
fakePositionConnection = track(runService.RenderStepped:Connect(function()
local _root = app.getHumanoidRootPart(player)
if config.fakePosition and _root and _realCFrame then pcall(function() _root.CFrame = _realCFrame end) end
end))
end
app.stopFakePosition = function()
config.fakePosition = false
fakePositionConnection = disconnect(fakePositionConnection)
fakePositionDeathConnection = disconnect(fakePositionDeathConnection)
restoreFakePosition()
fakePositionRootPart = nil
fakePositionVirtualPosition = nil
end
do
local sleepyHub = {
enabled = false,
character = nil,
depth = 5.8,
walkMode = true,
surfaceCamera = true,
autoNoclip = true,
visualizerEnabled = true,
autoHandoff = true,
visualizerColor = Color3.fromRGB(0, 162, 255),
panic = false,
panicMinX = -5,
panicMaxX = 5,
panicZ = false,
hideMeshes = true,
animationDesync = true,
zeroVelocity = true,
customPitch = 0,
customYaw = 0,
invertPitch = false,
virtualCFrame = nil,
originalParts = nil,
originalCollision = nil,
ghost = nil,
animationTrack = nil,
handoffTicks = 0,
keyCode = Enum.KeyCode.X,
cameraRenderId = "astral_sleepyhub_camera",
}
local sleepyHubConnection = nil
local sleepyHubInput = userInputService
track(sleepyHubInput.InputBegan:Connect(function(input, gameProcessed)
if gameProcessed or sleepyHubInput:GetFocusedTextBox() then
return
end
if input.KeyCode == sleepyHub.keyCode then
if sleepyHub.enabled then
app.callFeature("stopSleepyHubMethod")
else
app.callFeature("startSleepyHubMethod")
end
end
end))
local function sleepyHubRestoreParts()
if sleepyHub.originalParts then
for _, data in sleepyHub.originalParts do
local part = data.part
if part and part.Parent then
pcall(function()
part.Transparency = data.transparency
end)
end
end
end
sleepyHub.originalParts = nil
end
local function sleepyHubCaptureParts()
sleepyHubRestoreParts()
local character = player.Character
if not character then
return
end
sleepyHub.originalParts = {}
for _, part in character:GetDescendants() do
if part:IsA("BasePart") or part:IsA("Decal") then
sleepyHub.originalParts[#sleepyHub.originalParts + 1] = {
part = part,
transparency = part.Transparency,
}
if sleepyHub.hideMeshes then
part.Transparency = 1
end
end
end
end
local function sleepyHubSetCollision(enabled)
local character = player.Character
if not character then
return
end
if enabled then
if not sleepyHub.originalCollision then
sleepyHub.originalCollision = {}
for _, part in character:GetDescendants() do
if part:IsA("BasePart") then
sleepyHub.originalCollision[part] = part.CanCollide
part.CanCollide = false
end
end
else
for part in sleepyHub.originalCollision do
if part and part.Parent then
part.CanCollide = false
end
end
end
elseif sleepyHub.originalCollision then
for part, canCollide in sleepyHub.originalCollision do
if part and part.Parent then
part.CanCollide = canCollide
end
end
sleepyHub.originalCollision = nil
end
end
local function sleepyHubPlayAnimation()
local character = player.Character
local humanoid = character and character:FindFirstChildOfClass("Humanoid")
if not humanoid then
return
end
pcall(function()
if sleepyHub.animationTrack and sleepyHub.animationTrack.IsPlaying then
sleepyHub.animationTrack.TimePosition = 1.48
sleepyHub.animationTrack:AdjustSpeed(0)
return
end
if sleepyHub.animationTrack then
sleepyHub.animationTrack:Stop()
sleepyHub.animationTrack:Destroy()
sleepyHub.animationTrack = nil
end
local animation = Instance.new("Animation")
animation.AnimationId = "rbxassetid://10714003221"
local trackAnimation = humanoid:LoadAnimation(animation)
trackAnimation.Priority = Enum.AnimationPriority.Action4
trackAnimation.Looped = true
trackAnimation:Play(0, 1, 0)
trackAnimation.TimePosition = 1.48
trackAnimation:AdjustSpeed(0)
sleepyHub.animationTrack = trackAnimation
end)
end
local function sleepyHubStopAnimation()
if sleepyHub.animationTrack then
pcall(function()
sleepyHub.animationTrack:Stop(0.1)
sleepyHub.animationTrack:Destroy()
end)
sleepyHub.animationTrack = nil
end
end
local function sleepyHubUpdateGhost()
if sleepyHub.enabled and sleepyHub.visualizerEnabled and sleepyHub.virtualCFrame then
if not sleepyHub.ghost or not sleepyHub.ghost.Parent then
local box = Instance.new("BoxHandleAdornment")
box.Name = "_MeowSleepyHubGhost"
box.Size = Vector3.new(2, 5, 1)
box.Color3 = sleepyHub.visualizerColor
box.Transparency = 0.55
box.AlwaysOnTop = true
box.ZIndex = 5
box.Adornee = workspace.Terrain
box.Parent = coreGui
sleepyHub.ghost = box
end
sleepyHub.ghost.CFrame = sleepyHub.virtualCFrame
sleepyHub.ghost.Color3 = sleepyHub.visualizerColor
elseif sleepyHub.ghost then
pcall(function()
sleepyHub.ghost:Destroy()
end)
sleepyHub.ghost = nil
end
end
local function sleepyHubClearPosition()
pcall(function()
local genv = getgenv()
if genv.position_desync_source == "sleepyhub" then
genv.position_desync_source = nil
genv.client_position = nil
genv.server_position = nil
genv.v2_tp_pos = nil
end
end)
end
local function sleepyHubStop()
sleepyHub.enabled = false
config.sleepyHubMethod = false
sleepyHubConnection = disconnect(sleepyHubConnection)
pcall(runService.UnbindFromRenderStep, runService, sleepyHub.cameraRenderId)
sleepyHubRestoreParts()
sleepyHubSetCollision(false)
sleepyHubStopAnimation()
local root = app.getHumanoidRootPart(player)
if root and root.Parent and sleepyHub.virtualCFrame then
pcall(function()
local shDelta = sleepyHub.virtualCFrame.Position - root.Position
if shDelta.Magnitude >= 0.01 then
root.AssemblyLinearVelocity = shDelta / (1 / 60)
task.defer(function()
pcall(function()
root.AssemblyLinearVelocity = zeroVector
root.AssemblyAngularVelocity = zeroVector
end)
end)
else
root.AssemblyLinearVelocity = zeroVector
root.AssemblyAngularVelocity = zeroVector
end
end)
end
sleepyHub.virtualCFrame = nil
sleepyHub.character = nil
sleepyHub.handoffTicks = 0
sleepyHubClearPosition()
sleepyHubUpdateGhost()
end
app.startSleepyHubMethod = function()
if sleepyHub.enabled then
return
end
local root = app.getHumanoidRootPart(player)
if not root then
return
end
sleepyHub.enabled = true
config.sleepyHubMethod = true
sleepyHub.character = player.Character
sleepyHub.virtualCFrame = root.CFrame
if sleepyHub.hideMeshes then
sleepyHubCaptureParts()
end
if sleepyHub.animationDesync then
sleepyHubPlayAnimation()
end
pcall(runService.UnbindFromRenderStep, runService, sleepyHub.cameraRenderId)
runService:BindToRenderStep(sleepyHub.cameraRenderId, 201, function()
if sleepyHub.enabled and sleepyHub.surfaceCamera then
local camera = workspace.CurrentCamera
if camera then
camera.CFrame = camera.CFrame + Vector3.new(0, sleepyHub.depth, 0)
end
end
end)
sleepyHubConnection = track(runService.Heartbeat:Connect(function(dt)
if not sleepyHub.enabled then
return
end
local character = player.Character
local humanoid = character and character:FindFirstChildOfClass("Humanoid")
local currentRoot = character and character:FindFirstChild("HumanoidRootPart")
if not currentRoot or not humanoid then
return
end
if sleepyHub.character ~= character then
sleepyHubRestoreParts()
sleepyHubSetCollision(false)
sleepyHub.character = character
sleepyHub.virtualCFrame = currentRoot.CFrame
if sleepyHub.hideMeshes then
sleepyHubCaptureParts()
end
if sleepyHub.animationDesync then
sleepyHubPlayAnimation()
end
end
if sleepyHub.handoffTicks > 0 then
sleepyHub.handoffTicks = sleepyHub.handoffTicks - 1
if sleepyHub.virtualCFrame then
local hoDelta = sleepyHub.virtualCFrame.Position - currentRoot.Position
if hoDelta.Magnitude >= 0.01 then
currentRoot.AssemblyLinearVelocity = hoDelta / (1 / 60)
end
publishPositionDesync("sleepyhub", sleepyHub.virtualCFrame.Position, currentRoot.Position)
end
return
end
if not sleepyHub.virtualCFrame then
sleepyHub.virtualCFrame = currentRoot.CFrame
end
local camera = workspace.CurrentCamera
local look = camera and camera.CFrame.LookVector or Vector3.new(0, 0, -1)
local yaw = math.atan2(-look.X, -look.Z)
local surfaceRotation = CFrame.Angles(0, yaw, 0)
if sleepyHub.walkMode then
local moveDirection = humanoid.MoveDirection
if moveDirection.Magnitude > 0 then
local nextPosition = sleepyHub.virtualCFrame.Position + moveDirection * humanoid.WalkSpeed * dt
sleepyHub.virtualCFrame = CFrame.new(nextPosition) * surfaceRotation
else
sleepyHub.virtualCFrame = CFrame.new(sleepyHub.virtualCFrame.Position) * surfaceRotation
end
else
sleepyHub.virtualCFrame = CFrame.new(sleepyHub.virtualCFrame.Position) * surfaceRotation
end
local undergroundPosition = sleepyHub.virtualCFrame.Position - Vector3.new(0, sleepyHub.depth, 0)
if sleepyHub.panic then
local minX = math.min(sleepyHub.panicMinX, sleepyHub.panicMaxX)
local maxX = math.max(sleepyHub.panicMinX, sleepyHub.panicMaxX)
local jitterX = minX + math.random() * (maxX - minX)
local jitterZ = sleepyHub.panicZ and ((math.random() - 0.5) * (maxX - minX)) or 0
undergroundPosition = undergroundPosition + Vector3.new(jitterX, 0, jitterZ)
end
local pitch = sleepyHub.invertPitch and sleepyHub.customPitch or 0
local pitchCFrame = CFrame.Angles(math.rad(pitch), math.rad(sleepyHub.customYaw), 0)
if sleepyHub.autoNoclip then
sleepyHubSetCollision(true)
end
if sleepyHub.zeroVelocity then
currentRoot.AssemblyLinearVelocity = zeroVector
currentRoot.AssemblyAngularVelocity = zeroVector
end
local shMoveDelta = undergroundPosition - currentRoot.Position
if shMoveDelta.Magnitude >= 0.01 then
currentRoot.AssemblyLinearVelocity = shMoveDelta / (1 / 60)
end
local shPitchAng = math.rad(sleepyHub.invertPitch and sleepyHub.customPitch or 0)
currentRoot.AssemblyAngularVelocity = Vector3.new(shPitchAng, math.atan2(-look.X, -look.Z), math.rad(sleepyHub.customYaw))
publishPositionDesync("sleepyhub", sleepyHub.virtualCFrame.Position, currentRoot.Position)
sleepyHub.updateGhost()
end))
end
sleepyHub.captureParts = sleepyHubCaptureParts
sleepyHub.restoreParts = sleepyHubRestoreParts
sleepyHub.setCollision = sleepyHubSetCollision
sleepyHub.playAnimation = sleepyHubPlayAnimation
sleepyHub.stopAnimation = sleepyHubStopAnimation
sleepyHub.updateGhost = sleepyHubUpdateGhost
app.sleepyHubHandoff = function()
if sleepyHub.enabled and sleepyHub.autoHandoff then
sleepyHub.handoffTicks = 2
end
end
app.stopSleepyHubMethod = sleepyHubStop
app.sleepyHubSettings = sleepyHub
end
do
local bowDaggerBypassActive = false
local bowDaggerBypassOriginalRaycast = nil
local bowDaggerBypassOriginalFindPart = nil
local bowDaggerBypassHijackedRemotes = setmetatable({}, { __mode = "k" })
local bowDaggerBypassHandler = nil
local bowDaggerBypassDescendantConn = nil
local bowDaggerBypassNames = { "projectile", "arrow", "bolt", "dagger", "rock", "pellet", "bullet", "sling", "dart", "spear", "knife", "blade" }
local function bowDaggerBypassIsProjectile(object)
if not object:IsA("BasePart") then
return false
end
local lowerName = object.Name:lower()
for index = 1, #bowDaggerBypassNames do
if lowerName:find(bowDaggerBypassNames[index]) then
return true
end
end
local velocityOk, velocityMagnitude = pcall(function()
return object.Velocity.Magnitude
end)
return velocityOk and velocityMagnitude > 50 and object.Size.Magnitude < 10
end
local function bowDaggerBypassAnnihilateRaycast()
local worldRoot = workspace
local rawOk, rawMeta = pcall(getrawmetatable, game)
if not rawOk or not rawMeta then
return
end
local oldIndex = rawMeta.__index
bowDaggerBypassOriginalRaycast = getmetatable(worldRoot).__index.Raycast
local setReadOk = pcall(setreadonly, rawMeta, false)
rawMeta.__index = newcclosure(function(targetTable, key)
if targetTable == worldRoot and key == "Raycast" then
return function(origin, direction, params)
local extendedDirection = direction.Unit * 999999999
local rayParams = RaycastParams.new()
if params then
if params.FilterType then
rayParams.FilterType = params.FilterType
end
if params.FilterDescendantsInstances then
rayParams.FilterDescendantsInstances = params.FilterDescendantsInstances
end
if params.IgnoreWater then
rayParams.IgnoreWater = params.IgnoreWater
end
end
if config.bowDaggerBypassIgnoreWalls then
rayParams.FilterType = Enum.RaycastFilterType.Include
local playerInstances = {}
for _, otherPlayer in Players:GetPlayers() do
if otherPlayer ~= player and otherPlayer.Character then
for _, part in otherPlayer.Character:GetChildren() do
if part:IsA("BasePart") then
playerInstances[#playerInstances + 1] = part
end
end
end
end
rayParams.FilterDescendantsInstances = playerInstances
end
local result = bowDaggerBypassOriginalRaycast(worldRoot, origin, extendedDirection, rayParams)
if config.bowDaggerBypassIgnoreWalls and not result then
return nil
end
return result
end
end
return oldIndex(targetTable, key)
end)
if setReadOk then
pcall(setreadonly, rawMeta, true)
end
bowDaggerBypassOriginalFindPart = worldRoot.FindPartOnRay
worldRoot.FindPartOnRay = function(ray, ignoreInstance, terrainCellsAreCubes, ignoreWater)
local extendedRay = Ray.new(ray.Origin, ray.Direction.Unit * 999999999)
return bowDaggerBypassOriginalFindPart(worldRoot, extendedRay, ignoreInstance, terrainCellsAreCubes, ignoreWater)
end
end
local function bowDaggerBypassRestoreRaycast()
local rawOk, rawMeta = pcall(getrawmetatable, game)
if rawOk and rawMeta and bowDaggerBypassOriginalRaycast then
local setReadOk = pcall(setreadonly, rawMeta, false)
rawMeta.__index = getmetatable(workspace).__index
if setReadOk then
pcall(setreadonly, rawMeta, true)
end
end
if bowDaggerBypassOriginalFindPart then
pcall(function()
workspace.FindPartOnRay = bowDaggerBypassOriginalFindPart
end)
end
bowDaggerBypassOriginalRaycast = nil
bowDaggerBypassOriginalFindPart = nil
end
local function bowDaggerBypassHijackRemote(remote)
if bowDaggerBypassHijackedRemotes[remote] then
return
end
bowDaggerBypassHijackedRemotes[remote] = true
local originalFireServer = remote.FireServer
remote.FireServer = function(remoteSelf, ...)
if not config.bowDaggerBypass then
return originalFireServer(remoteSelf, ...)
end
local args = { ... }
local remoteName = remote.Name:lower()
local remoteParent = remote.Parent and remote.Parent.Name:lower() or ""
local weaponRelated = remoteName:find("fire") or remoteName:find("shoot") or remoteName:find("launch")
or remoteName:find("attack") or remoteName:find("projectile") or remoteName:find("weapon")
or remoteName:find("sling") or remoteName:find("bow") or remoteName:find("dagger")
or remoteName:find("throw") or remoteName:find("arrow") or remoteName:find("bolt")
or remoteName:find("pellet") or remoteName:find("bullet") or remoteName:find("knife")
or remoteName:find("blade") or remoteParent:find("weapon") or remoteParent:find("slingshot")
or remoteParent:find("bow") or remoteParent:find("dagger")
if weaponRelated and config.bowDaggerBypassInfiniteRange then
local modifiedArgs = {}
for index, arg in args do
if typeof(arg) == "Vector3" then
local camPos = workspace.CurrentCamera.CFrame.Position
local direction = (arg - camPos).Unit
if config.bowDaggerBypassHeatSeeking then
local _, _, targetRoot, targetHead = findCombatTarget()
local aimPart = targetHead or targetRoot
if aimPart then
direction = (aimPart.Position - camPos).Unit
end
end
modifiedArgs[index] = camPos + direction * 999999999
elseif typeof(arg) == "CFrame" then
local camPos = workspace.CurrentCamera.CFrame.Position
local direction = arg.LookVector
if config.bowDaggerBypassHeatSeeking then
local _, _, targetRoot, targetHead = findCombatTarget()
local aimPart = targetHead or targetRoot
if aimPart then
direction = (aimPart.Position - camPos).Unit
end
end
modifiedArgs[index] = CFrame.lookAt(camPos, camPos + direction * 999999999)
else
modifiedArgs[index] = arg
end
end
local burstCount = config.bowDaggerBypassRapidFire and 5 or 1
for _ = 1, burstCount - 1 do
task.spawn(function()
pcall(function()
originalFireServer(remote, unpack(modifiedArgs))
end)
end)
end
return originalFireServer(remote, unpack(modifiedArgs))
end
return originalFireServer(remoteSelf, ...)
end
end
local function bowDaggerBypassScanAndHijack(parent)
if not parent then
return
end
for _, child in parent:GetChildren() do
if child:IsA("RemoteEvent") or child:IsA("RemoteFunction") then
pcall(bowDaggerBypassHijackRemote, child)
end
if #child:GetChildren() > 0 then
bowDaggerBypassScanAndHijack(child)
end
end
end
local function bowDaggerBypassEnableTeleport()
bowDaggerBypassHandler = track(runService.Heartbeat:Connect(function()
if not config.bowDaggerBypass or not config.bowDaggerBypassTeleportProjectiles then
return
end
local projectiles = {}
pcall(function()
for _, object in workspace:GetDescendants() do
if bowDaggerBypassIsProjectile(object) then
local velocityOk, velocityMagnitude = pcall(function()
return object.Velocity.Magnitude
end)
if velocityOk and velocityMagnitude > 0 then
projectiles[#projectiles + 1] = object
end
end
end
end)
for _, object in projectiles do
pcall(function()
local nearestPlayerData, nearestDist = nil, math.huge
for _, otherPlayer in Players:GetPlayers() do
if otherPlayer ~= player and otherPlayer.Character then
local hrp = otherPlayer.Character:FindFirstChild("HumanoidRootPart")
local head = otherPlayer.Character:FindFirstChild("Head")
local humanoid = otherPlayer.Character:FindFirstChildOfClass("Humanoid")
if hrp and humanoid and humanoid.Health > 0 and not otherPlayer.Character:FindFirstChildOfClass("ForceField") then
local sameTeam = player.Team and otherPlayer.Team and player.Team == otherPlayer.Team
if not sameTeam then
local targetPart = head or hrp
local dist = (object.Position - targetPart.Position).Magnitude
if dist < nearestDist and dist < (config.bowDaggerBypassRadius or 5000) then
nearestDist = dist
nearestPlayerData = { rootPart = hrp, head = head, humanoid = humanoid, targetPart = targetPart }
end
end
end
end
end
if nearestPlayerData then
local velocityOk, velocityUnit = pcall(function()
return object.Velocity.Unit
end)
if velocityOk then
local teleportPos = nearestPlayerData.targetPart.Position + (velocityUnit * 2)
object.Position = teleportPos
object.CFrame = CFrame.lookAt(teleportPos, nearestPlayerData.targetPart.Position)
if config.bowDaggerBypassInstantKill and nearestPlayerData.humanoid then
local damage = 9999 * (config.bowDaggerBypassDamageMult or 100)
nearestPlayerData.humanoid:TakeDamage(damage)
if nearestPlayerData.humanoid.Health <= 0 then
nearestPlayerData.humanoid.Health = 0
end
end
object:Destroy()
end
end
end)
end
end))
end
local function bowDaggerBypassSetPhysics(instance)
if not config.bowDaggerBypass then
return
end
if not bowDaggerBypassIsProjectile(instance) then
return
end
pcall(function()
for _, child in instance:GetChildren() do
if child:IsA("BodyForce") or child:IsA("BodyThrust") or child:IsA("BodyVelocity") or child:IsA("RocketPropulsion") then
child:Destroy()
end
end
if config.bowDaggerBypassNoGravity then
local bodyVel = Instance.new("BodyVelocity")
bodyVel.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
bodyVel.Velocity = instance.Velocity.Unit * (config.bowDaggerBypassInfiniteRange and 9999999 or 999999)
bodyVel.Name = "bowDaggerBypassVelocity"
bodyVel.Parent = instance
task.spawn(function()
while instance and instance.Parent do
task.wait(0.5)
if not config.bowDaggerBypass then
return
end
pcall(function()
if instance and instance.Parent and bodyVel and bodyVel.Parent then
bodyVel.Velocity = bodyVel.Velocity.Unit * 9999999
end
end)
end
end)
end
end)
end
local function bowDaggerBypassEnablePhysics()
for _, object in workspace:GetDescendants() do
pcall(bowDaggerBypassSetPhysics, object)
end
bowDaggerBypassDescendantConn = track(workspace.DescendantAdded:Connect(function(child)
task.wait(0.05)
pcall(bowDaggerBypassSetPhysics, child)
end))
end
app.startBowDaggerBypass = function()
if bowDaggerBypassActive then
return
end
bowDaggerBypassActive = true
config.bowDaggerBypass = true
bowDaggerBypassAnnihilateRaycast()
bowDaggerBypassScanAndHijack(replicatedStorage)
bowDaggerBypassScanAndHijack(workspace)
bowDaggerBypassEnableTeleport()
bowDaggerBypassEnablePhysics()
app.notify("Bow/Dagger Bypass", "Full bypass activated!")
end
app.stopBowDaggerBypass = function()
bowDaggerBypassActive = false
config.bowDaggerBypass = false
bowDaggerBypassHandler = disconnect(bowDaggerBypassHandler)
bowDaggerBypassDescendantConn = disconnect(bowDaggerBypassDescendantConn)
bowDaggerBypassRestoreRaycast()
app.notify("Bow/Dagger Bypass", "Bypass disabled")
end
local slingshotBypassConn, slingshotBypassStepped = nil, nil
local slingshotBypassProjA, slingshotBypassProjB = nil, nil
local slingshotBypassProjs = setmetatable({}, { __mode = "k" })
local slingshotBypassGeneration = 0
local function slingshotGlue()
local myHrp = app.getHumanoidRootPart(player)
if not myHrp then
return
end
local _, tpRootPart, tpHead = app.resolveTeleportationTarget()
local tpPart = tpHead or tpRootPart
if not tpPart then
local _, _, fallbackRoot, fallbackPart = findCombatTarget()
tpPart = fallbackPart or fallbackRoot
end
if not tpPart or not tpPart.Parent then
return
end
local destination = tpPart.Position + Vector3.new(0, 5, 0)
pcall(app.sharedTeleportTo, myHrp, tpPart, destination)
end
app.startSlingshotBypass = function()
local meowCat = app.catMark("startSlingshotBypass", {
whisker = "astral/startSlingshotBypass/whisker/a2ef29cf", purr = "astral/startSlingshotBypass/purr/92b47ae7", paw = "astral/startSlingshotBypass/paw/867e3a34",
claw = "astral/startSlingshotBypass/claw/3534077f", tail = "astral/startSlingshotBypass/tail/6fe17dfa", fur = "astral/startSlingshotBypass/fur/4be8d14d",
kitten = "astral/startSlingshotBypass/kitten/40c4a81b", tabby = "astral/startSlingshotBypass/tabby/a5255e82", calico = "astral/startSlingshotBypass/calico/d4d92699",
litter = "astral/startSlingshotBypass/litter/51b6f214", catnip = "astral/startSlingshotBypass/catnip/f4952f57", hairball = "astral/startSlingshotBypass/hairball/7ada35b9",
scratchpost = "astral/startSlingshotBypass/scratchpost/a20005e4", mittens = "astral/startSlingshotBypass/mittens/5a395d46",
})
slingshotBypassGeneration = slingshotBypassGeneration + 1
local generation = slingshotBypassGeneration
slingshotBypassConn = disconnect(slingshotBypassConn)
slingshotBypassStepped = disconnect(slingshotBypassStepped)
slingshotBypassProjA = disconnect(slingshotBypassProjA)
slingshotBypassProjB = disconnect(slingshotBypassProjB)
slingshotBypassProjs = setmetatable({}, { __mode = "k" })
slingshotBypassProjA = track(workspace.ChildAdded:Connect(function(object)
if not object:IsA("BasePart") then
return
end
if object.Name == "CoreProjectile" then
slingshotBypassProjs[object] = true
elseif object.Name == "Part" then
task.defer(function()
if config.slingshotBypass
and slingshotBypassGeneration == generation
and object.Parent
and object.AssemblyLinearVelocity.Magnitude > 50 then
slingshotBypassProjs[object] = true
end
end)
end
end))
slingshotBypassProjB = track(workspace.ChildRemoved:Connect(function(object)
slingshotBypassProjs[object] = nil
end))
for _, object in workspace:GetChildren() do
if object:IsA("BasePart") and object.Name == "CoreProjectile" then
slingshotBypassProjs[object] = true
end
end
slingshotBypassStepped = track(runService.Stepped:Connect(function()
if config.slingshotBypass then
pcall(slingshotGlue)
end
end))
local lastUpdate = 0
slingshotBypassConn = track(runService.Heartbeat:Connect(function()
if not config.slingshotBypass then
return
end
local now = tick()
if now - lastUpdate < 0.016 then
return
end
lastUpdate = now
pcall(function()
local myHrp = app.getHumanoidRootPart(player)
if not myHrp then
return
end
local controller = requireOptionalModule(player.PlayerScripts.Controllers.FighterController)
if not controller or not controller.LocalFighter then
return
end
local item = controller.LocalFighter.EquippedItem
if not item then
return
end
local _, targetCharacter, targetRoot, targetPart = findCombatTarget()
if not targetPart or not targetCharacter or not targetRoot then
return
end
local distance = (myHrp.Position - targetRoot.Position).Magnitude
if distance > (config.slingshotBypassManipRange or math.huge) then
return
end
if math.random(1, 100) > (config.slingshotBypassChance or 100) then
return
end
local fighter = manipulation.findFighter(controller, targetCharacter)
local hitbox = manipulation.resolveHitbox(targetPart, targetCharacter, fighter)
if not hitbox then
return
end
local targetPosition = hitbox.Position
local sendSpeed = config.slingshotBypassInstant and math.huge or (config.slingshotBypassSendSpeed or 299792458)
for projectile in slingshotBypassProjs do
if projectile and projectile.Parent then
local ok, projectilePosition = pcall(function()
return projectile.Position
end)
if ok and projectilePosition then
if sendSpeed == math.huge then
setProperty(projectile, "Position", targetPosition)
setProperty(projectile, "AssemblyLinearVelocity", zeroVector)
else
local direction = targetPosition - projectilePosition
if direction.Magnitude > 0.01 then
setProperty(projectile, "AssemblyLinearVelocity", direction.Unit * sendSpeed)
end
end
end
else
slingshotBypassProjs[projectile] = nil
end
end
local payload, tokenName = manipulation.buildPayload(item, targetPart, targetCharacter, controller)
manipulation.send(item, tokenName, payload)
end)
end))
end
app.stopSlingshotBypass = function()
slingshotBypassGeneration = slingshotBypassGeneration + 1
slingshotBypassConn = disconnect(slingshotBypassConn)
slingshotBypassStepped = disconnect(slingshotBypassStepped)
slingshotBypassProjA = disconnect(slingshotBypassProjA)
slingshotBypassProjB = disconnect(slingshotBypassProjB)
slingshotBypassProjs = setmetatable({}, { __mode = "k" })
if app.sharedTeleportRelease then
pcall(app.sharedTeleportRelease)
end
end
end
do
local function getLocalFighter()
local controller = requireOptionalModule(player.PlayerScripts.Controllers.FighterController)
if type(controller) ~= "table" then
return nil, nil
end
local ok, fighter = pcall(function()
return controller.LocalFighter
end)
if ok and fighter then
return fighter, controller
end
return nil, controller
end
function app.findRotationCameraTable(cached)
if type(cached) == "table" and typeof(cached.Rotation) == "Vector2" then
return cached
end
local candidates = {}
if type(filtergc) == "function" then
pcall(function()
local found = filtergc("function", { Name = "_UpdateCharacterRotation" }, true)
if type(found) == "function" then candidates[#candidates + 1] = found end
end)
end
if type(getgc) == "function" then
pcall(function()
for _, candidate in getgc(true) do
if type(candidate) == "function" then
local ok, info = pcall(debug.getinfo, candidate)
if ok and info and info.name == "_UpdateCharacterRotation" then
candidates[#candidates + 1] = candidate
end
end
end
end)
end
for _, candidate in candidates do
local ok, upvalues = pcall(debug.getupvalues, candidate)
if ok and type(upvalues) == "table" then
for _, value in upvalues do
if type(value) == "table" and typeof(value.Rotation) == "Vector2" then
return value
end
end
end
end
return nil
end
do
local riotConn = nil
local riotLast = 0
local riotCamTable = nil
local riotFaceId = "__riotAbuserFace"
local function riotResolveTarget()
local name = config.riotAbuserTargetName
if name ~= nil and name ~= "" and name ~= "Closest" then
local namedPlayer = players:FindFirstChild(name)
local valid, namedRoot = app.teleportationIsValid(namedPlayer, false)
if valid and namedRoot then
return namedRoot, app.getTeleportationAttachPart(namedPlayer.Character)
end
end
local _, targetRoot, head = app.resolveTeleportationTarget()
return targetRoot, head
end
app.riotResolveTarget = riotResolveTarget
local function riotNormalizeAngle(angle)
return (angle + math.pi) % (2 * math.pi) - math.pi
end
local function riotFaceBody()
if not config.riotAbuser or not riotCamTable then
return
end
local targetRoot = riotResolveTarget()
if not targetRoot or not targetRoot.Parent then
return
end
local myRoot = app.getHumanoidRootPart(player)
if not myRoot then
return
end
local targetHead = targetRoot.Parent:FindFirstChild("Head")
local targetOrientation = targetRoot.Orientation
local targetYaw = math.rad(targetOrientation.Y)
local yaw = math.atan2(-math.sin(targetYaw), -math.cos(targetYaw))
local pitch = 0
if targetHead then
pitch = math.rad(targetHead.Orientation.X)
end
riotCamTable.Rotation = Vector2.new(-pitch, riotNormalizeAngle(yaw + math.pi))
end
local function riotFace()
pcall(riotFaceBody)
end
local function riotLocateCamTable()
riotCamTable = app.findRotationCameraTable(riotCamTable)
end
local function riotStep()
if not config.riotAbuser then
return
end
local currentTime = tick()
if currentTime - riotLast < 0.016 then
return
end
riotLast = currentTime
local myRoot = app.getHumanoidRootPart(player)
if not myRoot then
return
end
local characterHumanoid = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
if not characterHumanoid or characterHumanoid.Health <= 0 then
return
end
local targetRoot, head = riotResolveTarget()
local targetPart = head or targetRoot
if not targetRoot or not targetPart then
return
end
local distance = tonumber(config.riotAbuserDistance) or 5
local pitch = math.rad(targetRoot.Orientation.X)
local yaw = math.rad(targetRoot.Orientation.Y)
local forward = Vector3.new(
-math.sin(yaw) * math.cos(pitch),
math.sin(pitch),
-math.cos(yaw) * math.cos(pitch)
)
local frontPosition = targetRoot.Position + forward * distance
if not app.validVector(frontPosition) then
return
end
pcall(app.buildTeleportationConstraint, myRoot, targetPart, frontPosition)
end
app.riotAbuserActive = false
app.startRiotAbuser = function()
if app.riotAbuserActive then
return
end
app.riotAbuserActive = true
config.riotAbuser = true
antiAimLastStep = 0
riotLast = 0
riotLocateCamTable()
app.startAntiAimHooks()
riotLocateCamTable()
app.riotFaceApply = riotFace
pcall(function() runService:UnbindFromRenderStep(riotFaceId) end)
pcall(function()
runService:BindToRenderStep(riotFaceId, Enum.RenderPriority.Character.Value - 1, riotFace)
end)
riotConn = disconnect(riotConn)
riotConn = track(runService.Heartbeat:Connect(function()
pcall(riotStep)
end))
end
app.stopRiotAbuser = function()
app.riotAbuserActive = false
config.riotAbuser = false
riotConn = disconnect(riotConn)
app.riotFaceApply = nil
pcall(function() runService:UnbindFromRenderStep(riotFaceId) end)
app.clearTeleportConstraint()
if not app.antiAimHooksNeeded() then
app.stopAntiAimHooks()
end
end
end
end
app.internalastralGeneration = (tonumber(app.internalastralGeneration) or 0) + 1
app.loadGeneration = app.internalastralGeneration
app.sharedArmed = false
task.spawn(function()
local uiReady = false
local uiStage = "bootstrap"
local uiOk, uiError = xpcall(function()
if app.loadGeneration ~= app.internalastralGeneration then
return
end
if app.config then
local c = app.config
if c.VoidAxisX == nil then
c.VoidAxisX = true
end
if c.VoidAxisY == nil then
c.VoidAxisY = true
end
if c.VoidAxisZ == nil then
c.VoidAxisZ = true
end
if c.EnXA == nil then
c.EnXA = true
end
if c.EnYA == nil then
c.EnYA = true
end
if c.EnZA == nil then
c.EnZA = true
end
end
uiStage = "loading LinoriaLib"
local linoriaRepo = "https://raw.githubusercontent.com/mstudio45/LinoriaLib/main/"
local function loadRemote(path)
local lastError = "unknown error"
local env = getgenv and getgenv() or _G
local compiler = (type(loadstring) == "function" and loadstring)
or (type(env) == "table" and type(env.loadstring) == "function" and env.loadstring)
local requestFunction = request or http_request
or (type(env) == "table" and (env.request or env.http_request))
for attempt = 1, 3 do
local url = linoriaRepo .. path
local sourceOk, source = pcall(function()
return game:HttpGet(url)
end)
if not sourceOk or type(source) ~= "string" or #source == 0 then
if type(requestFunction) == "function" then
local requestOk, response = pcall(requestFunction, {
Url = url,
Method = "GET",
})
if requestOk and type(response) == "table"
and (tonumber(response.StatusCode) == 200 or response.Success == true)
and type(response.Body) == "string" and #response.Body > 0 then
sourceOk = true
source = response.Body
elseif requestOk and type(response) == "table" then
lastError = "HTTP " .. tostring(response.StatusCode or "unknown")
elseif not requestOk then
lastError = tostring(response)
end
end
end
if sourceOk and type(source) == "string" and #source > 0 then
if type(compiler) == "function" then
local compileOk, chunk, compileError = pcall(compiler, source)
if compileOk and type(chunk) == "function" then
local runOk, result = pcall(chunk)
if runOk then
if result ~= nil then return result end
local globalName = path == "Library.lua" and "Library"
or (path == "addons/ThemeManager.lua" and "ThemeManager"
or (path == "addons/SaveManager.lua" and "SaveManager" or nil))
local fallback = globalName and ((type(env) == "table" and env[globalName]) or _G[globalName])
if fallback ~= nil then return fallback end
lastError = "module executed but returned nil"
else
lastError = tostring(result)
end
else
lastError = tostring(compileError or chunk)
end
else
lastError = "loadstring is unavailable"
end
elseif not sourceOk or type(source) ~= "string" or #source == 0 then
lastError = lastError ~= "unknown error" and lastError or "empty HTTP response"
end
if attempt < 3 then task.wait(0.75) end
end
error("[astral] LinoriaLib " .. path .. " failed to load: " .. lastError)
end
library = loadRemote("Library.lua")
themeManager = loadRemote("addons/ThemeManager.lua")
saveManager = loadRemote("addons/SaveManager.lua")
if type(library) ~= "table" or type(library.CreateWindow) ~= "function" then
error("[astral] LinoriaLib Library.lua returned an invalid library")
end
if type(library.Toggles) ~= "table" then
library.Toggles = getgenv().Toggles
end
if type(library.Options) ~= "table" then
library.Options = getgenv().Options
end
uiStage = "creating main window"
local linoriaWindow = library:CreateWindow({
Title = "Astral.cc - V1.2",
Center = true,
AutoShow = true,
TabPadding = 8,
MenuFadeTime = 0.2,
})
if not linoriaWindow then
error("[astral] LinoriaLib CreateWindow returned nil")
end
app.uiIgnored = { MenuKeybind = true }
local tabs = {}
uiStage = "initializing shared helpers"
local importedHelpersOk, importedHelpersError = pcall(function()
local playerService = players
local replicatedStorageService = replicatedStorage
local runServiceRef = runService
local workspaceRef = workspace
local userInputServiceRef = userInputService
local collectionServiceRef = collectionService
local replicatedFirstRef = replicatedFirst
local localPlayer = player
local camera = workspaceRef.CurrentCamera
local function getCamera()
return workspaceRef.CurrentCamera
end
local function worldToScreen(worldPos, cam)
cam = cam or workspaceRef.CurrentCamera
if not cam or not worldPos then return nil, false end
local v, onScreen = cam:WorldToViewportPoint(worldPos)
if not onScreen or v.Z <= 0 then return v, false end
return v, true
end
local function screenCenter(cam)
cam = cam or workspaceRef.CurrentCamera
if not cam then return Vector2.zero end
return cam.ViewportSize / 2
end
local lobbyCache = { t = 0, v = false }
local function isLobbyVisible()
local now = os.clock()
if now - lobbyCache.t < 0.1 then return lobbyCache.v end
lobbyCache.t = now
local pg = localPlayer:FindFirstChild("PlayerGui")
local mg = pg and pg:FindFirstChild("MainGui")
local mf = mg and mg:FindFirstChild("MainFrame")
local lb = mf and mf:FindFirstChild("Lobby")
local cur = lb and lb:FindFirstChild("Currency")
lobbyCache.v = cur ~= nil and cur.Visible == true
return lobbyCache.v
end
local Scheduler = {
_render = {},
_renderIdx = {},
_heartbeat = {},
_heartbeatIdx = {},
_renderConn = nil,
_heartbeatConn = nil,
}
local function listFor(loop)
return loop == "RenderStepped" and Scheduler._render or Scheduler._heartbeat
end
local function indexFor(loop)
return loop == "RenderStepped" and Scheduler._renderIdx or Scheduler._heartbeatIdx
end
getgenv().Scheduler = getgenv().Scheduler or {}
Scheduler = getgenv().Scheduler
Scheduler._render       = Scheduler._render       or {}
Scheduler._renderIdx    = Scheduler._renderIdx    or {}
Scheduler._heartbeat    = Scheduler._heartbeat    or {}
Scheduler._heartbeatIdx = Scheduler._heartbeatIdx or {}
function Scheduler.add(name, loop, interval, fn, priority)
local list = listFor(loop)
local idx  = indexFor(loop)
if list[name] then
list[name].fn = fn
list[name].interval = interval or 0
return
end
local entry = {
name = name,
fn = fn,
interval = interval or 0,
last = 0,
}
list[name] = entry
idx[#idx + 1] = entry
Scheduler:_ensureConnection(loop)
end
function Scheduler.remove(name, loop)
local list = listFor(loop)
local idx  = indexFor(loop)
local entry = list[name]
if not entry then return end
list[name] = nil
for i = #idx, 1, -1 do
if idx[i] == entry then
table.remove(idx, i)
break
end
end
end
function Scheduler.clear()
table.clear(Scheduler._render)
table.clear(Scheduler._renderIdx)
table.clear(Scheduler._heartbeat)
table.clear(Scheduler._heartbeatIdx)
if Scheduler._renderConn then Scheduler._renderConn:Disconnect() Scheduler._renderConn = nil end
if Scheduler._heartbeatConn then Scheduler._heartbeatConn:Disconnect() Scheduler._heartbeatConn = nil end
end
function Scheduler:_ensureConnection(loop)
if loop == "RenderStepped" and not Scheduler._renderConn then
Scheduler._renderConn = runServiceRef.RenderStepped:Connect(function(dt)
Scheduler._tick(Scheduler._renderIdx, dt)
end)
elseif loop == "Heartbeat" and not Scheduler._heartbeatConn then
Scheduler._heartbeatConn = runServiceRef.Heartbeat:Connect(function(dt)
Scheduler._tick(Scheduler._heartbeatIdx, dt)
end)
end
end
function Scheduler._tick(idx, dt)
local now = os.clock()
for i = 1, #idx do
local entry = idx[i]
local interval = entry.interval
if interval <= 0 or now - entry.last >= interval then
entry.last = now
local ok, err = pcall(entry.fn, dt)
if not ok then
warn("[Scheduler:" .. entry.name .. "]", err)
end
end
end
end
getgenv().Scheduler = Scheduler
getgenv().Targeting = getgenv().Targeting or {
IgnoreEnabled = false,
IgnoreList = {},
AntiKatana = false,
}
local antikatana = false
local katanausers = {}
getgenv().AntiBait = getgenv().AntiBait or {
Enabled          = false,
PreventFPDeath   = true,
PreventOOBTag    = true,
RescueTeleport   = true,
SafeFallbackPos  = Vector3.new(0, 500, 0),
MaxBoundsXZ      = 32000,
MinY             = -500,
MaxY             = 100000,
RescueInterval   = 0.15,
_origFallenParts = nil,
_lastSafePos     = nil,
_conns           = {},
}
local AntiBait = getgenv().AntiBait
function AntiBait.Enable()
if AntiBait.Enabled then return end
AntiBait.Enabled = true
if AntiBait.PreventFPDeath then
pcall(function() AntiBait._origFallenParts = workspace.FallenPartsDestroyHeight end)
local function setFP(v)
local ok = pcall(function()
local sp = getgenv().sethiddenproperty or sethiddenproperty
if sp then sp(workspace, "FallenPartsDestroyHeight", v)
else workspace.FallenPartsDestroyHeight = v end
end)
if not ok then pcall(function() workspace.FallenPartsDestroyHeight = v end) end
end
setFP(0/0)
AntiBait._conns[#AntiBait._conns+1] = task.spawn(function()
while AntiBait.Enabled do
task.wait(0.5)
if AntiBait.PreventFPDeath then
local c = workspace.FallenPartsDestroyHeight
if c == c then setFP(0/0) end
end
end
end)
end
if AntiBait.PreventOOBTag then
local lp = localPlayer
local function removeTag(instance, tag)
if not instance or not instance:IsA("BasePart") then return end
pcall(function()
if collectionServiceRef:HasTag(instance, tag) then
collectionServiceRef:RemoveTag(instance, tag)
end
end)
end
local function sanitize(char)
if not char then return end
for _, part in char:GetDescendants() do
if part:IsA("BasePart") then
removeTag(part, "OutOfBoundsPart")
removeTag(part, "KillBrick")
end
end
end
sanitize(lp.Character)
AntiBait._conns[#AntiBait._conns+1] = lp.CharacterAdded:Connect(sanitize)
AntiBait._conns[#AntiBait._conns+1] = collectionServiceRef:GetInstanceAddedSignal("OutOfBoundsPart"):Connect(function(instance)
removeTag(instance, "OutOfBoundsPart")
end)
AntiBait._conns[#AntiBait._conns+1] = collectionServiceRef:GetInstanceAddedSignal("KillBrick"):Connect(function(instance)
removeTag(instance, "KillBrick")
end)
end
if AntiBait.RescueTeleport then
AntiBait._conns[#AntiBait._conns+1] = task.spawn(function()
while AntiBait.Enabled do
task.wait(AntiBait.RescueInterval)
if AntiBait.RescueTeleport then
local lp = localPlayer
local char = lp.Character
local hrp = char and char:FindFirstChild("HumanoidRootPart")
if hrp then
local p = hrp.Position
local rescue = math.abs(p.X) > AntiBait.MaxBoundsXZ
or math.abs(p.Z) > AntiBait.MaxBoundsXZ
or p.Y < AntiBait.MinY
or (p.Y > AntiBait.MaxY and p.Y < 1e8)
if rescue then
local safe = AntiBait._lastSafePos or AntiBait.SafeFallbackPos
pcall(function()
hrp.Position = safe
hrp.Orientation = Vector3.zero
hrp.AssemblyLinearVelocity = Vector3.zero
hrp.AssemblyAngularVelocity = Vector3.zero
end)
elseif math.abs(p.X) <= AntiBait.MaxBoundsXZ * 0.9
and math.abs(p.Z) <= AntiBait.MaxBoundsXZ * 0.9
and p.Y >= 0 and p.Y < 1e4 then
AntiBait._lastSafePos = p
end
end
end
end
end)
end
pcall(function() if setfflag then
setfflag("DFIntS2PhysicsSenderRate", "120")
setfflag("DFIntAssemblyHistoryBufferSize", "2147483648")
setfflag("DFIntAssemblyHistorySkipSize", "0")
end end)
task.defer(function()
local lib = rawget(getgenv(), "Library") or Library
if lib and lib.Notify then
pcall(function() lib:Notify("Anti-OOB enabled") end)
end
end)
end
function AntiBait.Disable()
AntiBait.Enabled = false
if AntiBait._origFallenParts ~= nil then
pcall(function()
local sp = getgenv().sethiddenproperty or sethiddenproperty
if sp then sp(workspace, "FallenPartsDestroyHeight", AntiBait._origFallenParts)
else workspace.FallenPartsDestroyHeight = AntiBait._origFallenParts end
end)
AntiBait._origFallenParts = nil
end
for _, c in AntiBait._conns do
pcall(function()
if typeof(c) == "RBXScriptConnection" then c:Disconnect()
elseif type(c) == "thread" then task.cancel(c) end
end)
end
AntiBait._conns = {}
end
function AntiBait.SetEnabled(enabled)
if enabled then
AntiBait.Enable()
else
AntiBait.Disable()
end
end
getgenv().SetAntiBait = AntiBait.SetEnabled
end)
if not importedHelpersOk then
warn("[astral] shared helper initialization failed: " .. tostring(importedHelpersError))
end
local function makeFallbackColorPicker(options)
local picker = {
_value = (type(options) == "table" and options.Default) or Color3.new(1, 1, 1),
_callbacks = {},
}
function picker:OnChanged(callback)
self._callbacks[#self._callbacks + 1] = callback
pcall(callback, self._value)
return self
end
function picker:SetValue(value)
self._value = value
for index = 1, #self._callbacks do
pcall(self._callbacks[index], value)
end
end
return picker
end
do
local function remember(id, options)
if type(id) == "string" and type(options) == "table" and options.Persist == false then
app.uiIgnored[id] = true
end
end
local function quietOnChanged(element)
if type(element) == "table" then
element.OnChanged = function(self, callback)
self.Changed = callback
end
end
return element
end
local function makeSection(raw)
local section = { _raw = raw }
function section:AddToggle(id, options)
remember(id, options)
return quietOnChanged(raw:AddToggle(id, options))
end
function section:AddSlider(id, options)
remember(id, options)
return quietOnChanged(raw:AddSlider(id, options))
end
function section:AddColorPicker(id, options)
remember(id, options)
local pickerOptions = type(options) == "table" and options or {}
local pickerOk, picker = pcall(function()
return raw:AddLabel(pickerOptions.Text or tostring(id)):AddColorPicker(id, {
Default = pickerOptions.Default or Color3.new(1, 1, 1),
Title = pickerOptions.Text or tostring(id),
})
end)
if pickerOk and type(picker) == "table" then
return quietOnChanged(picker)
end
return makeFallbackColorPicker(options)
end
function section:AddDropdown(id, options)
remember(id, options)
if type(options) == "table" and options.Default == nil and not options.Multi
and type(options.Values) == "table" and options.Values[1] ~= nil then
options.Default = options.Values[1]
end
return quietOnChanged(raw:AddDropdown(id, options))
end
function section:AddLabel(text, wrap)
return raw:AddLabel(text, wrap)
end
function section:AddButton(text, callback)
if type(text) == "table" then
return raw:AddButton(text)
end
return raw:AddButton({ Text = text, Func = callback })
end
function section:AddDivider()
return raw:AddDivider()
end
return section
end
local function makeTabbox(raw)
local tabbox = { _raw = raw }
function tabbox:AddTab(name)
return makeSection(raw:AddTab(name))
end
return tabbox
end
local function makeTab(name, icon)
local raw = linoriaWindow:AddTab(name)
local tab = { _raw = raw }
function tab:AddLeftGroupbox(title)
return makeSection(raw:AddLeftGroupbox(title))
end
function tab:AddRightGroupbox(title)
return makeSection(raw:AddRightGroupbox(title))
end
function tab:AddLeftTabbox(title)
return makeTabbox(raw:AddLeftTabbox(title))
end
function tab:AddRightTabbox(title)
return makeTabbox(raw:AddRightTabbox(title))
end
return tab
end
uiStage = "creating tabs"
tabs.movement = makeTab("movement", "footprints")
tabs.evasion = makeTab("evasion", "ghost")
tabs.combat = makeTab("combat", "sword")
tabs.defense = makeTab("defense", "shield")
tabs.systems = makeTab("systems", "cpu")
tabs.character = makeTab("character", "user")
tabs.settings = makeTab("settings", "settings")
local motionBox = tabs.movement:AddRightGroupbox("motion")
motionBox:AddLabel("normal")
app.internalUi = app.internalUi or {}
local ui = app.internalUi
config.voidMode = "advanced"
local evasionOk, evasionErr = pcall(function()
local state = {
running = false, currentDistance = 500, teleportMode = "VOID_SPAM", voidSpamMode = "Random Far",
teleportInterval = 0.035, jitterStrength = 14,
distPlusX = 200000, distMinusX = 200000, distPlusY = 200000, distMinusY = 200000,
distPlusZ = 200000, distMinusZ = 200000,
teleportConnection = nil, originalCFrame = nil, voidHideLastCFrame = nil,
lastTeleport = 0, lastVelocityClear = 0,
voidX = math.random(-1e8, 1e8), voidZ = math.random(-1e8, 1e8),
voidYOffset = 0, voidYDir = 1,
voidDirX = math.random() * 2 - 1, voidDirZ = math.random() * 2 - 1,
voidElapsed = 0, voidYBase = 1e10 + (math.random() * 1e10 - 5e9),
voidDriftSpeed = 9e6, voidYDriftSpeed = 4e6, voidYDriftRange = 2e9, voidChaos = 0.98,
homeCFrame = nil, unloaded = false,
baitPulseEnabled = false, baitPulseRate = 2, baitPulseHeldMs = 300,
baitPulseConnection = nil, baitPulseLast = 0, baitPulseNext = false,
baitPulseBurst = 0, baitPulseArmFrames = 0, baitPulseCount = 0,
baitPulseHeldFrames = 0, baitPulseRefused = 0, baitPulseRing = 0,
baitPulsePart = nil, baitPulseRetryAt = 0,
baitPulseHoldCF = nil, baitPulseHoldUntil = 0, baitPulseOriginalCF = nil,
baitPulseMode = "Classic",
baitPulseJitter = 0.25,
baitPulseBurstCap = 6,
baitPulseArmFramesCfg = 12,
baitPulseProximityGate = 0,
baitPulseMinPartDist = 0,
baitPulseChainHold = false,
antiBaitEnabled = false,
antiBaitConnection = nil,
antiBaitMode = "Snap Safe",
antiBaitCooldown = 1.0,
antiBaitPartRadius = 60,
antiBaitKillRadius = 45,
antiBaitPlayerRadius = 24,
antiBaitPlayerThreshold = 0,
antiBaitWatchParts = true,
antiBaitWatchKillBricks = true,
antiBaitWatchPlayers = false,
antiBaitWatchForeignAnchors = true,
antiBaitWatchTeleportBursts = true,
antiBaitSafeCF = nil,
antiBaitSafeCFTime = 0,
antiBaitLastTrigger = 0,
antiBaitTriggerCount = 0,
antiBaitLastReason = "",
antiBaitOriginCF = nil,
antiBaitOriginTime = 0,
antiBaitParanoia = 1.0,
antiBaitVoidFar = 2e8,
antiBaitFakeDeath = false,
antiBaitHRPLastPos = nil,
antiBaitHRPLastTime = 0,
}
local hrp, character
local SAFE_FLOOR = 2
local SAFE_MAX_RISE = 800
local Feat = {}
local F = Feat
local BaitPulse = {}
local AntiBait = {}
local function notify(text)
pcall(app.notify, "evasion", tostring(text), 4)
end
local function setToggle(id, value)
pcall(function()
library.Toggles[id]:SetValue(value)
end)
end
local function movementActive()
return state.running == true
or config.voidspam == true
or app.voidspamRunning == true
or config.riotAbuser == true
end
local function updateChar(newCharacter)
character = newCharacter
hrp = nil
state.antiBaitSafeCF = nil
state.antiBaitSafeCFTime = 0
state.antiBaitOriginCF = nil
state.antiBaitOriginTime = 0
state.antiBaitHRPLastPos = nil
state.antiBaitHRPLastTime = 0
if character then
hrp = character:WaitForChild("HumanoidRootPart", 5)
end
end
local function safeTeleport(pos)
if not hrp then return end
local x, y, z = pos.X, math.clamp(pos.Y, SAFE_FLOOR, hrp.Position.Y + SAFE_MAX_RISE), pos.Z
local params = RaycastParams.new()
params.FilterType = Enum.RaycastFilterType.Exclude
params.FilterDescendantsInstances = character and { character } or {}
local hit = workspace:Raycast(Vector3.new(x, y + 500, z), Vector3.new(0, -1000, 0), params)
if hit then y = math.max(hit.Position.Y + 3, SAFE_FLOOR) end
hrp.AssemblyLinearVelocity = Vector3.zero
hrp.AssemblyAngularVelocity = Vector3.zero
hrp.CFrame = CFrame.new(x, y, z)
end
F.safeTeleport = safeTeleport
local function rawVoidTeleport(pos)
if not hrp then return end
if tick() - state.lastVelocityClear > 0.2 then
state.lastVelocityClear = tick()
hrp.AssemblyLinearVelocity = Vector3.zero
hrp.AssemblyAngularVelocity = Vector3.zero
end
hrp.CFrame = CFrame.new(pos)
end
local function getVoidHidePosition()
if not hrp then return nil end
return Vector3.new(hrp.Position.X + 2e15, 999999, hrp.Position.Z + 2e15)
end
local function getDirectionalLimitOffset()
local s = state
local raw = Vector3.new(math.random(-s.distMinusX, s.distPlusX), math.random(-s.distMinusY, s.distPlusY), math.random(-s.distMinusZ, s.distPlusZ))
if raw.Magnitude <= 0 then return Vector3.zero end
return raw.Unit * math.min(raw.Magnitude, s.currentDistance)
end
local function computeVoidDriftDir(t)
local nx, nz, amplitude, frequency = 0, 0, 1, 0.0001
for _ = 1, 4 do
nx = nx + math.noise(t * frequency, 0) * amplitude
nz = nz + math.noise(0, t * frequency) * amplitude
frequency = frequency * 2.37
amplitude = amplitude * 0.5
end
nx = nx + math.sin(t * 0.00213) * math.cos(t * 0.00344) * 0.2
nz = nz + math.cos(t * 0.00131) * math.sin(t * 0.00579) * 0.2
local len = math.sqrt(nx * nx + nz * nz)
if len < 0.001 then return math.cos(t * 0.1), math.sin(t * 0.1) end
return nx / len, nz / len
end
local function getFarVoidPosition(dt)
local s = state
s.voidElapsed = s.voidElapsed + dt
if s.voidSpamMode == "Still Point" then return Vector3.new(s.voidX, s.voidYBase + s.voidYOffset, s.voidZ) end
if s.voidSpamMode == "Slow Drift" then
local dx, dz = computeVoidDriftDir(s.voidElapsed)
s.voidDirX = s.voidDirX + (dx - s.voidDirX) * s.voidChaos * dt * 10
s.voidDirZ = s.voidDirZ + (dz - s.voidDirZ) * s.voidChaos * dt * 10
s.voidX = s.voidX + s.voidDirX * s.voidDriftSpeed * dt
s.voidZ = s.voidZ + s.voidDirZ * s.voidDriftSpeed * dt
s.voidYOffset = s.voidYOffset + s.voidYDir * s.voidYDriftSpeed * dt
if math.abs(s.voidYOffset) >= s.voidYDriftRange then s.voidYDir = -s.voidYDir end
return Vector3.new(s.voidX, s.voidYBase + s.voidYOffset, s.voidZ)
end
if s.voidSpamMode == "Circle" then
local r = math.max(s.currentDistance * 1000, 1e9) * (1 + math.sin(s.voidElapsed))
return Vector3.new(s.voidX + math.cos(s.voidElapsed * 3) * r, s.voidYBase + s.voidYOffset, s.voidZ + math.sin(s.voidElapsed * 3) * r)
end
if s.voidSpamMode == "Figure Eight" then
local r = math.max(s.currentDistance * 2000, 2e9)
return Vector3.new(s.voidX + math.sin(s.voidElapsed * 2) * r, s.voidYBase + math.sin(s.voidElapsed * 4) * r * 0.1, s.voidZ + math.sin(s.voidElapsed * 3) * r)
end
if s.voidSpamMode == "Wide Sweep" then
local t = s.voidElapsed * 15
local r = math.max(s.currentDistance * 10000, 1e10)
return Vector3.new(s.voidX + math.sin(t) * r, s.voidYBase + math.cos(t * 1.5) * r * 0.1, s.voidZ + math.cos(t) * r)
end
if s.voidSpamMode == "Fast Bounce" then
local t = s.voidElapsed * 50
local r = math.max(s.currentDistance * 10000, 1e10) * math.sin(t)
return Vector3.new(s.voidX + r, s.voidYBase + math.cos(t) * 1e10, s.voidZ + r)
end
if s.voidSpamMode == "Blink" then
if tick() % 0.1 < 0.05 then return Vector3.new(s.voidX * 2, s.voidYBase + 1e11, s.voidZ * 2) end
return Vector3.new(s.voidX, s.voidYBase, s.voidZ)
end
if s.voidSpamMode == "Grid Hop" then
local cell = math.max(s.currentDistance * 5000, 5e8)
local step = math.floor(s.voidElapsed * 8)
local gx = (step % 5) - 2
local gz = (math.floor(step / 5) % 5) - 2
local gy = (step % 2 == 0) and 0 or cell * 0.18
return Vector3.new(s.voidX + gx * cell, s.voidYBase + gy, s.voidZ + gz * cell)
end
if s.voidSpamMode == "Height Wave" then
local t = s.voidElapsed * 6
local r = math.max(s.currentDistance * 3000, 2e9)
return Vector3.new(s.voidX + math.cos(t * 0.4) * r, s.voidYBase + math.sin(t) * r * 0.35, s.voidZ + math.sin(t * 0.4) * r)
end
if s.voidSpamMode == "Square Loop" then
local r = math.max(s.currentDistance * 4000, 3e9)
local t = (s.voidElapsed * 1.8) % 4
local side = math.floor(t)
local a = t - side
local x, z
if side == 0 then x = -r + a * 2 * r; z = -r
elseif side == 1 then x = r; z = -r + a * 2 * r
elseif side == 2 then x = r - a * 2 * r; z = r
else x = -r; z = r - a * 2 * r end
return Vector3.new(s.voidX + x, s.voidYBase + math.sin(s.voidElapsed * 8) * r * 0.05, s.voidZ + z)
end
if s.voidSpamMode == "Cross Sweep" then
local r = math.max(s.currentDistance * 6000, 4e9)
local t = s.voidElapsed * 4
local axis = math.floor(t) % 4
local a = math.sin(t * math.pi) * r
if axis == 0 then return Vector3.new(s.voidX + a, s.voidYBase, s.voidZ)
elseif axis == 1 then return Vector3.new(s.voidX, s.voidYBase + math.sin(t) * r * 0.08, s.voidZ + a)
elseif axis == 2 then return Vector3.new(s.voidX - a, s.voidYBase, s.voidZ)
else return Vector3.new(s.voidX, s.voidYBase - math.sin(t) * r * 0.08, s.voidZ - a) end
end
if s.voidSpamMode == "Stacked Steps" then
local cell = math.max(s.currentDistance * 3500, 2e9)
local step = math.floor(s.voidElapsed * 7)
local x = ((step % 7) - 3) * cell
local z = ((math.floor(step / 7) % 7) - 3) * cell
local y = (step % 5) * cell * 0.12
return Vector3.new(s.voidX + x, s.voidYBase + y, s.voidZ + z)
end
if s.voidSpamMode == "Noise Cloud" then
local r = math.max(s.currentDistance * 5000, 4e9)
local t = s.voidElapsed * 1.5
return Vector3.new(s.voidX + math.noise(t, 0, 0) * r, s.voidYBase + math.noise(0, t, 0) * r * 0.25, s.voidZ + math.noise(0, 0, t) * r)
end
if s.voidSpamMode == "Spiral" then
local r = math.max(s.currentDistance * 2000, 2e9)
local t = s.voidElapsed * 3
local radius = r * ((t % 6.28) / 6.28)
return Vector3.new(s.voidX + math.cos(t) * radius, s.voidYBase + math.sin(t * 0.5) * radius * 0.3, s.voidZ + math.sin(t) * radius)
end
if s.voidSpamMode == "Helix" then
local r = math.max(s.currentDistance * 2500, 2.5e9)
local t = s.voidElapsed * 4
local y = math.sin(t * 0.5) * r * 0.5
return Vector3.new(s.voidX + math.cos(t) * r, s.voidYBase + y, s.voidZ + math.sin(t) * r)
end
if s.voidSpamMode == "Lissajous" then
local r = math.max(s.currentDistance * 2000, 2e9)
local t = s.voidElapsed * 2.5
return Vector3.new(s.voidX + math.sin(t * 3) * r, s.voidYBase + math.sin(t * 5) * r * 0.2, s.voidZ + math.cos(t * 4) * r)
end
if s.voidSpamMode == "Ping Pong" then
local r = math.max(s.currentDistance * 4000, 4e9)
local t = (s.voidElapsed * 3) % 2
local u = t < 1 and t or (2 - t)
local x = -r + u * 2 * r
local y = math.sin(s.voidElapsed * 5) * r * 0.1
local z = math.cos(s.voidElapsed * 7) * r
return Vector3.new(s.voidX + x, s.voidYBase + y, s.voidZ + z)
end
if s.voidSpamMode == "Ripple" then
local r = math.max(s.currentDistance * 3000, 3e9)
local base = math.floor(s.voidElapsed * 2)
local phase = (s.voidElapsed * 2) % 1
local radius = r * phase
local a = base * 2.4 + phase * 1.6
return Vector3.new(s.voidX + math.cos(a) * radius, s.voidYBase + math.sin(base * 1.7) * r * 0.15, s.voidZ + math.sin(a) * radius)
end
if s.voidSpamMode == "Pendulum" then
local r = math.max(s.currentDistance * 4000, 4e9)
local swing = math.sin(s.voidElapsed * 2) * r
return Vector3.new(s.voidX + swing, s.voidYBase + math.abs(swing) * 0.15, s.voidZ + math.cos(s.voidElapsed * 2) * r * 0.6)
end
if s.voidSpamMode == "Torus" then
local R = math.max(s.currentDistance * 2000, 2e9)
local r = R * 0.4
local a = s.voidElapsed * 3
local b = s.voidElapsed * 7
local x = (R + r * math.cos(b)) * math.cos(a)
local y = r * math.sin(b)
local z = (R + r * math.cos(b)) * math.sin(a)
return Vector3.new(s.voidX + x, s.voidYBase + y, s.voidZ + z)
end
if s.voidSpamMode == "Lava Lamp" then
local r = math.max(s.currentDistance * 3000, 3e9)
local t = s.voidElapsed * 1.2
local nx = math.noise(t, 0, 0)
local ny = math.noise(0, t, 0)
local nz = math.noise(0, 0, t)
return Vector3.new(s.voidX + nx * r, s.voidYBase + ny * r * 0.7, s.voidZ + nz * r)
end
local r = math.max(s.currentDistance * 10000, 1e11)
local sign = math.random() > 0.5 and 1 or -1
local jitter = Vector3.new(math.random(-1e9, 1e9), math.random(-1e8, 1e8), math.random(-1e9, 1e9))
return Vector3.new(s.voidX + r * sign, s.voidYBase + jitter.Y, s.voidZ + r * sign) + jitter
end
local function performVoidStep(dt, phase)
if not hrp then return false end
dt = dt or state.teleportInterval
phase = phase or (state.voidElapsed + dt * 28)
if state.teleportMode == "VOID_HIDE" then
if not state.voidHideLastCFrame then state.voidHideLastCFrame = hrp.CFrame end
local hidePos = getVoidHidePosition()
if hidePos then rawVoidTeleport(hidePos) end
return true
end
if state.teleportMode == "VOID_SPAM" or state.teleportMode == "SPIRAL" or state.teleportMode == "HELIX" or state.teleportMode == "WAVE" then
rawVoidTeleport(getFarVoidPosition(dt))
return true
end
if state.teleportMode == "SPRINT" then
local look = hrp.CFrame.LookVector * state.currentDistance * 0.3
safeTeleport(hrp.Position + look)
return true
end
local offset
if state.teleportMode == "FORWARD" then
offset = hrp.CFrame.LookVector * state.currentDistance
elseif state.teleportMode == "CAMERA" and workspace.CurrentCamera then
offset = workspace.CurrentCamera.CFrame.LookVector * state.currentDistance
elseif state.teleportMode == "DIRECTIONAL" then
offset = getDirectionalLimitOffset()
else
local r1 = state.currentDistance * (0.60 + 0.40 * math.sin(phase * 2.3))
local r2 = state.currentDistance * (0.25 + 0.15 * math.sin(phase * 5.7))
local r3 = state.currentDistance * (0.10 + 0.10 * math.sin(phase * 11.3))
local oX = math.cos(phase * 7.1) * r1 + math.cos(phase * 13.4) * r2 + math.cos(phase * 21.9) * r3
local oZ = math.sin(phase * 7.1) * r1 + math.sin(phase * 13.4) * r2 + math.sin(phase * 21.9) * r3
local oY = math.sin(phase * 9) * r1 * 0.4 + math.sin(phase * 17) * r2 * 0.3
local jX = math.noise(phase * 6, 0, 0) * state.jitterStrength * 3 + (math.random() - 0.5) * state.jitterStrength * 2.5
local jY = math.noise(0, phase * 6, 0) * state.jitterStrength * 1.5 + (math.random() - 0.5) * state.jitterStrength * 1.2
local jZ = math.noise(0, 0, phase * 6) * state.jitterStrength * 3 + (math.random() - 0.5) * state.jitterStrength * 2.5
offset = Vector3.new(oX + jX, oY + jY, oZ + jZ)
end
safeTeleport(hrp.Position + offset)
return true
end
function F.resetVoidPattern()
local s = state
s.voidX = math.random(-1e8, 1e8)
s.voidZ = math.random(-1e8, 1e8)
s.voidYOffset = 0
s.voidYDir = 1
s.voidDirX = math.random() * 2 - 1
s.voidDirZ = math.random() * 2 - 1
s.voidElapsed = 0
s.voidYBase = 1e10 + (math.random() * 1e10 - 5e9)
end
function F.stopTeleport()
state.teleportConnection = disconnect(state.teleportConnection)
if state.teleportMode == "VOID_HIDE" and hrp and state.voidHideLastCFrame then
hrp.AssemblyLinearVelocity = Vector3.zero
hrp.AssemblyAngularVelocity = Vector3.zero
hrp.CFrame = state.voidHideLastCFrame
state.voidHideLastCFrame = nil
elseif hrp and state.originalCFrame then
hrp.AssemblyLinearVelocity = Vector3.zero
hrp.AssemblyAngularVelocity = Vector3.zero
hrp.CFrame = state.originalCFrame
end
state.originalCFrame = nil
end
function F.startTeleport()
state.teleportConnection = disconnect(state.teleportConnection)
if hrp then
state.originalCFrame = hrp.CFrame
end
local phase = 0
state.teleportConnection = track(runService.Heartbeat:Connect(function(dt)
if not state.running or not hrp then
return
end
if tick() - state.lastTeleport < state.teleportInterval then
return
end
state.lastTeleport = tick()
phase = phase + dt * 28
pcall(performVoidStep, dt, phase)
end))
end
local TRANSLOCATE_OFFSET = -5
local TRANSLOCATE_FALLBACK_MIN = 10000
local TRANSLOCATE_FALLBACK_MAX = 90000
local function insideOBB(pos, part)
local sz = part.Size
local shape = part:IsA("Part") and part.Shape or Enum.PartType.Block
if shape == Enum.PartType.Ball then
return (pos - part.Position).Magnitude <= math.max(sz.X, sz.Y, sz.Z) / 2
end
local lpos = part.CFrame:PointToObjectSpace(pos)
if shape == Enum.PartType.Cylinder then
return math.abs(lpos.X) <= sz.X / 2
and math.sqrt(lpos.Y * lpos.Y + lpos.Z * lpos.Z) <= math.max(sz.Y, sz.Z) / 2
end
return math.abs(lpos.X) <= sz.X / 2
and math.abs(lpos.Y) <= sz.Y / 2
and math.abs(lpos.Z) <= sz.Z / 2
end
local function parkIsSafe(pos)
if not pos then return false end
local okV, hit = pcall(function()
for _, vol in collectionService:GetTagged("OutOfBoundsPart") do
if insideOBB(pos, vol) then return true end
end
for _, kb in collectionService:GetTagged("KillBrick") do
if insideOBB(pos, kb) then return true end
end
return false
end)
return okV and hit == false
end
local function playerTooClose(origin)
if (state.baitPulseProximityGate or 0) <= 0 then return false end
for _, p in players:GetPlayers() do
if p ~= player and p.Character then
local tr = p.Character:FindFirstChild("HumanoidRootPart")
local hum = p.Character:FindFirstChildOfClass("Humanoid")
if tr and hum and hum.Health > 0 then
if (tr.Position - origin).Magnitude <= state.baitPulseProximityGate then return true end
end
end
end
return false
end
local function findBaitTarget(origin)
if tick() < (state.baitPulseRetryAt or 0) then return nil end
local ok, result = pcall(function()
local part = state.baitPulsePart
if part == nil or part.Parent == nil
or not collectionService:HasTag(part, "OutOfBoundsPart")
or part:GetAttribute("KillDelay") ~= 0 then
part = nil
for _, candidate in collectionService:GetTagged("OutOfBoundsPart") do
if candidate:GetAttribute("KillDelay") == 0
and candidate.Parent ~= nil
and candidate:IsA("Part")
and candidate.Shape == Enum.PartType.Block
and candidate.CFrame.UpVector.Y > 0.999
and parkIsSafe((candidate.CFrame
* CFrame.new(0, -candidate.Size.Y / 2 + TRANSLOCATE_OFFSET, 0)).Position) then
part = candidate
break
end
end
state.baitPulsePart = part
end
if part ~= nil then
local dest = part.CFrame * CFrame.new(0, -part.Size.Y / 2 + TRANSLOCATE_OFFSET, 0)
if (state.baitPulseMinPartDist or 0) > 0 and (dest.Position - origin).Magnitude < state.baitPulseMinPartDist then
state.baitPulsePart = nil
return nil
end
if parkIsSafe(dest.Position) then return dest end
state.baitPulsePart = nil
end
local ang = math.random() * math.pi * 2
local dist = TRANSLOCATE_FALLBACK_MIN
+ math.random() * (TRANSLOCATE_FALLBACK_MAX - TRANSLOCATE_FALLBACK_MIN)
local ring = Vector3.new(origin.X + math.cos(ang) * dist, origin.Y, origin.Z + math.sin(ang) * dist)
if parkIsSafe(ring) then
state.baitPulseRing = (state.baitPulseRing or 0) + 1
return CFrame.new(ring)
end
state.baitPulseRefused = (state.baitPulseRefused or 0) + 1
return nil
end)
if not ok then
state.baitPulsePart = nil
state.baitPulseRefused = (state.baitPulseRefused or 0) + 1
state.baitPulseRetryAt = tick() + 0.5
return nil
end
if result == nil then state.baitPulseRetryAt = tick() + 0.5 end
return result
end
local function baitHoldSeconds()
local ms = tonumber(state.baitPulseHeldMs) or 300
ms = math.max(0, math.min(1000, ms))
if ms <= 0 then return 0 end
local j = math.clamp(tonumber(state.baitPulseJitter) or 0.25, 0, 1)
return (ms * (1 + (math.random() * 2 - 1) * j)) / 1000
end
local function pulseBudget()
local n = tonumber(state.baitPulseRate) or 2
local cap = math.max(1, tonumber(state.baitPulseBurstCap) or 6)
return math.max(1, math.min(cap, math.floor(n)))
end
local function selectModeSteps()
local mode = state.baitPulseMode or "Classic"
if mode == "Classic" then return 1 end
if mode == "Rapid" then return math.random(1, 2) end
if mode == "Chaos" then return math.random(2, 4) end
if mode == "Layered" then return math.random(2, 3) end
if mode == "Ambush" then return 1 end
return 1
end
local function performSinglePulse(origin)
local target = findBaitTarget(origin)
if target == nil then return false end
local hold = baitHoldSeconds()
state.baitPulseOriginalCF = hrp.CFrame
state.baitPulseHoldCF = target
state.baitPulseHoldUntil = tick() + hold
state.baitPulseBurst = (state.baitPulseBurst or 0) + 1
state.baitPulseCount = (state.baitPulseCount or 0) + 1
pcall(function()
hrp.CFrame = target
hrp.AssemblyLinearVelocity = Vector3.zero
hrp.AssemblyAngularVelocity = Vector3.zero
end)
return true
end
function BaitPulse.tick(dt)
if not state.baitPulseEnabled then return end
if not movementActive() then
return
end
if not hrp then return end
local now = tick()
if state.baitPulseHoldCF ~= nil and now < (state.baitPulseHoldUntil or 0) then
local ok = pcall(function()
hrp.CFrame = state.baitPulseHoldCF
hrp.AssemblyLinearVelocity = Vector3.zero
hrp.AssemblyAngularVelocity = Vector3.zero
end)
if ok then state.baitPulseHeldFrames = (state.baitPulseHeldFrames or 0) + 1 end
return
end
if state.baitPulseHoldCF ~= nil then
state.baitPulseHoldCF = nil
state.baitPulseHoldUntil = 0
if state.baitPulseChainHold then
state.baitPulseChainHold = false
if state.baitPulseMode == "Layered" or state.baitPulseMode == "Chaos" then
local origin = state.baitPulseOriginalCF and state.baitPulseOriginalCF.Position or (hrp and hrp.Position) or Vector3.zero
performSinglePulse(origin)
return
end
end
state.baitPulseNext = true
state.baitPulseArmFrames = 0
end
if state.baitPulseNext then
local armTarget = math.max(1, tonumber(state.baitPulseArmFramesCfg) or 12)
state.baitPulseArmFrames = (state.baitPulseArmFrames or 0) + 1
if state.baitPulseArmFrames < armTarget then return end
if (state.baitPulseBurst or 0) >= pulseBudget() then
local interval = 1 / math.max(state.baitPulseRate or 2, 0.1)
if now - (state.baitPulseLast or 0) >= interval then
state.baitPulseBurst = 0
state.baitPulseLast = now
else
return
end
end
if state.baitPulseMode == "Ambush" then
local gate = (state.baitPulseProximityGate or 0)
if gate <= 0 then gate = 60 end
if not playerTooClose(hrp.Position) then
local any = false
for _, p in players:GetPlayers() do
if p ~= player and p.Character then
local tr = p.Character:FindFirstChild("HumanoidRootPart")
local hum = p.Character:FindFirstChildOfClass("Humanoid")
if tr and hum and hum.Health > 0 and (tr.Position - hrp.Position).Magnitude <= gate then any = true; break end
end
end
if not any then return end
end
end
if (state.baitPulseMode ~= "Ambush") and playerTooClose(hrp.Position) then return end
local steps = selectModeSteps()
local first = performSinglePulse(hrp.Position)
if not first then return end
if steps > 1 then
state.baitPulseChainHold = true
end
state.baitPulseNext = false
state.baitPulseArmFrames = 0
return
end
local interval = 1 / math.max(state.baitPulseRate or 2, 0.1)
if now - (state.baitPulseLast or 0) >= interval then
state.baitPulseLast = now
state.baitPulseNext = true
state.baitPulseArmFrames = 0
end
end
function BaitPulse.start()
state.baitPulseConnection = disconnect(state.baitPulseConnection)
state.baitPulseConnection = track(runService.Heartbeat:Connect(function(dt)
pcall(BaitPulse.tick, dt)
end))
end
function BaitPulse.stop()
state.baitPulseConnection = disconnect(state.baitPulseConnection)
state.baitPulseHoldCF = nil
state.baitPulseHoldUntil = 0
state.baitPulseNext = false
state.baitPulseArmFrames = 0
state.baitPulsePart = nil
state.baitPulseChainHold = false
end
function BaitPulse.force()
if not hrp then notify("No character.") return end
local target = findBaitTarget(hrp.Position)
if not target then notify("No safe bait target.") return end
state.baitPulseOriginalCF = hrp.CFrame
state.baitPulseHoldCF = target
state.baitPulseHoldUntil = tick() + baitHoldSeconds()
state.baitPulseCount = (state.baitPulseCount or 0) + 1
hrp.CFrame = target
hrp.AssemblyLinearVelocity = Vector3.zero
hrp.AssemblyAngularVelocity = Vector3.zero
notify("Forced bait pulse.")
end
function BaitPulse.resetCounters()
state.baitPulseCount = 0
state.baitPulseHeldFrames = 0
state.baitPulseRefused = 0
state.baitPulseRing = 0
notify("Bait counters reset.")
end
local function nearbyTagged(tag, origin, radius)
local list = {}
if not origin then return list end
for _, p in collectionService:GetTagged(tag) do
if p and p.Parent and p:IsA("BasePart") then
local d = (p.Position - origin).Magnitude
if d <= radius then list[#list+1] = { part = p, dist = d } end
end
end
return list
end
local function nearbyPlayers(origin, radius)
local list = {}
if not origin then return list end
for _, p in players:GetPlayers() do
if p ~= player and p.Character then
local tr = p.Character:FindFirstChild("HumanoidRootPart")
local hum = p.Character:FindFirstChildOfClass("Humanoid")
if tr and hum and hum.Health > 0 then
local d = (tr.Position - origin).Magnitude
if d <= radius then list[#list+1] = { player = p, dist = d } end
end
end
end
return list
end
local function snapshotSafeCF()
if hrp and hrp.Position.Y > -50 then
state.antiBaitSafeCF = hrp.CFrame
state.antiBaitSafeCFTime = tick()
end
end
local function stopAggressiveFeatures()
if state.running then
setToggle("Evasion", false)
if state.running then
state.running = false
Feat.stopTeleport()
end
end
if config.voidspam then
pcall(function() ui.voidspamToggle:SetValue(false) end)
end
if config.riotAbuser then
setToggle("riotAbuserEn", false)
pcall(app.stopRiotAbuser)
end
if config.fakePosition then
setToggle("fpEn", false)
pcall(app.stopFakePosition)
end
if state.baitPulseEnabled then
setToggle("BaitPulse", false)
if state.baitPulseEnabled then
state.baitPulseEnabled = false
BaitPulse.stop()
end
end
end
local function respond(mode, reason)
if not hrp then return end
if mode == "Snap Safe" then
if state.antiBaitSafeCF then
hrp.AssemblyLinearVelocity = Vector3.zero
hrp.AssemblyAngularVelocity = Vector3.zero
hrp.CFrame = state.antiBaitSafeCF
end
elseif mode == "Return Home" then
if state.homeCFrame then
hrp.AssemblyLinearVelocity = Vector3.zero
hrp.AssemblyAngularVelocity = Vector3.zero
hrp.CFrame = state.homeCFrame
elseif state.antiBaitSafeCF then
hrp.CFrame = state.antiBaitSafeCF
end
elseif mode == "Yank Void" then
local far = Vector3.new(
math.floor((math.random() * 2 - 1) * (state.antiBaitVoidFar or 2e8)),
9.99e8,
math.floor((math.random() * 2 - 1) * (state.antiBaitVoidFar or 2e8))
)
hrp.AssemblyLinearVelocity = Vector3.zero
hrp.AssemblyAngularVelocity = Vector3.zero
hrp.CFrame = CFrame.new(far)
elseif mode == "Reverse Yank" then
local vec = Vector3.zero
local origin = state.antiBaitSafeCF and state.antiBaitSafeCF.Position or hrp.Position
for _, entry in nearbyPlayers(origin, state.antiBaitPlayerRadius or 24) do
if entry.player.Character and entry.player.Character:FindFirstChild("HumanoidRootPart") then
vec = vec + (origin - entry.player.Character.HumanoidRootPart.Position)
end
end
if vec.Magnitude > 0.01 then vec = vec.Unit end
local target = origin + vec * 250
hrp.AssemblyLinearVelocity = Vector3.zero
hrp.AssemblyAngularVelocity = Vector3.zero
hrp.CFrame = CFrame.new(target)
elseif mode == "Stop Features" then
stopAggressiveFeatures()
elseif mode == "Fake Death" then
state.antiBaitFakeDeath = true
hrp.AssemblyLinearVelocity = Vector3.zero
hrp.AssemblyAngularVelocity = Vector3.zero
hrp.CFrame = CFrame.new(hrp.Position.X, -5000, hrp.Position.Z)
task.delay(0.35, function()
if hrp and state.antiBaitFakeDeath and state.antiBaitSafeCF then
hrp.CFrame = state.antiBaitSafeCF
hrp.AssemblyLinearVelocity = Vector3.zero
hrp.AssemblyAngularVelocity = Vector3.zero
end
state.antiBaitFakeDeath = false
end)
elseif mode == "Combo" then
stopAggressiveFeatures()
if state.antiBaitSafeCF then
hrp.CFrame = state.antiBaitSafeCF
hrp.AssemblyLinearVelocity = Vector3.zero
end
task.delay(0.05, function()
if hrp then
hrp.CFrame = CFrame.new(hrp.Position.X + math.random(-200, 200), 500, hrp.Position.Z + math.random(-200, 200))
hrp.AssemblyLinearVelocity = Vector3.zero
end
end)
end
state.antiBaitLastReason = reason or ""
end
local function detectionPass()
if not hrp then return 0, "" end
local now = tick()
local paranoia = math.clamp(state.antiBaitParanoia or 1.0, 0.1, 4.0)
local threatTotal = 0
local threatReasons = {}
if state.antiBaitWatchParts then
local list = nearbyTagged("OutOfBoundsPart", hrp.Position, (state.antiBaitPartRadius or 60) * paranoia)
if #list > 0 then
threatTotal = threatTotal + #list
threatReasons[#threatReasons+1] = #list .. " OOB"
end
end
if state.antiBaitWatchKillBricks then
local list = nearbyTagged("KillBrick", hrp.Position, (state.antiBaitKillRadius or 45) * paranoia)
if #list > 0 then
threatTotal = threatTotal + #list
threatReasons[#threatReasons+1] = #list .. " KB"
end
end
if state.antiBaitWatchPlayers then
local list = nearbyPlayers(hrp.Position, (state.antiBaitPlayerRadius or 24) * paranoia)
if #list > (state.antiBaitPlayerThreshold or 0) then
threatTotal = threatTotal + #list
threatReasons[#threatReasons+1] = #list .. " players"
end
end
if state.antiBaitWatchForeignAnchors then
local found = 0
for _, p in workspace:GetDescendants() do
if p:IsA("BasePart") and p.Anchored and p ~= hrp then
local d = (p.Position - hrp.Position).Magnitude
if d <= (state.antiBaitPartRadius or 60) * paranoia * 0.5 then
local owner = p:FindFirstAncestorOfClass("Model")
if owner and owner ~= character and owner:FindFirstChildOfClass("Humanoid") then
found = found + 1
end
end
end
if found > 3 then break end
end
if found > 0 then
threatTotal = threatTotal + found
threatReasons[#threatReasons+1] = found .. " anchored"
end
end
if state.antiBaitWatchTeleportBursts then
if state.antiBaitHRPLastPos and state.antiBaitHRPLastTime > 0 then
local dt = now - state.antiBaitHRPLastTime
if dt > 0 and dt < 1 then
local jump = (hrp.Position - state.antiBaitHRPLastPos).Magnitude
local rate = jump / dt
if rate > 20000 and not movementActive() then
threatTotal = threatTotal + 1
threatReasons[#threatReasons+1] = "TP burst " .. math.floor(rate)
end
end
end
state.antiBaitHRPLastPos = hrp.Position
state.antiBaitHRPLastTime = now
end
return threatTotal, table.concat(threatReasons, ", ")
end
function AntiBait.tick(dt)
if not state.antiBaitEnabled then return end
if not hrp then return end
local now = tick()
if now - (state.antiBaitSafeCFTime or 0) > 0.25 then
local idleThreats = detectionPass()
if idleThreats == 0 then snapshotSafeCF() end
end
local threats, reason = detectionPass()
if threats <= 0 then return end
local cooldown = math.max(0.1, tonumber(state.antiBaitCooldown) or 1.0)
if now - (state.antiBaitLastTrigger or 0) < cooldown then return end
state.antiBaitLastTrigger = now
state.antiBaitTriggerCount = (state.antiBaitTriggerCount or 0) + 1
respond(state.antiBaitMode or "Snap Safe", reason)
end
function AntiBait.start()
state.antiBaitConnection = disconnect(state.antiBaitConnection)
state.antiBaitConnection = track(runService.Heartbeat:Connect(function(dt)
pcall(AntiBait.tick, dt)
end))
end
function AntiBait.stop()
state.antiBaitConnection = disconnect(state.antiBaitConnection)
state.antiBaitFakeDeath = false
end
function AntiBait.resetCounters()
state.antiBaitTriggerCount = 0
state.antiBaitLastReason = ""
state.antiBaitLastTrigger = 0
notify("Anti-bait counters reset.")
end
function AntiBait.manualTrigger()
respond(state.antiBaitMode or "Snap Safe", "manual")
notify("Manual anti-bait triggered.")
end
function AntiBait.snapshotNow()
snapshotSafeCF()
notify("Anti-bait safe CF captured.")
end
local antiBaitHandle = { enabled1 = false, enabled2 = false }
local function applyAntiBait()
local legacy = getgenv().SetAntiBait
if type(legacy) == "function" then
pcall(legacy, antiBaitHandle.enabled1)
end
state.antiBaitEnabled = antiBaitHandle.enabled2
if state.antiBaitEnabled then
AntiBait.start()
else
AntiBait.stop()
end
end
local function onCharacterAdded(newChar)
pcall(Feat.stopTeleport)
pcall(BaitPulse.stop)
pcall(AntiBait.stop)
updateChar(newChar)
local waited = 0
while not hrp and waited < 3 do
task.wait(0.1)
waited = waited + 0.1
end
if not hrp then
return
end
if state.running then Feat.startTeleport() end
if state.baitPulseEnabled then BaitPulse.start() end
if state.antiBaitEnabled then AntiBait.start() end
end
track(player.CharacterAdded:Connect(function(newChar)
task.spawn(onCharacterAdded, newChar)
end))
track(player.CharacterRemoving:Connect(function()
updateChar(nil)
end))
if player.Character then
task.spawn(updateChar, player.Character)
end
local function addSlider(box, text, id, min, max, default, rounding, callback)
local control = box:AddSlider(id, { Text = text, Min = min, Max = max, Default = default, Rounding = rounding })
control:OnChanged(callback)
return control
end
local function addDropdown(box, text, id, values, default, callback)
local control = box:AddDropdown(id, { Text = text, Values = values, Default = default })
control:OnChanged(callback)
return control
end
local voidLeft = tabs.evasion:AddLeftGroupbox("Evasion")
local voidRight = tabs.evasion:AddRightGroupbox("Limits X/Y")
local voidZ = tabs.evasion:AddLeftGroupbox("Limits Z")
ui.evasionToggle = voidLeft:AddToggle("Evasion", { Text = "Evasion", Default = false })
ui.evasionToggle:OnChanged(function(b)
state.running = b == true
if b then
Feat.startTeleport()
notify("Evasion started.")
else
Feat.stopTeleport()
notify("Evasion stopped.")
end
end)
addDropdown(voidLeft, "Movement Mode", "TeleportMode", { "VOID_SPAM", "VOID_HIDE", "RANDOM", "CAMERA", "FORWARD", "DIRECTIONAL", "SPIRAL", "HELIX", "WAVE", "SPRINT" }, "VOID_SPAM", function(o)
state.teleportMode = o
end)
addDropdown(voidLeft, "Void Pattern", "VoidSpamMode", {
"Random Far", "Still Point", "Slow Drift", "Circle", "Figure Eight", "Wide Sweep", "Fast Bounce", "Blink",
"Grid Hop", "Height Wave", "Square Loop", "Cross Sweep", "Stacked Steps", "Noise Cloud",
"Spiral", "Helix", "Lissajous", "Ping Pong", "Ripple", "Pendulum", "Torus", "Lava Lamp",
}, "Random Far", function(o)
state.voidSpamMode = o
end)
voidLeft:AddButton("Reset Pattern", function()
Feat.resetVoidPattern()
notify("Pattern reset.")
end)
addSlider(voidLeft, "Distance", "Distance", 50, 50000000, 500, 0, function(v) state.currentDistance = v end)
addSlider(voidLeft, "Step Interval", "TeleportInterval", 0.01, 2, 0.035, 3, function(v) state.teleportInterval = v end)
addSlider(voidLeft, "Jitter Strength", "JitterStrength", 0, 60, 14, 0, function(v) state.jitterStrength = v end)
local limitSliders = {}
limitSliders.DistPlusX = addSlider(voidRight, "+X", "DistPlusX", 50, 50000000, 200000, 0, function(v) state.distPlusX = v end)
limitSliders.DistMinusX = addSlider(voidRight, "-X", "DistMinusX", 50, 50000000, 200000, 0, function(v) state.distMinusX = v end)
limitSliders.DistPlusY = addSlider(voidRight, "+Y", "DistPlusY", 50, 50000000, 200000, 0, function(v) state.distPlusY = v end)
limitSliders.DistMinusY = addSlider(voidRight, "-Y", "DistMinusY", 50, 50000000, 200000, 0, function(v) state.distMinusY = v end)
limitSliders.DistPlusZ = addSlider(voidZ, "+Z", "DistPlusZ", 50, 50000000, 200000, 0, function(v) state.distPlusZ = v end)
limitSliders.DistMinusZ = addSlider(voidZ, "-Z", "DistMinusZ", 50, 50000000, 200000, 0, function(v) state.distMinusZ = v end)
local function setLimits(plusX, minusX, plusY, minusY, plusZ, minusZ)
state.distPlusX, state.distMinusX = plusX, minusX
state.distPlusY, state.distMinusY = plusY, minusY
state.distPlusZ, state.distMinusZ = plusZ, minusZ
local values = {
DistPlusX = plusX, DistMinusX = minusX,
DistPlusY = plusY, DistMinusY = minusY,
DistPlusZ = plusZ, DistMinusZ = minusZ,
}
for id, value in values do
pcall(function() limitSliders[id]:SetValue(value) end)
end
end
voidZ:AddButton("Mirror", function()
local x = math.max(state.distPlusX, state.distMinusX)
local y = math.max(state.distPlusY, state.distMinusY)
local z = math.max(state.distPlusZ, state.distMinusZ)
setLimits(x, x, y, y, z, z)
notify("Limits mirrored.")
end)
voidZ:AddButton("Reset", function()
setLimits(200000, 200000, 200000, 200000, 200000, 200000)
notify("Limits reset.")
end)
local antiMethod1Box = tabs.defense:AddLeftGroupbox("Anti Bait Method 1")
local antiMethod2Box = tabs.defense:AddLeftGroupbox("Anti Bait Method 2")
antiMethod1Box:AddToggle("AntiBaitEnabled1", { Text = "Enable Anti-Bait", Default = false }):OnChanged(function(b)
antiBaitHandle.enabled1 = b == true
applyAntiBait()
end)
antiMethod1Box:AddToggle("antiBaitRescueTeleport", { Text = "rescue teleport", Default = true }):OnChanged(function(value)
if getgenv().AntiBait then getgenv().AntiBait.RescueTeleport = value == true end
end)
antiMethod1Box:AddToggle("antiBaitPreventDeath", { Text = "prevent fall death", Default = true }):OnChanged(function(value)
if getgenv().AntiBait then getgenv().AntiBait.PreventFPDeath = value == true end
end)
antiMethod1Box:AddToggle("antiBaitPreventTags", { Text = "remove out-of-bounds tags", Default = true }):OnChanged(function(value)
if getgenv().AntiBait then getgenv().AntiBait.PreventOOBTag = value == true end
end)
antiMethod2Box:AddToggle("AntiBaitEnabled2", { Text = "Enable Anti-Bait", Default = false }):OnChanged(function(b)
antiBaitHandle.enabled2 = b == true
applyAntiBait()
end)
addDropdown(antiMethod2Box, "Anti-Bait Mode", "AntiBaitMode", { "Snap Safe", "Return Home", "Yank Void", "Reverse Yank", "Stop Features", "Fake Death", "Combo" }, "Snap Safe", function(v)
if v then state.antiBaitMode = v end
end)
addSlider(antiMethod2Box, "Anti Cooldown (s)", "AntiBaitCooldown", 0.1, 10, 1.0, 1, function(v) state.antiBaitCooldown = v end)
addSlider(antiMethod2Box, "Paranoia", "AntiBaitParanoia", 0.1, 4, 1.0, 1, function(v) state.antiBaitParanoia = v end)
addSlider(antiMethod2Box, "OOB Radius", "AntiBaitPartRadius", 10, 400, 60, 0, function(v) state.antiBaitPartRadius = v end)
addSlider(antiMethod2Box, "KillBrick Radius", "AntiBaitKillRadius", 10, 400, 45, 0, function(v) state.antiBaitKillRadius = v end)
addSlider(antiMethod2Box, "Player Radius", "AntiBaitPlayerRadius", 5, 200, 24, 0, function(v) state.antiBaitPlayerRadius = v end)
addSlider(antiMethod2Box, "Player Threshold", "AntiBaitPlayerThreshold", 0, 20, 0, 0, function(v) state.antiBaitPlayerThreshold = v end)
antiMethod2Box:AddToggle("AntiBaitWatchParts", { Text = "Watch OutOfBoundsPart", Default = true }):OnChanged(function(b) state.antiBaitWatchParts = b end)
antiMethod2Box:AddToggle("AntiBaitWatchKillBricks", { Text = "Watch KillBricks", Default = true }):OnChanged(function(b) state.antiBaitWatchKillBricks = b end)
antiMethod2Box:AddToggle("AntiBaitWatchPlayers", { Text = "Watch Nearby Players", Default = false }):OnChanged(function(b) state.antiBaitWatchPlayers = b end)
antiMethod2Box:AddToggle("AntiBaitWatchForeignAnchors", { Text = "Watch Foreign Anchors", Default = true }):OnChanged(function(b) state.antiBaitWatchForeignAnchors = b end)
antiMethod2Box:AddToggle("AntiBaitWatchTeleportBursts", { Text = "Watch Teleport Bursts", Default = true }):OnChanged(function(b) state.antiBaitWatchTeleportBursts = b end)
antiMethod2Box:AddButton("Manual Anti-Bait", function() AntiBait.manualTrigger() end)
antiMethod2Box:AddButton("Snapshot Safe CF", function() AntiBait.snapshotNow() end)
antiMethod2Box:AddButton("Reset Anti Counters", function() AntiBait.resetCounters() end)
ui.antiCounterLabel = antiMethod2Box:AddLabel("Triggers: 0  |  Last: -")
task.spawn(function()
while not state.unloaded do
task.wait(0.5)
pcall(function()
if ui.baitCounterLabel then
ui.baitCounterLabel:SetText(("Pulses: %d  |  Held: %d  |  Refused: %d  |  Ring: %d"):format(
state.baitPulseCount or 0,
state.baitPulseHeldFrames or 0,
state.baitPulseRefused or 0,
state.baitPulseRing or 0))
end
if ui.antiCounterLabel then
ui.antiCounterLabel:SetText(("Triggers: %d  |  Last: %s"):format(
state.antiBaitTriggerCount or 0,
state.antiBaitLastReason ~= "" and state.antiBaitLastReason or "-"))
end
end)
end
end)
app.evasionState = state
app.crimsonBaitPulse = BaitPulse
app.crimsonAntiBait = AntiBait
app.evasionMovementActive = movementActive
app.evasionUnload = function()
state.unloaded = true
pcall(function()
if state.running then
state.running = false
Feat.stopTeleport()
end
end)
pcall(BaitPulse.stop)
pcall(AntiBait.stop)
end
end)
if not evasionOk then
warn("[astral] evasion tab failed: " .. tostring(evasionErr))
end
local defenseProtection = {
antiFling = false,
antiVoid = false,
antiKnockback = false,
safeCFrame = nil,
lastPosition = nil,
}
local function getDefenseRoot()
local character = player.Character
local root = character and character:FindFirstChild("HumanoidRootPart")
local humanoid = character and character:FindFirstChildOfClass("Humanoid")
if root and root:IsA("BasePart") and humanoid and humanoid.Health > 0 then
return root, humanoid
end
end
track(runService.Heartbeat:Connect(function()
local root = getDefenseRoot()
if not root then
defenseProtection.safeCFrame = nil
defenseProtection.lastPosition = nil
return
end
local position = root.Position
local velocity = root.AssemblyLinearVelocity
local angularVelocity = root.AssemblyAngularVelocity
if defenseProtection.antiVoid then
local fallenHeight = workspace.FallenPartsDestroyHeight
if position.Y > fallenHeight + 35 then
defenseProtection.safeCFrame = root.CFrame
elseif position.Y <= fallenHeight + 8 and defenseProtection.safeCFrame then
root.CFrame = defenseProtection.safeCFrame + Vector3.new(0, 8, 0)
root.AssemblyLinearVelocity = Vector3.zero
root.AssemblyAngularVelocity = Vector3.zero
position = root.Position
end
else
defenseProtection.safeCFrame = root.CFrame
end
if defenseProtection.antiFling then
if velocity.Magnitude > 180 or angularVelocity.Magnitude > 90 then
root.AssemblyLinearVelocity = Vector3.zero
root.AssemblyAngularVelocity = Vector3.zero
end
end
if defenseProtection.antiKnockback then
local previousPosition = defenseProtection.lastPosition
if previousPosition then
local displacement = position - previousPosition
if displacement.Magnitude > 8 and velocity.Magnitude > 55 then
root.AssemblyLinearVelocity = Vector3.zero
root.AssemblyAngularVelocity = Vector3.zero
end
end
end
defenseProtection.lastPosition = root.Position
end))
local antiFlingBox = tabs.defense:AddLeftGroupbox("anti fling")
antiFlingBox:AddToggle("antiFlingEn", { Text = "anti fling", Default = false }):OnChanged(function(value)
defenseProtection.antiFling = value == true
if not defenseProtection.antiFling then
defenseProtection.lastPosition = nil
end
end)
local antiVoidBox = tabs.defense:AddRightGroupbox("anti void")
antiVoidBox:AddToggle("antiVoidEn", { Text = "anti void", Default = false }):OnChanged(function(value)
defenseProtection.antiVoid = value == true
defenseProtection.safeCFrame = nil
local root = getDefenseRoot()
if value and root and root.Position.Y > workspace.FallenPartsDestroyHeight + 35 then
defenseProtection.safeCFrame = root.CFrame
end
end)
local antiKnockbackBox = tabs.defense:AddRightGroupbox("anti knock back")
antiKnockbackBox:AddToggle("antiKnockbackEn", { Text = "anti knock back", Default = false }):OnChanged(function(value)
defenseProtection.antiKnockback = value == true
defenseProtection.lastPosition = nil
end)
local autoHealthBox = tabs.defense:AddRightGroupbox("auto health")
autoHealthBox:AddToggle("autoHealthEn", { Text = "auto health", Default = config.autoHealth == true }):OnChanged(function(value)
config.autoHealth = value == true
if value then app.startAutoHealth() else app.stopAutoHealth() end
end)
autoHealthBox:AddSlider("autoHealthThresholdSl", { Text = "health threshold", Default = config.autoHealthThreshold or 20, Min = 1, Max = 100, Rounding = 0 }):OnChanged(function(value)
config.autoHealthThreshold = value
end)
local instantKillBox = tabs.defense:AddLeftGroupbox("instant kill")
local instantKillConnection = nil
local function stopInstantKill()
instantKillConnection = disconnect(instantKillConnection)
config.instantKill = false
end
local function startInstantKill()
instantKillConnection = disconnect(instantKillConnection)
config.instantKill = true
local lastUpdate = 0
instantKillConnection = track(runService.Heartbeat:Connect(function()
if not config.instantKill then
stopInstantKill()
return
end
local now = os.clock()
if now - lastUpdate < 0.08 then
return
end
lastUpdate = now
local localRoot = app.getHumanoidRootPart(player)
local referencePosition = localRoot and localRoot.Position
local oobPart = getKillOobPart(referencePosition)
if not oobPart or not oobPart.Parent then
return
end
local destination = oobPart.CFrame * CFrame.new(
0,
-(oobPart.Size.Y / 2) - 5,
0
)
if config.instantKillMode == "Non Ragebot Driven" then
if localRoot and localRoot.Parent then
pcall(function()
localRoot.CFrame = destination
localRoot.AssemblyLinearVelocity = Vector3.zero
localRoot.AssemblyAngularVelocity = Vector3.zero
end)
end
return
end
local _, targetCharacter, targetRoot = findCombatTarget()
if targetCharacter and targetRoot and targetRoot.Parent then
pcall(function()
targetRoot.CFrame = destination
targetRoot.AssemblyLinearVelocity = Vector3.zero
targetRoot.AssemblyAngularVelocity = Vector3.zero
end)
end
end))
end
instantKillBox:AddToggle("instantKillEn", {
Text = "instant kill",
Default = config.instantKill == true,
}):OnChanged(function(value)
config.instantKill = value == true
if value then
startInstantKill()
else
stopInstantKill()
end
end)
instantKillBox:AddDropdown("instantKillModeSel", {
Text = "mode",
Default = config.instantKillMode or "Ragebot Driven",
Values = { "Ragebot Driven", "Non Ragebot Driven" },
}):OnChanged(function(value)
config.instantKillMode = value
end)
end
app.internalUi = app.internalUi or {}
local autoDodgeBox = tabs.systems:AddLeftGroupbox("auto dodge")
autoDodgeBox:AddToggle("autoDodgeEn", { Text = "auto dodge", Default = config.autoDodge == true }):OnChanged(function(value)
config.autoDodge = value == true
if value then app.startAutoDodge() else app.stopAutoDodge() end
end)
autoDodgeBox:AddSlider("autoDodgeRadiusSl", {
Text = "radius", Default = config.autoDodgeRadius or 10, Min = 1, Max = 500, Rounding = 0,
}):OnChanged(function(value)
config.autoDodgeRadius = value
end)
local resolverBox = tabs.systems:AddLeftGroupbox("resolver")
resolverBox:AddToggle("resolverEnabled", {
Text = "resolver",
Default = config.resolverEnabled == true,
}):OnChanged(function(value)
config.resolverEnabled = value == true
if not config.resolverEnabled then
table.clear(resolverState.histories)
end
end)
resolverBox:AddSlider("resolverRefreshTime", {
Text = "refresh time", Default = config.resolverRefreshTime or 3,
Min = 0.5, Max = 10, Rounding = 1, Suffix = "s",
}):OnChanged(function(value)
config.resolverRefreshTime = value
end)
resolverBox:AddSlider("resolverForgiveness", {
Text = "forgiveness", Default = config.resolverForgiveness or 14.4,
Min = 0, Max = 20, Rounding = 1,
}):OnChanged(function(value)
config.resolverForgiveness = value
end)
resolverBox:AddSlider("resolverVoidBonus", {
Text = "out of void bonus", Default = config.resolverVoidBonus or 5,
Min = 0, Max = 12, Rounding = 1,
}):OnChanged(function(value)
config.resolverVoidBonus = value
end)
resolverBox:AddSlider("resolverDistancePenalty", {
Text = "distance based penalty", Default = config.resolverDistancePenalty or 2,
Min = 0, Max = 5, Rounding = 1,
}):OnChanged(function(value)
config.resolverDistancePenalty = value
end)
local autoBlockBox = tabs.systems:AddRightGroupbox("auto block")
autoBlockBox:AddToggle("autoBlockEn", { Text = "auto block", Default = config.autoBlock == true }):OnChanged(function(value)
config.autoBlock = value == true
if value then app.startAutoBlock() else app.stopAutoBlock() end
end)
autoBlockBox:AddSlider("autoBlockRangeSl", { Text = "range", Default = config.autoBlockRange or 15, Min = 1, Max = 100, Rounding = 0 }):OnChanged(function(value)
config.autoBlockRange = value
end)
local riotAbuserBox = tabs.systems:AddRightGroupbox("riot abuser")
riotAbuserBox:AddToggle("riotAbuserEn", {
Text = "riot abuser",
Default = config.riotAbuser == true,
}):OnChanged(function(value)
config.riotAbuser = value == true
setConfig("riotAbuser", config.riotAbuser)
if config.riotAbuser then
app.startRiotAbuser()
else
app.stopRiotAbuser()
end
end)
riotAbuserBox:AddDropdown("riotAbuserTargetSel", {
Text = "target selector",
Default = config.riotAbuserTargetName or (app.getLobbyPlayerList()[1] or "None"),
Values = app.getLobbyPlayerList(),
}):OnChanged(function(value)
setConfig("riotAbuserTargetName", value)
end)
riotAbuserBox:AddSlider("riotAbuserDistSl", {
Text = "distance",
Default = config.riotAbuserDistance or 5,
Min = 1,
Max = 100,
Rounding = 0,
}):OnChanged(function(value)
setConfig("riotAbuserDistance", value)
end)
track(players.PlayerAdded:Connect(function()
task.wait(0.1)
pcall(function() riotAbuserBox:SetValues(app.getLobbyPlayerList()) end)
end))
track(players.PlayerRemoving:Connect(function()
task.wait(0.1)
pcall(function() riotAbuserBox:SetValues(app.getLobbyPlayerList()) end)
end))
if config.riotAbuser then
app.startRiotAbuser()
end
local silentAimManipulationUiOk, silentAimManipulationUiError = pcall(function()
app.internalUi = app.internalUi or {}
local ui = app.internalUi
local silentAimManipulationBox = tabs.systems:AddLeftGroupbox("silent aim manipulation")
ui.silentAimManipulationToggle = silentAimManipulationBox:AddToggle("silentAimManipulationEn", {
Text = "silent aim manipulation",
Default = config.silentAimManipulation == true,
})
ui.silentAimManipulationToggle:OnChanged(function(value)
config.silentAimManipulation = value == true
if value then
if not app.startSilentAimManipulation() then
config.silentAimManipulation = false
pcall(function() ui.silentAimManipulationToggle:SetValue(false) end)
pcall(function() library:Notify("Silent Aim Manipulation could not initialize", 3) end)
end
else
app.stopSilentAimManipulation()
end
end)
end)
if not silentAimManipulationUiOk then
warn("[astral] silent aim manipulation UI failed: " .. tostring(silentAimManipulationUiError))
end
task.wait()
local cameraRotationRemote = nil
local fighterStateRemote = nil
function app.findReplicatedChild(root, ...)
local node = root
for _, name in { ... } do
if not node then
return
end
node = node:FindFirstChild(name)
end
return node
end
function app.getRemoteCamera()
if cameraRotationRemote and cameraRotationRemote.Parent then
return cameraRotationRemote
end
local r = app.findReplicatedChild(replicatedStorage, "Remotes", "Replication", "Fighter", "CameraRotation")
if r and r:IsA("RemoteEvent") then
cameraRotationRemote = r
end
return cameraRotationRemote
end
function app.getRemoteFighterState()
if fighterStateRemote and fighterStateRemote.Parent then
return fighterStateRemote
end
local r = app.findReplicatedChild(replicatedStorage, "Remotes", "Replication", "Fighter", "UpdateState")
if r and r:IsA("RemoteEvent") then
fighterStateRemote = r
end
return fighterStateRemote
end
local enumLibraryCache = nil
function app.findReplicatedChild(root, ...)
local node = root
for _, name in { ... } do
if not node then
return
end
node = node:FindFirstChild(name)
end
return node
end
function app.encodeEnumValue(name)
if not enumLibraryCache then
local mod = app.findReplicatedChild(replicatedStorage, "Modules", "EnumLibrary")
if mod then
local callSucceeded, lib = pcall(require, mod)
if callSucceeded and type(lib) == "table" then
enumLibraryCache = lib
end
end
end
if not enumLibraryCache then
return
end
local callSucceeded, token = pcall(enumLibraryCache.ToEnum, enumLibraryCache, name)
return callSucceeded and token or nil
end
function app.encodeAngleByte(n)
if n == n then
return utf8.char(math.clamp(math.floor(n % (2 * math.pi) / math.pi / 2 * 256 + 0.5), 0, 255))
end
return utf8.char(0)
end
function app.encodeViewAngles(pitch, yaw)
return app.encodeAngleByte(math.rad(pitch)) .. app.encodeAngleByte(math.rad(yaw))
end
app.bypassOwners = {}
app.bypassOffsetMode = nil
function app.bypassOffsetPosition(targetRoot, facePart)
local mode = app.bypassOffsetMode
if (mode ~= "above" and mode ~= "front") or not targetRoot then
return nil
end
local targetPosition = targetRoot.Position
if mode == "above" then
return targetPosition + Vector3.new(0, 5, 0)
end
local yaw = math.rad(targetRoot.Orientation.Y)
local flatLook = Vector3.new(-math.sin(yaw), 0, -math.cos(yaw))
if flatLook.Magnitude < 0.001 then
flatLook = Vector3.new(0, 0, -1)
end
return targetPosition + flatLook.Unit * 5
end
local env = setmetatable({}, {
__index = function(_, k)
return app[k]
end,
})
local featureRegistry = {
{ "teleportation", "startTeleportation", "stopTeleportation" },
{ "autoDodge", "startAutoDodge", "stopAutoDodge" },
{ "repetitiveMovement", "startRepetitiveMovement", "stopRepetitiveMovement" },
{ "blinkCounter", "startBlinkCounter", "stopBlinkCounter" },
{ "rapidFire", "startRapidFire", "stopRapidFire" },
{ "falsePosition", "startFalsePosition", "stopFalsePosition" },
{ "desync", "startDesync", "stopDesync" },
}
app.unloadAll = function()
app.astralLoaded = false
app.astralLoading = false
app.internalastralGeneration = (tonumber(app.internalastralGeneration) or 0) + 1
if app.config then
app.config.voidspam = false
app.config.teleportation = false
app.config.sleepyHubMethod = false
end
local stops = {
"stopVoidspamType", "stopTeleportation", "stopVoidMeleeBypass",
"stopFakePosition", "stopSleepyHubMethod",
"stopRapidFire",
"stopDesyncCounter",
"stopSlingshotBypass",
"stopProfileSpoof",
"stopPositionHold", "stopFalsePosition", "stopDesync",
}
local stopped = {}
for i = 1, #stops do
stopped[stops[i]] = true
local stop = env[stops[i]]
if stop then
pcall(stop)
end
end
for index = 1, #featureRegistry do
local state = featureRegistry[index]
local stop = not stopped[state[3]] and env[state[3]]
if stop then
pcall(stop)
end
end
if app.physicsSystem then
pcall(app.physicsSystem.cleanup)
end
pcall(app.stopSilentAimManipulation)
pcall(app.setModeratorDetector, false)
pcall(app.stopAntiAim)
pcall(app.stopAntiAimHooks)
pcall(app.stopRiotAbuser)
pcall(app.evasionUnload)
pcall(app.clearTeleportConstraint)
pcall(app.voidResetCharacterState)
local antiBait = getgenv().AntiBait
if type(antiBait) == "table" and type(antiBait.Disable) == "function" then
pcall(antiBait.Disable)
end
releaseAllConnections()
pcall(function() library:Unload() end)
app.restoreRespawn()
task.delay(0.5, app.restoreRespawn)
end
task.wait()
app.internalUi = app.internalUi or {}
local ui = app.internalUi
ui.voidBox = tabs.movement:AddLeftGroupbox("voidspam")
ui.voidSettingsBox = tabs.movement:AddLeftGroupbox("void settings")
pcall(function() ui.voidSettingsBox._raw.Visible = false end)
ui.leftVoid = ui.voidBox
ui.custVoid = ui.voidBox
app.voidspamShouldRun = function()
return config.voidspam and true or false
end
app.voidspamReconcile = function(restart)
if app.voidspamShouldRun() then
if app.voidspamRunning and restart then
app.stopVoidspamType(true, true)
end
if restart or not app.voidspamRunning then
app.voidspamType()
end
else
if app.voidspamRunning then
app.stopVoidspamType(true)
end
end
end
local voidSpamOwners = {}
app.sharedVoidSpam = function(owner, enabled)
if owner == nil then
return false
end
if enabled == true then
voidSpamOwners[owner] = true
else
voidSpamOwners[owner] = nil
end
local requested = next(voidSpamOwners) ~= nil
config.voidspam = requested
app.voidSpamClientOnlyMode = requested
app.voidspamReconcile(false)
return requested
end
task.wait()
ui.voidspamToggle = ui.voidBox:AddToggle("vsEn", { Text = "voidspam", Default = false })
ui.voidspamToggle:OnChanged(function(v)
app.sharedVoidSpam("voidspam", v)
pcall(function() ui.voidSettingsBox._raw.Visible = v == true end)
end)
ui.voidConfuseToggle = ui.voidSettingsBox:AddToggle("vsConfuse", {
Text = "confuse",
Default = config.confuse == true,
Tooltip = "keeps making randomized returns to maps and different parts of the lobby, including random places where they last went. 0.01 --> 8.5s is how long it takes before doing it.",
})
ui.voidConfuseToggle:OnChanged(function(value)
config.confuse = value == true
pcall(function()
end)
end)
ui.voidConfuseAutoToggle = ui.voidSettingsBox:AddToggle("vsConfuseAuto", {
Text = "confuse auto",
Default = config.confuseAuto == true,
Tooltip = "auto changes the confuse delay based on their patterns.",
})
ui.voidConfuseAutoToggle:OnChanged(function(value)
config.confuseAuto = value == true
pcall(function()
end)
end)
ui.enemyVoidspamToggle = ui.voidSettingsBox:AddToggle("vsEnemyVoid", {
Text = "enemy voidspam",
Default = config.enemyVoidspam == true,
Tooltip = "iterates void positions within 5 studs of the teleportation target instead of far away.",
})
ui.enemyVoidspamToggle:OnChanged(function(value)
config.enemyVoidspam = value == true
if not config.enemyVoidspam then
app.voidSpam.enemyAnchor = nil
app.voidSpam.enemyAnchorAt = nil
end
end)
ui.voidStatusLabel = ui.voidBox:AddLabel("status: off")
app.voidStatusText = function()
local runtimeRunning = app.voidspamRunning == true
or (app.voidSpam and app.voidSpam.running == true)
if not config.voidspam and not runtimeRunning then
return "status: off"
end
if not runtimeRunning then
return "status: runtime not initialized"
end
local char = player.Character
local root = char and char:FindFirstChild("HumanoidRootPart")
local humanoid = char and char:FindFirstChildOfClass("Humanoid")
if not root or not humanoid then
return "status: waiting for character"
end
local now = os.clock()
if humanoid.Health <= 0 or (app.voidReviveAt and now - app.voidReviveAt < 0.6) then
return "status: reviving"
end
local text = "voiding"
local runtimeStatus = app.voidSpam and app.voidSpam.status
if runtimeStatus and runtimeStatus ~= "idle" then
text = text .. " (" .. tostring(runtimeStatus) .. ")"
end
return "status: " .. text
end
local voidStatusShown = nil
local voidStatusAccum = 0
track(runService.Heartbeat:Connect(function(dt)
voidStatusAccum = voidStatusAccum + dt
if voidStatusAccum < 0.1 then
return
end
voidStatusAccum = 0
local text = app.voidStatusText()
if text ~= voidStatusShown then
voidStatusShown = text
pcall(function() ui.voidStatusLabel:SetText(text) end)
end
end))
local function addVoidNumberSetting(id, label, key, defaultValue, minimum, maximum, rounding)
local initial = tonumber(config[key])
if not initial then initial = defaultValue end
initial = math.max(minimum, math.min(maximum, initial))
config[key] = initial
local control = ui.voidSettingsBox:AddSlider(id, {
Text = label,
Default = initial,
Min = minimum,
Max = maximum,
Rounding = rounding,
})
control:OnChanged(function(value)
config[key] = math.max(minimum, math.min(maximum, tonumber(value) or defaultValue))
end)
end
local function addVoidToggleSetting(id, label, key, defaultValue)
local control = ui.voidSettingsBox:AddToggle(id, {
Text = label,
Default = config[key] ~= false,
})
config[key] = config[key] ~= false
control:OnChanged(function(value)
config[key] = value == true
end)
return control
end
addVoidToggleSetting("vsAdvRemotes", "remotes", "voidAdvRemotes")
addVoidToggleSetting("vsAdvTouch", "touch", "voidAdvTouch")
addVoidToggleSetting("vsAdvClickTools", "click tools", "voidAdvClickTools")
addVoidToggleSetting("vsAdvTeamCheck", "team check", "voidAdvTeamCheck")
addVoidToggleSetting("vsAdvAntiAim", "anti aim", "voidAdvAntiAim")
addVoidToggleSetting("vsAdvEnableVoid", "enable void", "voidAdvEnableVoid")
addVoidToggleSetting("vsAdvWhenIdle", "void when idle", "voidAdvWhenIdle")
addVoidToggleSetting("vsAdvAggressive", "void aggressive", "voidAdvAggressive")
addVoidToggleSetting("vsAdvAutoRecover", "auto recover", "voidAdvAutoRecover")
addVoidToggleSetting("vsAdvSilentAim", "silent aim", "voidAdvSilentAim")
addVoidToggleSetting("vsAdvPredictionEnabled", "prediction enabled", "voidAdvPredictionEnabled")
ui.voidSettingsBox:AddLabel("bind"):AddKeyPicker("voidHotkey", { Default = config.voidHotkey or "RightShift", NoUI = true, Text = "void hotkey" })
track(userInputService.InputBegan:Connect(function(input, gameProcessed)
if gameProcessed then return end
local hotkey = config.voidHotkey
if hotkey and hotkey ~= "" and input.KeyCode == Enum.KeyCode[hotkey] then
app.sharedVoidSpam("voidspamHotkey", not config.voidspam)
pcall(function() ui.voidspamToggle:SetValue(config.voidspam) end)
end
end))
addVoidNumberSetting("vsAdvRange", "range", "voidAdvRange", 5000, 10, 50000, 0)
addVoidNumberSetting("vsAdvMinDist", "min distance", "voidAdvMinDist", 50000, 100, 1000000, 0)
addVoidNumberSetting("vsAdvMaxDist", "max distance", "voidAdvMaxDist", 90000, 100, 2000000, 0)
addVoidNumberSetting("vsAdvPrediction", "prediction", "voidAdvPrediction", 0.055, 0, 0.5, 3)
addVoidNumberSetting("vsAdvVelocityClamp", "velocity clamp", "voidAdvVelocityClamp", 230, 10, 1000, 0)
addVoidNumberSetting("vsAdvMaxTouchCalls", "max touch calls", "voidAdvMaxTouchCalls", 180, 1, 1000, 0)
addVoidNumberSetting("vsAdvSafeFloor", "safe floor", "voidAdvSafeFloor", -450, -10000, 0, 0)
addVoidNumberSetting("vsAdvHealthDropThreshold", "health drop threshold", "voidAdvHealthDropThreshold", 10, 1, 100, 0)
addVoidNumberSetting("vsAdvSafeSnapshotInterval", "safe snapshot interval", "voidAdvSafeSnapshotInterval", 0.1, 0.02, 2, 2)
addVoidNumberSetting("vsAdvRespawnSettle", "respawn settle", "voidAdvRespawnSettle", 0.25, 0, 3, 2)
addVoidNumberSetting("vsAdvRemoteRescanInterval", "remote rescan interval", "voidAdvRemoteRescanInterval", 8, 1, 60, 0)
addVoidNumberSetting("vsAdvTouchRescanInterval", "touch rescan interval", "voidAdvTouchRescanInterval", 5, 1, 60, 0)
addVoidNumberSetting("vsAdvHopRange", "hop range", "voidAdvHopRange", 20000, 100, 200000, 0)
addVoidNumberSetting("vsAdvHopJitter", "hop jitter", "voidAdvHopJitter", 8, 0, 1000, 0)
addVoidNumberSetting("vsAdvStrikeOffset", "strike offset", "voidAdvStrikeOffset", 1.0, 0, 20, 1)
addVoidNumberSetting("vsAdvStrikeDwellFrames", "strike dwell frames", "voidAdvStrikeDwellFrames", 0, 0, 30, 0)
task.wait()
task.wait()
task.wait()
task.wait()
task.wait()
function app.getGluePosition(targetCharacter, anchorPart, useHitbox, extraY, extraZ)
local fighter = nil
pcall(function()
local controller = requireOptionalModule(player.PlayerScripts.Controllers.FighterController)
if controller and targetCharacter then
fighter = manipulation.findFighter(controller, targetCharacter)
end
end)
local above = manipulation.isAbove(fighter)
local head = anchorPart
if useHitbox then
head = manipulation.resolveHitbox(anchorPart, targetCharacter, fighter)
end
if not head then
return nil
end
local headPosition = head.Position
if not app.validVector(headPosition) then
return nil
end
local baseOffset = above and Vector3.new(0, -0.7, 0.05) or Vector3.new(0, -3.85, 0.05)
local offset = baseOffset + Vector3.new(0, extraY or 0, extraZ or 0)
return headPosition + offset
end
local teleportationConnection = nil
local teleportationActive = false
local teleportationTargetCache = nil
local targetCacheMode = nil
local teleportationTargetRootPart = nil
local teleportationTargetHead = nil
app.teleportationTargetLast = 0
local teleportationBoundRootPart = nil
local teleportationBoundTarget = nil
local teleportationWeldConstraint = nil
local teleportationState = {
phase = "far",
phaseUntil = 0,
nextHunt = 0,
hunt = nil,
huntPart = nil,
struck = false,
}
function app.clearTeleportConstraint()
local weld = teleportationWeldConstraint
teleportationWeldConstraint = nil
if weld then
if type(weld.Destroy) == "function" then
pcall(weld.Destroy, weld)
else
pcall(function() weld:Destroy() end)
end
end
teleportationBoundRootPart = nil
teleportationBoundTarget = nil
end
function app.buildTeleportationConstraint(playerRootPart, targetPart, overridePosition)
if not playerRootPart or not playerRootPart.Parent or not targetPart then
app.clearTeleportConstraint()
return false
end
local okParent, targetCharacter = pcall(function()
if not targetPart:IsA("BasePart") or not targetPart:IsDescendantOf(workspace) then
return nil
end
return targetPart.Parent
end)
if not okParent or not targetCharacter then
app.clearTeleportConstraint()
return false
end
local offsetRoot = targetCharacter:FindFirstChild("HumanoidRootPart") or targetPart
local destination = overridePosition or app.bypassOffsetPosition(offsetRoot, targetPart) or app.getGluePosition(
targetCharacter,
targetPart,
true,
config.teleportationHeight or 0,
config.teleportationDist or 0
)
if not app.validVector(destination) then
app.clearTeleportConstraint()
return false
end
if config.enemyVoidspam == true then
app.voidSpam.enemyAnchor = destination
app.voidSpam.enemyAnchorAt = tick()
end
local sameBinding = teleportationBoundRootPart == playerRootPart
and teleportationBoundTarget == targetPart
and teleportationWeldConstraint ~= nil
and teleportationWeldConstraint.Parent ~= nil
if sameBinding then
return true
end
app.clearTeleportConstraint()
local delta = destination - playerRootPart.Position
local dist = delta.Magnitude
if dist >= 0.01 then
local velocity = delta / (1 / 60)
local ok = pcall(setProperty, playerRootPart, "AssemblyLinearVelocity", velocity)
if not ok then
return false
end
local snapConn
snapConn = runService.Heartbeat:Connect(function()
snapConn:Disconnect()
snapConn = nil
pcall(setProperty, playerRootPart, "AssemblyLinearVelocity", zeroVector)
pcall(setProperty, playerRootPart, "AssemblyAngularVelocity", zeroVector)
end)
teleportationWeldConstraint = {
Parent = playerRootPart,
Destroy = function()
if snapConn then
snapConn:Disconnect()
snapConn = nil
end
pcall(setProperty, playerRootPart, "AssemblyLinearVelocity", zeroVector)
end,
}
else
teleportationWeldConstraint = {
Parent = playerRootPart,
Destroy = function() end,
}
end
teleportationBoundRootPart = playerRootPart
teleportationBoundTarget = targetPart
return true
end
function app.getTeleportationAttachPart(char)
if not char then
return
end
return char:FindFirstChild("Head") or char:FindFirstChild("HumanoidRootPart")
end
function app.resolveTeleportationTarget(selectorOverride)
local currentTime = tick()
local selected = selectorOverride
if selected == nil then selected = config.teleportationTargetSelector end
selected = selected or ""
if teleportationTargetCache and targetCacheMode == selected and (currentTime - app.teleportationTargetLast) < 0.033 then
local valid, refreshedRoot = app.teleportationIsValid(teleportationTargetCache, true)
if valid and refreshedRoot then
teleportationTargetRootPart = refreshedRoot
teleportationTargetHead = app.getTeleportationAttachPart(teleportationTargetCache.Character) or refreshedRoot
return teleportationTargetCache, refreshedRoot, teleportationTargetHead
end
teleportationTargetCache = nil
targetCacheMode = nil
teleportationTargetRootPart = nil
teleportationTargetHead = nil
end
app.teleportationTargetLast = currentTime
local playerRootPart = app.getHumanoidRootPart(player)
if not playerRootPart then
teleportationTargetCache = nil
targetCacheMode = nil
teleportationTargetRootPart = nil
teleportationTargetHead = nil
return nil
end
local picked, pickedHumanoidRootPart = nil, nil
if selected ~= nil and selected ~= "" then
local selectedPlayer = players:FindFirstChild(selected)
local callSucceeded, selectedRootPart = app.teleportationIsValid(selectedPlayer, true)
if callSucceeded then
picked = selectedPlayer
pickedHumanoidRootPart = selectedRootPart
end
end
if not picked then
local playerPosition = playerRootPart.Position
local bestDistance = math.huge
for _, p in players:GetPlayers() do
local callSucceeded, targetRootPart = app.teleportationIsValid(p, true)
if callSucceeded then
local distanceValue = (targetRootPart.Position - playerPosition).Magnitude
if distanceValue < bestDistance then
bestDistance = distanceValue
picked = p
pickedHumanoidRootPart = targetRootPart
end
end
end
end
teleportationTargetCache = picked
targetCacheMode = selected
teleportationTargetRootPart = pickedHumanoidRootPart
teleportationTargetHead = picked and app.getTeleportationAttachPart(picked.Character) or nil
return teleportationTargetCache, teleportationTargetRootPart, teleportationTargetHead
end
app.teleportationWeldAttached = function(playerRootPart)
local weld = teleportationWeldConstraint
return teleportationBoundRootPart == playerRootPart
and weld ~= nil
and weld.Parent ~= nil
and weld.Enabled == true
and weld.Part0 == playerRootPart
and weld.Part1 == teleportationBoundTarget
end
app.teleportationBindTarget = function(playerRootPart)
local _, targetRootPart, targetHead = app.resolveTeleportationTarget()
local targetPart = targetHead or targetRootPart
if not targetPart then
app.clearTeleportConstraint()
return false
end
return app.buildTeleportationConstraint(playerRootPart, targetPart)
end
function teleportationState.reset()
teleportationState.phase = "far"
teleportationState.phaseUntil = 0
teleportationState.nextHunt = 0
teleportationState.hunt = nil
teleportationState.huntPart = nil
teleportationState.struck = false
end
function teleportationState.swing()
local character = player.Character
local tool = character and character:FindFirstChildOfClass("Tool")
if tool then
pcall(tool.Activate, tool)
end
end
function teleportationState.strikePosition(targetRoot, targetPart)
local bypassPosition = app.bypassOffsetPosition(targetRoot, targetPart)
if bypassPosition then
return bypassPosition
end
local snapPosition = app.getGluePosition(
targetRoot.Parent,
targetPart or targetRoot,
true,
config.teleportationHeight or 0,
config.teleportationDist or 0
)
if snapPosition and app.validVector(snapPosition) then
return snapPosition
end
return targetRoot.Position
end
function teleportationState.write(root, position)
if not root or not root.Parent or not app.validVector(position) then
return false
end
local ok = pcall(function()
root.CFrame = CFrame.new(position)
root.AssemblyLinearVelocity = zeroVector
root.AssemblyAngularVelocity = zeroVector
end)
return ok
end
function teleportationState.step(now, root)
if not root or not root.Parent then
return
end
local _, targetRoot = app.resolveTeleportationTarget()
local validTarget = targetRoot and targetRoot.Parent and targetRoot:IsA("BasePart")
and targetRoot:IsDescendantOf(workspace) and app.validVector(targetRoot.Position)
if validTarget then
local targetHumanoid = targetRoot.Parent:FindFirstChildOfClass("Humanoid")
validTarget = targetHumanoid ~= nil and targetHumanoid.Health > 0
end
if not validTarget then
return
end
local distanceOffset = tonumber(config.teleportationDist) or 0
local heightOffset = tonumber(config.teleportationHeight) or 0
local destination = targetRoot.Position
+ targetRoot.CFrame.LookVector * distanceOffset
+ Vector3.new(0, heightOffset, 0)
teleportationState.write(root, destination)
end
app.startTeleportation = function()
local meowCat = app.catMark("startTeleportation", {
whisker = "astral/startTeleportation/whisker/21e46bb2", purr = "astral/startTeleportation/purr/3cbc9394", paw = "astral/startTeleportation/paw/64741789",
claw = "astral/startTeleportation/claw/34ed40a4", tail = "astral/startTeleportation/tail/adcbe9c5", fur = "astral/startTeleportation/fur/11f5d7d8",
kitten = "astral/startTeleportation/kitten/d5f122c0", tabby = "astral/startTeleportation/tabby/59b7b42f", calico = "astral/startTeleportation/calico/d1bb4fa2",
litter = "astral/startTeleportation/litter/362d825f", catnip = "astral/startTeleportation/catnip/14518ad4", hairball = "astral/startTeleportation/hairball/ff709b9a",
scratchpost = "astral/startTeleportation/scratchpost/6cf4646d", mittens = "astral/startTeleportation/mittens/605204e3",
})
if teleportationActive then
return
end
teleportationActive = true
app.teleportationActive = true
config.teleportation = true
teleportationTargetCache = nil
targetCacheMode = nil
teleportationTargetRootPart = nil
teleportationTargetHead = nil
teleportationState.reset()
local teleportationHbLast = 0
teleportationConnection = track(runService.Heartbeat:Connect(function()
if not config.teleportation then
return
end
local currentTime = os.clock()
if currentTime - teleportationHbLast < 0.016 then
return
end
teleportationHbLast = currentTime
local playerRootPart = app.getHumanoidRootPart(player)
if not playerRootPart then
teleportationState.reset()
return
end
local characterHumanoid = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
if not characterHumanoid or characterHumanoid.Health <= 0 then
teleportationState.reset()
return
end
if teleportationWeldConstraint ~= nil then
return
end
pcall(teleportationState.step, currentTime, playerRootPart)
end))
end
app.stopTeleportation = function()
config.teleportation = false
teleportationActive = false
app.teleportationActive = false
teleportationConnection = disconnect(teleportationConnection)
teleportationTargetCache = nil
targetCacheMode = nil
teleportationTargetRootPart = nil
teleportationTargetHead = nil
teleportationState.reset()
local teleportationOwned = next(app.teleportationOwners or {}) ~= nil
if not teleportationOwned then
app.clearTeleportConstraint()
end
end
task.wait()
task.wait()
local targetStrafeBox = tabs.combat:AddRightGroupbox("target strafe")
targetStrafeBox:AddToggle("targetStrafeEn", { Text = "target strafe", Default = config.targetStrafe == true }):OnChanged(function(value)
config.targetStrafe = value == true
if value then app.startTargetStrafe() else app.stopTargetStrafe() end
end)
targetStrafeBox:AddDropdown("targetStrafeMethodSel", { Text = "method", Default = config.targetStrafeMethod or "Adaptive", Values = { "Adaptive", "Direct", "Instant", "Predictive", "Aggressive", "Smooth", "Interpolated" } }):OnChanged(function(value)
config.targetStrafeMethod = value
end)
targetStrafeBox:AddSlider("targetStrafeRadiusSl", { Text = "search radius", Default = config.targetStrafeRadius or 999999, Min = 50, Max = 1000000, Rounding = 0 }):OnChanged(function(value)
config.targetStrafeRadius = value
end)
targetStrafeBox:AddSlider("targetStrafeDistanceSl", { Text = "orbit distance", Default = config.targetStrafeDistance or 5, Min = 1, Max = 30, Rounding = 1 }):OnChanged(function(value)
config.targetStrafeDistance = value
end)
ui.boxTeleportation = tabs.combat:AddLeftGroupbox("teleportation")
ui.boxTeleportation:AddToggle("teleportationEn", { Persist = false, Text = "teleportation", Default = false }):OnChanged(function(v)
if v then
config.teleportation = true
end
app.sharedTeleportation("ui", v)
end)
ui.boxTeleportation:AddSlider("teleportationDistSl", { Text = "distance", Default = 0, Min = 0, Max = 100, Rounding = 0 }):OnChanged(function(v)
config.teleportationDist = v
end)
ui.boxTeleportation:AddSlider("teleportationHeightSl", { Text = "height", Default = 0, Min = -50, Max = 50, Rounding = 0 }):OnChanged(function(v)
config.teleportationHeight = v
end)
ui.teleportationTargetDrop = ui.boxTeleportation:AddDropdown("teleportationTargetSel", {
Text = "target selector",
Default = 1,
Values = app.getLobbyPlayerList(),
})
ui.teleportationTargetDrop:OnChanged(function(v)
setConfig("teleportationTargetSelector", v)
end)
track(players.PlayerAdded:Connect(function()
pcall(function() ui.teleportationTargetDrop:SetValues(app.getLobbyPlayerList()) end)
end))
track(players.PlayerRemoving:Connect(function()
task.wait(0.1)
pcall(function() ui.teleportationTargetDrop:SetValues(app.getLobbyPlayerList()) end)
end))
ui.boxSleepyHubMethod = tabs.defense:AddRightGroupbox("sleepyhub method")
ui.boxSleepyHubMethod:AddToggle("sleepyHubMethodEn", { Text = "sleepyhub method", Default = false }):OnChanged(function(value)
config.sleepyHubMethod = value == true
if value then
app.callFeature("startSleepyHubMethod")
else
app.callFeature("stopSleepyHubMethod")
end
end)
local sleepyHub = app.sleepyHubSettings
ui.boxSleepyHubMethod:AddSlider("sleepyHubDepth", { Text = "underground depth", Default = 5.8, Min = 1, Max = 25, Rounding = 1 }):OnChanged(function(value)
sleepyHub.depth = value
end)
ui.boxSleepyHubMethod:AddToggle("sleepyHubWalkMode", { Text = "dynamic walk", Default = true }):OnChanged(function(value)
sleepyHub.walkMode = value
end)
ui.boxSleepyHubMethod:AddToggle("sleepyHubSurfaceCamera", { Text = "surface camera elevation", Default = true }):OnChanged(function(value)
sleepyHub.surfaceCamera = value
end)
ui.boxSleepyHubMethod:AddToggle("sleepyHubAutoNoclip", { Text = "auto noclip underground", Default = true }):OnChanged(function(value)
sleepyHub.autoNoclip = value
if not value then
sleepyHub.setCollision(false)
end
end)
ui.boxSleepyHubMethod:AddToggle("sleepyHubPanic", { Text = "panic jitter", Default = false }):OnChanged(function(value)
sleepyHub.panic = value
end)
ui.boxSleepyHubMethod:AddSlider("sleepyHubPanicMin", { Text = "panic X min", Default = -5, Min = -15, Max = 0, Rounding = 0 }):OnChanged(function(value)
sleepyHub.panicMinX = value
end)
ui.boxSleepyHubMethod:AddSlider("sleepyHubPanicMax", { Text = "panic X max", Default = 5, Min = 0, Max = 15, Rounding = 0 }):OnChanged(function(value)
sleepyHub.panicMaxX = value
end)
ui.boxSleepyHubMethod:AddToggle("sleepyHubPanicZ", { Text = "panic Z axis", Default = false }):OnChanged(function(value)
sleepyHub.panicZ = value
end)
ui.boxSleepyHubMethod:AddToggle("sleepyHubHideMeshes", { Text = "hide character meshes", Default = true }):OnChanged(function(value)
sleepyHub.hideMeshes = value
if value and sleepyHub.enabled then
sleepyHub.captureParts()
elseif not value then
sleepyHub.restoreParts()
end
end)
ui.boxSleepyHubMethod:AddToggle("sleepyHubAnimation", { Text = "freeze desync animation pose", Default = true }):OnChanged(function(value)
sleepyHub.animationDesync = value
if sleepyHub.enabled then
if value then sleepyHub.playAnimation() else sleepyHub.stopAnimation() end
end
end)
ui.boxSleepyHubMethod:AddToggle("sleepyHubZeroVelocity", { Text = "zero assembly velocity", Default = true }):OnChanged(function(value)
sleepyHub.zeroVelocity = value
end)
ui.boxSleepyHubMethod:AddToggle("sleepyHubInvertPitch", { Text = "invert head pitch", Default = false }):OnChanged(function(value)
sleepyHub.invertPitch = value
end)
ui.boxSleepyHubMethod:AddSlider("sleepyHubCustomPitch", { Text = "custom pitch", Default = 0, Min = -89, Max = 89, Rounding = 0 }):OnChanged(function(value)
sleepyHub.customPitch = value
end)
ui.boxSleepyHubMethod:AddSlider("sleepyHubCustomYaw", { Text = "custom yaw", Default = 0, Min = 0, Max = 360, Rounding = 0 }):OnChanged(function(value)
sleepyHub.customYaw = value
end)
ui.boxSleepyHubMethod:AddToggle("sleepyHubVisualizer", { Text = "visualise sleepyhub method", Default = true }):OnChanged(function(value)
sleepyHub.visualizerEnabled = value
sleepyHub.updateGhost()
end)
ui.boxSleepyHubMethod:AddToggle("sleepyHubAutoHandoff", { Text = "auto handoff on shoot", Default = true }):OnChanged(function(value)
sleepyHub.autoHandoff = value
end)
ui.boxMods = tabs.combat:AddLeftGroupbox("mods")
ui.boxMods:AddToggle("modsRapidFireEn", {
Persist = false,
Text = "rapid fire",
Default = false,
}):OnChanged(function(enabled)
config.rapidFire = enabled == true
if config.rapidFire then
app.callFeature("startRapidFire")
else
app.callFeature("stopRapidFire")
end
end)
ui.counterModeDropdown = ui.boxMods:AddDropdown("vsCounterMode", {
Text = "counters",
Default = config.counterMode or "Disabled",
Values = { "Disabled", "UE", "Kicia", "Solix", "Nebula" },
})
ui.counterModeDropdown:OnChanged(function(value)
config.counterMode = value or "Disabled"
if type(app.setCounterMode) == "function" then
app.setCounterMode(config.counterMode)
end
end)
do
local builtInRagebotUpdateRotation = nil
pcall(function()
builtInRagebotUpdateRotation = replicatedStorage.Remotes.Replication.Fighter:FindFirstChild('UpdateRotation') or replicatedStorage.Remotes:FindFirstChild('UpdateRotation', true)
end)
local BUILT_IN_RAGEBOT_HOLD = 1
local builtInRagebotState = {
counterActive = false,
fire = false,
report = nil,
counter = nil,
}
local rageCounterSettings = {
active = false,
mode = 'repetitive',
swapToMelee = true,
swapEvery = 0.3,
enemiesOnly = true,
aliveOnly = true,
engine = { flySpeed = 15000, zigAmplitude = 400, zigFrequency = 8, cycle = 0.05, flyTime = 0.025, depth = 6, boost = 100000, boostEvery = 0.6, spread = 30 },
}
local builtInRagebotToSpawn
local function builtInRagebotLog(message)
warn('[rage] ' .. tostring(message))
end
local function builtInRagebotRoot()
local character = player.Character
return character and character:FindFirstChild('HumanoidRootPart')
end
local rageControllerCache = nil
local function builtInRagebotController()
local cached = rageControllerCache
if cached then
return cached
end
local controller = requireOptionalModule(player.PlayerScripts.Controllers.FighterController)
if controller then
rageControllerCache = controller
end
return controller
end
local builtInRagebotSpectateCache = nil
local function builtInRagebotDuel()
if not builtInRagebotSpectateCache then
builtInRagebotSpectateCache = requireOptionalModule(player.PlayerScripts.Controllers.SpectateController)
end
local current = builtInRagebotSpectateCache and builtInRagebotSpectateCache.CurrentDuelSubject
if type(current) ~= 'table' then
return nil
end
return current
end
local function builtInRagebotAlive(fighter)
if type(fighter) ~= 'table' or type(fighter.Items) ~= 'table' or #fighter.Items == 0 then
return false
end
local character = player.Character
local humanoid = character and character:FindFirstChildOfClass('Humanoid')
return humanoid ~= nil and humanoid.Health > 0
end
local function builtInRagebotSetReport(status, target)
builtInRagebotState.report = status and { status = status, target = target } or nil
end
local builtInRagebotPipeline = {
active = false, users = 0, holding = false, release = nil,
loop = nil, storageIndex = nil, utilityIndex = nil,
originalStorage = nil, originalUtility = nil,
}
local function ragePipelineCleanup()
if not builtInRagebotPipeline.active then
return
end
builtInRagebotPipeline.active = false
builtInRagebotPipeline.holding = false
if builtInRagebotPipeline.release then
pcall(task.cancel, builtInRagebotPipeline.release)
builtInRagebotPipeline.release = nil
end
if builtInRagebotPipeline.loop then
pcall(debug.setupvalue, builtInRagebotPipeline.loop, builtInRagebotPipeline.storageIndex, builtInRagebotPipeline.originalStorage)
pcall(debug.setupvalue, builtInRagebotPipeline.loop, builtInRagebotPipeline.utilityIndex, builtInRagebotPipeline.originalUtility)
end
builtInRagebotPipeline.loop = nil
end
local function builtInRagebotPipelineBuild()
if builtInRagebotPipeline.active then
return true
end
local controller = builtInRagebotController()
local loop = controller and controller._CameraReplicationLoop
if type(loop) ~= 'function' then
return false
end
local utility = requireOptionalModule(replicatedStorage.Modules.Utility)
if not utility then
return false
end
local encode = utility.EncodeCameraRotation
if type(encode) ~= 'function' then
return false
end
local ok, upvalues = pcall(debug.getupvalues, loop)
if not ok or type(upvalues) ~= 'table' then
return false
end
local storageIndex, utilityIndex
for index, value in upvalues do
if value == replicatedStorage then
storageIndex = index
end
if value == utility then
utilityIndex = index
end
end
if not storageIndex or not utilityIndex then
return false
end
local swallow
local swallowing = setmetatable({}, {
__index = function() return swallow end,
__call = function() return swallow end,
__newindex = function() end,
__tostring = function() return 'ReplicatedStorage' end,
__metatable = 'The metatable is locked',
})
swallow = swallowing
local storageStandIn = setmetatable({}, {
__index = function(_, key)
if builtInRagebotPipeline.holding then
return swallowing
end
return replicatedStorage[key]
end,
__tostring = function() return 'ReplicatedStorage' end,
__metatable = 'The metatable is locked',
})
local utilityStandIn = setmetatable({}, { __index = utility })
utilityStandIn.EncodeCameraRotation = function(_, rotation, ...)
if builtInRagebotState.report ~= nil then
return '\0\0'
end
return encode(utility, rotation, ...)
end
local storageOk = pcall(debug.setupvalue, loop, storageIndex, storageStandIn)
local utilityOk = pcall(debug.setupvalue, loop, utilityIndex, utilityStandIn)
if not storageOk or not utilityOk then
pcall(debug.setupvalue, loop, storageIndex, replicatedStorage)
pcall(debug.setupvalue, loop, utilityIndex, utility)
return false
end
builtInRagebotPipeline.active = true
builtInRagebotPipeline.loop = loop
builtInRagebotPipeline.storageIndex, builtInRagebotPipeline.utilityIndex = storageIndex, utilityIndex
builtInRagebotPipeline.originalStorage, builtInRagebotPipeline.originalUtility = replicatedStorage, utility
return true
end
local function builtInRagebotHoldSend(encoded)
if not builtInRagebotPipeline.active then
return
end
local remote = builtInRagebotUpdateRotation
if not remote then
return
end
pcall(function()
remote:FireServer(encoded, nil)
end)
builtInRagebotPipeline.holding = true
if builtInRagebotPipeline.release then
pcall(task.cancel, builtInRagebotPipeline.release)
end
builtInRagebotPipeline.release = task.delay(BUILT_IN_RAGEBOT_HOLD, function()
builtInRagebotPipeline.holding = false
builtInRagebotPipeline.release = nil
end)
end
local function ragePipelineAcquire()
builtInRagebotPipeline.users = builtInRagebotPipeline.users + 1
builtInRagebotPipelineBuild()
end
local function ragePipelineRelease()
builtInRagebotPipeline.users = math.max(0, builtInRagebotPipeline.users - 1)
if builtInRagebotPipeline.users == 0 then
ragePipelineCleanup()
end
end
local builtInRagebotRepetitive = {}
function builtInRagebotRepetitive.value(key, default)
local value = tonumber(config[key])
if value == nil then
return default
end
return value
end
function builtInRagebotRepetitive.new()
return {
started = nil,
fly = Vector3.zero,
spawn = nil,
boostAt = 0,
}
end
function builtInRagebotRepetitive.reset(state)
state.started = nil
state.fly = Vector3.zero
state.spawn = nil
state.boostAt = 0
end
function builtInRagebotRepetitive.pose(state, now, delta, from, engine)
if not state.started then
state.started = now
state.spawn = Vector3.new(from.x, from.y, from.z)
state.fly = state.spawn
state.boostAt = now + engine.boostEvery
end
local fly = state.fly + Vector3.new(0, engine.flySpeed * delta, 0)
if now >= state.boostAt then
fly = fly + Vector3.new(0, engine.boost, 0)
state.boostAt = now + engine.boostEvery
end
state.fly = fly
local length = math.max(engine.cycle, 0.005)
local elapsed = now - state.started
local cycle = math.floor(elapsed / length)
local phase = elapsed / length - cycle
local share = math.min(engine.flyTime / length, 0.95)
if phase < share then
return {
x = fly.X + math.cos(now * engine.zigFrequency) * engine.zigAmplitude,
y = fly.Y,
z = fly.Z,
flying = true,
}
end
local spawn = state.spawn
return {
x = spawn.X,
y = spawn.Y - engine.depth,
z = spawn.Z,
flying = false,
}
end
local builtInRagebotBlink = {}
function builtInRagebotBlink.new()
return {
started = nil,
fly = Vector3.zero,
spawn = nil,
boostAt = 0,
stopIdx = nil,
stop = nil,
pointIndex = nil,
}
end
function builtInRagebotBlink.reset(state)
state.started = nil
state.fly = Vector3.zero
state.spawn = nil
state.boostAt = 0
state.stopIdx = nil
state.stop = nil
state.pointIndex = nil
end
function builtInRagebotBlink.pose(state, now, delta, from, points, random, engine)
local depth = builtInRagebotRepetitive.value('CtrRepetitiveDepth', 6)
local cycleLength = math.max(builtInRagebotRepetitive.value('CtrRepetitiveCycleMs', 50), 5) / 1000
local flyTime = math.min(builtInRagebotRepetitive.value('CtrRepetitiveFlyMs', 25) / 1000, cycleLength * 0.95)
local boost = builtInRagebotRepetitive.value('CtrRepetitiveBoost', 100000)
local boostEvery = builtInRagebotRepetitive.value('CtrRepetitiveBoostMs', 600) / 1000
local zigFrequency = builtInRagebotRepetitive.value('CtrRepetitiveZigFreq', 8)
local zigAmplitude = builtInRagebotRepetitive.value('CtrRepetitiveZigAmp', 400)
local flySpeed = builtInRagebotRepetitive.value('CtrRepetitiveFlySpeed', 15000)
if not state.started then
state.started = now
state.spawn = Vector3.new(from.x, from.y, from.z)
state.fly = state.spawn
state.boostAt = now + boostEvery
state.stopIdx, state.stop, state.pointIndex = nil, nil, nil
end
local elapsed = now - state.started
local cycle = math.floor(elapsed / cycleLength)
local phase = elapsed / cycleLength - cycle
local flying = phase < flyTime / cycleLength
if now >= state.boostAt then
if flying then
state.fly = state.fly + Vector3.new(0, boost, 0)
end
state.boostAt = now + boostEvery
end
if not flying then
if cycle ~= state.stopIdx or not state.stop then
state.stopIdx = cycle
if points and #points > 0 then
local index = math.clamp(math.floor(random() * #points) + 1, 1, #points)
if #points > 1 and index == state.pointIndex then
index = index % #points + 1
end
state.pointIndex = index
state.stop = points[index]
else
state.stop = state.spawn - Vector3.new(0, depth, 0)
end
end
return {
x = state.stop.X,
y = state.stop.Y,
z = state.stop.Z,
flying = false,
}
end
local zig = math.cos(elapsed * zigFrequency) * zigAmplitude * delta
state.fly = state.fly + Vector3.new(zig, flySpeed * delta, 0)
return {
x = state.fly.X,
y = state.fly.Y,
z = state.fly.Z,
flying = true,
}
end
local builtInRagebotCounter = {}
function builtInRagebotCounter.new()
return {
life = false, born = 0, mode = nil, last = nil, equipAt = 0,
repetitive = builtInRagebotRepetitive.new(),
blink = builtInRagebotBlink.new(),
nebula = { tracks = setmetatable({}, { __mode = 'k' }), stayAt = 0, stayOn = false },
anchor = nil, unjoin = nil,
points = nil, pointsAt = 0,
}
end
local function builtInRagebotCounterOver(counter, forget)
if forget then
counter.anchor = nil
end
if counter.life then
pcall(builtInRagebotToSpawn)
end
counter.life = false
counter.last = nil
counter.equipAt = 0
counter.points = nil
counter.pointsAt = 0
counter.nebula.tracks = setmetatable({}, { __mode = 'k' })
counter.nebula.stayAt = 0
counter.nebula.stayOn = false
builtInRagebotRepetitive.reset(counter.repetitive)
builtInRagebotBlink.reset(counter.blink)
end
local function builtInRagebotIsMeleeItem(item)
return type(item) == 'table' and type(item.Info) == 'table' and item.Info.Type == 'Melee'
end
local function builtInRagebotNebulaClassify(counter, opponent, now)
local targetPlayer = opponent and opponent.player
local targetRoot = opponent and opponent.root
if not targetPlayer or not targetRoot then
return false
end
local tracks = counter.nebula.tracks
local track = tracks[targetPlayer]
if not track then
track = { normalAt = now }
tracks[targetPlayer] = track
end
local position = targetRoot.Position
if not track.centre and position.Y > -5000
and math.abs(position.X) < 100000
and math.abs(position.Y) < 100000
and math.abs(position.Z) < 100000 then
track.centre = position
end
if not track.centre then
return false
end
local offset = position - track.centre
if math.abs(offset.X) > 250 or math.abs(offset.Y) > 250 or math.abs(offset.Z) > 250 then
track.status = 'RAGEBOT'
track.normalAt = now
elseif track.status ~= 'Legit' then
if now - track.normalAt >= 0.6 then
track.status = 'Legit'
end
else
track.normalAt = now
end
return track.status == 'RAGEBOT'
end
local function builtInRagebotCounterStep(counter, deps)
local settings = rageCounterSettings
if not settings.active then
if counter.life then
deps.rescue(counter.anchor)
end
builtInRagebotCounterOver(counter, true)
return nil
end
local fighter = deps.fighter()
local root = fighter and deps.root()
if not fighter or not root then
builtInRagebotCounterOver(counter, true)
return 'counter: no character...'
end
if counter.mode ~= settings.mode then
if counter.life then
deps.rescue(counter.anchor)
end
builtInRagebotCounterOver(counter, false)
counter.mode = settings.mode
end
local anchor = counter.anchor
if not anchor then
anchor = deps.position(root)
counter.anchor = anchor
end
local from = anchor
local now = deps.now()
local delta = counter.last and (now - counter.last) or 0
counter.last = now
if not counter.life then
counter.born = now
end
local status
local nebulaTarget = nil
local item = fighter.EquippedItem
local holdingMelee = builtInRagebotIsMeleeItem(item)
if settings.swapToMelee and not config.voidspam and not holdingMelee and now >= (counter.equipAt or 0) then
for _, carried in fighter.Items do
if builtInRagebotIsMeleeItem(carried) then
deps.equip(fighter, carried)
counter.equipAt = now + (tonumber(settings.swapEvery) or 0.3)
break
end
end
end
if settings.mode == 'repetitive' then
counter.life = true
local pose = builtInRagebotRepetitive.pose(counter.repetitive, now, delta, from, settings.engine)
deps.place(root, pose, counter.anchor)
status = string.format('repetitive movement: at %s...', tostring(math.floor(pose.y)))
elseif settings.mode == 'blink' then
counter.life = true
if not counter.points or (#counter.points == 0 and now - counter.pointsAt >= 1) then
counter.points = deps.repetitivePoints(from)
counter.pointsAt = now
end
local pose = builtInRagebotBlink.pose(counter.blink, now, delta, from, counter.points, deps.random, settings.engine)
deps.place(root, pose, counter.anchor)
status = string.format('blink: at %s...', tostring(math.floor(pose.y)))
elseif settings.mode == 'nebula' then
counter.life = true
local opponents = deps.opponents(root)
for _, opponent in opponents do
if opponent.health > 0 and opponent.inside and (not settings.enemiesOnly or not opponent.ally)
and builtInRagebotNebulaClassify(counter, opponent, now) then
if not nebulaTarget or opponent.distance < nebulaTarget.distance then
nebulaTarget = opponent
end
end
end
if nebulaTarget and nebulaTarget.root and nebulaTarget.root.Parent then
local stayOn = counter.nebula.stayOn
if stayOn then
if now - counter.nebula.stayAt >= 0.35 then
stayOn = false
counter.nebula.stayAt = now
end
elseif now - counter.nebula.stayAt >= 0.5 then
stayOn = true
counter.nebula.stayAt = now
end
counter.nebula.stayOn = stayOn
if stayOn then
local targetPosition = nebulaTarget.root.Position
local targetVelocity = nebulaTarget.root.AssemblyLinearVelocity
if targetVelocity.Magnitude > 0.5 then
targetPosition += targetVelocity.Unit * 6
end
deps.place(root, {
x = targetPosition.X,
y = targetPosition.Y,
z = targetPosition.Z + 1,
flying = true,
}, counter.anchor)
status = 'Nebula counter: engaging ' .. tostring(nebulaTarget.name or 'ragebot')
else
local currentPosition = root.Position
deps.place(root, {
x = currentPosition.X,
y = 10000,
z = currentPosition.Z,
flying = true,
}, counter.anchor)
status = 'Nebula counter: waiting for next engage'
end
else
if not counter.points or (#counter.points == 0 and now - counter.pointsAt >= 1) then
counter.points = deps.repetitivePoints(from)
counter.pointsAt = now
end
local pose = builtInRagebotBlink.pose(counter.blink, now, delta, from, counter.points, deps.random, settings.engine)
deps.place(root, pose, counter.anchor)
status = 'Nebula counter: scanning for void jumps'
end
end
if holdingMelee and item and now >= (tonumber(item._equip_cooldown) or 0) then
local aim = nebulaTarget
if settings.mode ~= 'nebula' then
aim = nil
for _, opponent in deps.opponents(root) do
if opponent.health > 0 and opponent.inside and (not settings.enemiesOnly or not opponent.ally) then
if not aim or opponent.distance < aim.distance then
aim = opponent
end
end
end
end
if aim and aim.part then
deps.swing(item, aim.part)
end
end
return status
end
local counterProtectedCache = setmetatable({}, { __mode = "k" })
app.counterHelpers = {}
function app.counterHelpers.getCharacter(targetPlayer)
if not targetPlayer then
return nil
end
local ok, character = pcall(function()
return targetPlayer.Character
end)
return ok and character or nil
end
function app.counterHelpers.getHumanoid(character)
if not character then
return nil
end
local ok, humanoid = pcall(function()
return character:FindFirstChildOfClass("Humanoid")
end)
return ok and humanoid or nil
end
function app.counterHelpers.getRoot(character)
if not character then
return nil
end
local ok, root = pcall(function()
local part = character:FindFirstChild("HumanoidRootPart")
return part and part:IsA("BasePart") and part or nil
end)
return ok and root or nil
end
function app.counterHelpers.isAlive(targetPlayer)
local character = app.counterHelpers.getCharacter(targetPlayer)
local humanoid = app.counterHelpers.getHumanoid(character)
return humanoid ~= nil and humanoid.Health > 0
end
function app.counterHelpers.isEnemy(targetPlayer)
if not targetPlayer or targetPlayer == player then
return false
end
local ok, enemy = pcall(manipulation.isEnemyPlayer, targetPlayer)
if ok then
return enemy == true
end
local myTeam = player and player:GetAttribute("TeamID")
local theirTeam = targetPlayer:GetAttribute("TeamID")
if myTeam ~= nil and theirTeam ~= nil then
return myTeam ~= theirTeam
end
return player ~= nil and targetPlayer.Team ~= player.Team
end
function app.counterHelpers.isSpawnProtected(character)
if not character then
return false
end
local now = os.clock()
local cached = counterProtectedCache[character]
if cached and now - cached.at < 0.2 then
return cached.value
end
local protected = false
local ok = pcall(function()
protected = character:FindFirstChildOfClass("ForceField") ~= nil
or character:FindFirstChild("InvincibilityParticles", true) ~= nil
if not protected then
local root = app.counterHelpers.getRoot(character)
if root then
for _, child in root:GetChildren() do
if child:IsA("Attachment") and child.Name == "Attachment" then
protected = true
break
end
end
end
end
end)
if not ok then
protected = false
end
counterProtectedCache[character] = {
at = now,
value = protected,
}
return protected
end
function app.counterHelpers.findTargetPart(character, partName)
if not character then
return nil
end
local names
if partName == "Head" then
names = { "HitboxHead", "Head", "HitboxBody", "HumanoidRootPart" }
else
names = { "HitboxBody", "HumanoidRootPart", "UpperTorso", "Torso" }
end
for _, name in names do
local ok, part = pcall(function()
local candidate = character:FindFirstChild(name)
return candidate and candidate:IsA("BasePart") and candidate or nil
end)
if ok and part then
return part
end
end
return nil
end
function app.counterHelpers.getPlayerFromPart(part)
if not part then
return nil
end
local ok, model = pcall(function()
return part:FindFirstAncestorOfClass("Model")
end)
while ok and model do
local success, targetPlayer = pcall(function()
return players:GetPlayerFromCharacter(model)
end)
if success and targetPlayer then
return targetPlayer
end
local parentOk, parentModel = pcall(function()
local parent = model.Parent
return parent and parent:FindFirstAncestorOfClass("Model") or nil
end)
if not parentOk then
break
end
model = parentModel
end
return nil
end
function app.counterHelpers.getTargets(ownRoot, includeOutOfBounds)
local targets = {}
if not ownRoot then
return targets
end
for _, targetPlayer in players:GetPlayers() do
if app.counterHelpers.isEnemy(targetPlayer) then
local character = app.counterHelpers.getCharacter(targetPlayer)
local humanoid = app.counterHelpers.getHumanoid(character)
local rootPart = app.counterHelpers.getRoot(character)
if humanoid and humanoid.Health > 0 and rootPart
and not app.counterHelpers.isSpawnProtected(character) then
local position = rootPart.Position
local inBounds = true
if type(manipulation.isOutOfBounds) == "function" then
local boundsOk, outOfBounds = pcall(manipulation.isOutOfBounds, position)
inBounds = boundsOk and not outOfBounds
elseif type(app.isNearOobArea) == "function" then
local boundsOk, nearOutOfBounds = pcall(app.isNearOobArea, position, 8)
inBounds = boundsOk and not nearOutOfBounds
end
if (inBounds or includeOutOfBounds) and (not includeOutOfBounds or position.Y >= -5000) then
targets[#targets + 1] = {
name = targetPlayer.Name,
player = targetPlayer,
character = character,
humanoid = humanoid,
health = humanoid.Health,
ally = false,
inside = inBounds or includeOutOfBounds == true,
rager = false,
part = app.counterHelpers.findTargetPart(character, "Body") or rootPart,
root = rootPart,
position = position,
velocity = rootPart.AssemblyLinearVelocity,
distance = (position - ownRoot.Position).Magnitude,
}
end
end
end
end
return targets
end
local function builtInRagebotCounterResolve()
local fighters = builtInRagebotController()
if not fighters then
return nil
end
local random = Random.new()
local function root()
local part = builtInRagebotRoot()
return part and part:IsA('BasePart') and part or nil
end
return {
now = tick,
fighter = function()
local fighter = fighters.LocalFighter
return builtInRagebotAlive(fighter) and fighter or nil
end,
root = root,
opponents = function(ownRoot)
return app.counterHelpers.getTargets(ownRoot, rageCounterSettings.mode == 'nebula')
end,
equip = function(fighter, item)
local data = type(item) == 'table' and item.Data
local index = type(data) == 'table' and data.ItemIndex
if index ~= nil and type(fighter.EquipItem) == 'function' then
task.spawn(function()
pcall(fighter.EquipItem, fighter, index)
end)
end
end,
swing = function(item, part)
if not item or not part or not part.Parent then
return
end
local ok, payload, tokenName = pcall(function()
return manipulation.buildPayload(item, part, part.Parent, fighters)
end)
if ok and payload and tokenName then
pcall(manipulation.send, item, tokenName, payload)
end
end,
repetitivePoints = function(spawn)
local points = {}
local origin = Vector3.new(spawn.x, spawn.y, spawn.z)
local depth = builtInRagebotRepetitive.value('CtrRepetitiveDepth', 6)
local radius = builtInRagebotRepetitive.value('CtrRepetitiveRadius', 30)
local params = RaycastParams.new()
params.FilterType = Enum.RaycastFilterType.Exclude
params.FilterDescendantsInstances = player.Character and { player.Character } or {}
params.RespectCanCollide = true
for _ = 1, 60 do
if #points >= 16 then
break
end
local angle = random:NextNumber(0, math.pi * 2)
local distance = random:NextNumber(4, math.max(radius, 5))
local sample = origin + Vector3.new(math.cos(angle) * distance, 8, math.sin(angle) * distance)
local ok, result = pcall(function()
return workspace:Raycast(sample, Vector3.new(0, -30, 0), params)
end)
if ok and result and result.Normal.Y > 0.7 then
local position = result.Position - Vector3.new(0, depth, 0)
local nearOob = app.isNearOobArea and app.isNearOobArea(position, 8)
if not nearOob then
points[#points + 1] = position
end
end
end
return points
end,
rescue = function(anchor)
local part = root()
if part and anchor then
part.AssemblyLinearVelocity = Vector3.zero
part.Position = Vector3.new(anchor.x, anchor.y + 3, anchor.z)
part.Orientation = Vector3.zero
else
builtInRagebotToSpawn()
end
end,
position = function(part)
local position = part.Position
return { x = position.X, y = position.Y, z = position.Z }
end,
place = function(part, pose, anchor)
local pitch = pose.flying and (-math.pi / 2) or (math.pi / 2)
local yaw = tonumber(pose.yaw) or 0
part.Position = Vector3.new(pose.x, pose.y, pose.z)
part.Orientation = Vector3.new(math.deg(pitch), math.deg(yaw), 0)
part.AssemblyLinearVelocity = Vector3.zero
end,
random = function()
return random:NextNumber()
end,
heartbeat = runService.Heartbeat,
join = function(frame)
local connection = track(runService.Heartbeat:Connect(frame))
return function()
connection = disconnect(connection)
end
end,
}
end
function builtInRagebotToSpawn()
local character = player.Character
local part = character and character:FindFirstChild('HumanoidRootPart')
if not part or not part:IsA('BasePart') then
return
end
local duel = builtInRagebotDuel()
local map = duel and type(duel.Map) == 'table' and duel.Map.Model
local folder = typeof(map) == 'Instance' and map:FindFirstChild('Spawns')
if not folder then
return
end
for _, spawn in folder:GetDescendants() do
if spawn:IsA('BasePart') then
part.AssemblyLinearVelocity = Vector3.zero
part.Position = spawn.Position + Vector3.new(0, 3, 0)
part.Orientation = Vector3.zero
return
end
end
end
app.builtInRagebotRescue = builtInRagebotToSpawn
app.startDesyncCounter = function()
local meowCat = app.catMark("startDesyncCounter", {
whisker = "astral/startDesyncCounter/whisker/c66ea6ce", purr = "astral/startDesyncCounter/purr/8764bdf0", paw = "astral/startDesyncCounter/paw/37d0e9ad",
claw = "astral/startDesyncCounter/claw/b4dd1a08", tail = "astral/startDesyncCounter/tail/e5927089", fur = "astral/startDesyncCounter/fur/e3c5cdf4",
kitten = "astral/startDesyncCounter/kitten/d4f20954", tabby = "astral/startDesyncCounter/tabby/287e4d93", calico = "astral/startDesyncCounter/calico/6a459886",
litter = "astral/startDesyncCounter/litter/71eccba3", catnip = "astral/startDesyncCounter/catnip/5c79a0f8", hairball = "astral/startDesyncCounter/hairball/8eeb47fe",
scratchpost = "astral/startDesyncCounter/scratchpost/361f3aa1", mittens = "astral/startDesyncCounter/mittens/09d521f7",
})
if builtInRagebotState.counterActive then
return true
end
local deps = builtInRagebotCounterResolve()
if not deps then
builtInRagebotSetReport("counter: controller unavailable", nil)
return false
end
local counter = builtInRagebotCounter.new()
rageCounterSettings.active = true
builtInRagebotState.counterActive = true
builtInRagebotState.counter = counter
ragePipelineAcquire()
local function stepCounter()
if not builtInRagebotState.counterActive or builtInRagebotState.counter ~= counter then
return
end
local ok, status = pcall(builtInRagebotCounterStep, counter, deps)
if ok and status ~= nil then
builtInRagebotSetReport(status, nil)
elseif not ok then
builtInRagebotLog("counter step failed: " .. tostring(status))
end
end
local ok, unjoin = pcall(function()
return deps.join(stepCounter)
end)
if not ok then
builtInRagebotState.counterActive = false
rageCounterSettings.active = false
builtInRagebotState.counter = nil
ragePipelineRelease()
builtInRagebotSetReport("counter: startup failed", nil)
return false
end
counter.unjoin = type(unjoin) == "function" and unjoin or nil
return true
end
app.stopDesyncCounter = function()
if not builtInRagebotState.counterActive then
return
end
builtInRagebotState.counterActive = false
rageCounterSettings.active = false
local counter = builtInRagebotState.counter
builtInRagebotState.counter = nil
if counter then
if counter.unjoin then
counter.unjoin()
end
builtInRagebotCounterOver(counter, true)
end
builtInRagebotSetReport(nil)
ragePipelineRelease()
return true
end
local rageCounterOwners = { repetitiveMovement = false, blinkCounter = false }
local counterBaseEngine = rageCounterSettings.engine
local counterBaseValues = {}
local counterValueKeys = {
"CtrRepetitiveDepth", "CtrRepetitiveCycleMs", "CtrRepetitiveFlyMs",
"CtrRepetitiveBoost", "CtrRepetitiveBoostMs", "CtrRepetitiveZigFreq",
"CtrRepetitiveZigAmp", "CtrRepetitiveFlySpeed", "CtrRepetitiveRadius",
}
for _, key in counterValueKeys do
counterBaseValues[key] = config[key]
end
local counterModeProfiles = {
UE = {
mode = "repetitive",
engine = { flySpeed = 120, zigAmplitude = 8, zigFrequency = 8, cycle = 0.25, flyTime = 0.12, depth = 6, boost = 0, boostEvery = 0.6, spread = 12 },
values = { CtrRepetitiveDepth = 6, CtrRepetitiveCycleMs = 250, CtrRepetitiveFlyMs = 120, CtrRepetitiveBoost = 0, CtrRepetitiveBoostMs = 600, CtrRepetitiveZigFreq = 8, CtrRepetitiveZigAmp = 8, CtrRepetitiveFlySpeed = 120, CtrRepetitiveRadius = 12 },
},
Kicia = {
mode = "blink",
engine = { flySpeed = 150, zigAmplitude = 10, zigFrequency = 8, cycle = 0.3, flyTime = 0.12, depth = 6, boost = 0, boostEvery = 0.6, spread = 18 },
values = { CtrRepetitiveDepth = 6, CtrRepetitiveCycleMs = 300, CtrRepetitiveFlyMs = 120, CtrRepetitiveBoost = 0, CtrRepetitiveBoostMs = 600, CtrRepetitiveZigFreq = 8, CtrRepetitiveZigAmp = 10, CtrRepetitiveFlySpeed = 150, CtrRepetitiveRadius = 18 },
},
Solix = {
mode = "blink",
engine = { flySpeed = 180, zigAmplitude = 12, zigFrequency = 10, cycle = 0.35, flyTime = 0.14, depth = 8, boost = 0, boostEvery = 0.6, spread = 30 },
values = { CtrRepetitiveDepth = 8, CtrRepetitiveCycleMs = 350, CtrRepetitiveFlyMs = 140, CtrRepetitiveBoost = 0, CtrRepetitiveBoostMs = 600, CtrRepetitiveZigFreq = 10, CtrRepetitiveZigAmp = 12, CtrRepetitiveFlySpeed = 180, CtrRepetitiveRadius = 30 },
},
Nebula = {
mode = "nebula",
engine = { flySpeed = 240, zigAmplitude = 18, zigFrequency = 16, cycle = 0.18, flyTime = 0.13, depth = 10, boost = 0, boostEvery = 0.6, spread = 36 },
values = { CtrRepetitiveDepth = 10, CtrRepetitiveCycleMs = 180, CtrRepetitiveFlyMs = 130, CtrRepetitiveBoost = 0, CtrRepetitiveBoostMs = 600, CtrRepetitiveZigFreq = 16, CtrRepetitiveZigAmp = 18, CtrRepetitiveFlySpeed = 240, CtrRepetitiveRadius = 36 },
},
}
local function builtInRagebotCounterRefresh()
local selectedMode = app.voidspamRunning and "Solix" or (config.counterMode or "Disabled")
local selectedProfile = counterModeProfiles[selectedMode]
local repetitiveWanted = config.repetitiveMovement == true or (selectedMode == "UE")
local blinkWanted = config.blinkCounter == true or (selectedMode == "Kicia" or selectedMode == "Solix")
local nebulaWanted = selectedMode == "Nebula"
if selectedProfile then
rageCounterSettings.engine = selectedProfile.engine
rageCounterSettings.mode = selectedProfile.mode
for key, value in selectedProfile.values do
config[key] = value
end
else
rageCounterSettings.engine = counterBaseEngine
for _, key in counterValueKeys do
config[key] = counterBaseValues[key]
end
end
config.builtInRagebotCounter = repetitiveWanted or blinkWanted or nebulaWanted
if blinkWanted or nebulaWanted then
if not selectedProfile then
rageCounterSettings.mode = "blink"
end
app.callFeature("startDesyncCounter")
elseif repetitiveWanted then
if not selectedProfile then
rageCounterSettings.mode = "repetitive"
end
app.callFeature("startDesyncCounter")
else
app.callFeature("stopDesyncCounter")
end
local repetitiveFireWanted = repetitiveWanted and not blinkWanted and not nebulaWanted
if rageCounterOwners.repetitiveMovement ~= repetitiveFireWanted then
rageCounterOwners.repetitiveMovement = repetitiveFireWanted
app.sharedCounterFire("repetitiveMovement", repetitiveFireWanted)
end
if rageCounterOwners.blinkCounter ~= blinkWanted then
rageCounterOwners.blinkCounter = blinkWanted
app.sharedCounterFire("blinkCounter", blinkWanted)
end
end
app.setCounterMode = function(mode)
if mode ~= "Disabled" and not counterModeProfiles[mode] then
mode = "Disabled"
end
config.counterMode = mode or "Disabled"
builtInRagebotCounterRefresh()
return true
end
app.startRepetitiveMovement = function()
config.repetitiveMovement = true
if config.blinkCounter then
config.blinkCounter = false
pcall(function()
app.blinkCounterToggle:SetValue(false)
end)
end
builtInRagebotCounterRefresh()
end
app.stopRepetitiveMovement = function()
config.repetitiveMovement = false
builtInRagebotCounterRefresh()
end
app.startBlinkCounter = function()
config.blinkCounter = true
if config.repetitiveMovement then
config.repetitiveMovement = false
pcall(function()
app.repetitiveMovementToggle:SetValue(false)
end)
end
builtInRagebotCounterRefresh()
end
app.stopBlinkCounter = function()
config.blinkCounter = false
builtInRagebotCounterRefresh()
end
end
task.wait()
task.wait()
do
do
app.nearestHostile = function(position, maxDistance)
local best = nil
local bestDistance = maxDistance
for _, other in players:GetPlayers() do
local character = other ~= player and other.Character
local otherRoot = character and character:FindFirstChild("HumanoidRootPart")
local otherHumanoid = character and character:FindFirstChildOfClass("Humanoid")
local differentTeam = player.Team == nil or other.Team == nil or player.Team ~= other.Team
if otherRoot and otherHumanoid and otherHumanoid.Health > 0 and differentTeam then
local gap = (otherRoot.Position - position).Magnitude
if gap < bestDistance then
best = otherRoot
bestDistance = gap
end
end
end
return best, bestDistance
end
local holdState = { hold = nil, stepped = nil, post = nil, changed = nil, changedRoot = nil, watcher = nil, renderBound = false }
local holdRenderId = "astralFinalPositionHold"
app.positionHeld = function()
return holdState.hold ~= nil
end
local function holdEnforceRoot(root, lockedPosition)
if (root.Position - lockedPosition).Magnitude > 0.5 then
root.Position = lockedPosition
end
root.AssemblyLinearVelocity = zeroVector
root.AssemblyAngularVelocity = zeroVector
end
local function holdEnforcePivot(root, lockedPosition)
local character = root.Parent
if character and character:IsA("Model") and (character:GetPivot().Position - lockedPosition).Magnitude > 0.5 then
root.Position = lockedPosition
end
end
local function holdEnforce()
local hold = holdState.hold
if not hold then
return
end
if hold.untilAt and os.clock() >= hold.untilAt then
app.releasePosition()
return
end
local root = app.getHumanoidRootPart(player)
if not root then
return
end
local lockedPosition = hold.position
pcall(holdEnforceRoot, root, lockedPosition)
pcall(holdEnforcePivot, root, lockedPosition)
end
local function holdWatchRoot()
local root = app.getHumanoidRootPart(player)
if root and holdState.changedRoot ~= root then
holdState.changed = disconnect(holdState.changed)
holdState.changedRoot = root
holdState.changed = track(root:GetPropertyChangedSignal("Position"):Connect(holdEnforce))
end
end
app.holdPosition = function(position, seconds)
if typeof(position) == "CFrame" then
position = position.Position
end
if typeof(position) ~= "Vector3" or not app.validVector(position) then
return false
end
holdState.hold = { position = position, untilAt = seconds and (os.clock() + seconds) or nil }
if not holdState.stepped then
holdState.stepped = track(runService.Stepped:Connect(holdEnforce))
holdState.post = track((runService.PostSimulation or runService.Heartbeat):Connect(holdEnforce))
holdState.watcher = track(runService.Heartbeat:Connect(function()
if holdState.hold then
holdWatchRoot()
holdEnforce()
end
end))
end
if not holdState.renderBound then
holdState.renderBound = pcall(function()
runService:BindToRenderStep(holdRenderId, Enum.RenderPriority.Last.Value + 2, holdEnforce)
end)
end
holdWatchRoot()
holdEnforce()
return true
end
app.releasePosition = function()
holdState.hold = nil
holdState.stepped = disconnect(holdState.stepped)
holdState.post = disconnect(holdState.post)
holdState.watcher = disconnect(holdState.watcher)
holdState.changed = disconnect(holdState.changed)
holdState.changedRoot = nil
if holdState.renderBound then
holdState.renderBound = false
pcall(function() runService:UnbindFromRenderStep(holdRenderId) end)
end
end
app.stopPositionHold = app.releasePosition
local autoDodgeState = { connection = nil, lastDodge = 0 }
app.startAutoDodge = function()
config.autoDodge = true
if autoDodgeState.connection then
return
end
autoDodgeState.lastDodge = 0
autoDodgeState.connection = track(runService.Heartbeat:Connect(function()
if not config.autoDodge then
return
end
local now = os.clock()
if now - autoDodgeState.lastDodge < 0.2 then
return
end
local root = app.getHumanoidRootPart(player)
if not root then
return
end
local radius = math.clamp(tonumber(config.autoDodgeRadius) or 10, 1, 20)
for _, targetPlayer in players:GetPlayers() do
if targetPlayer ~= player and app.canTarget(targetPlayer) then
local targetRoot = app.getHumanoidRootPart(targetPlayer)
local targetHumanoid = targetPlayer.Character and targetPlayer.Character:FindFirstChildOfClass("Humanoid")
if targetRoot and targetHumanoid and targetHumanoid.Health > 0 then
local delta = root.Position - targetRoot.Position
local distance = delta.Magnitude
if distance <= radius then
local targetYaw = math.rad(targetRoot.Orientation.Y)
local fallbackDirection = Vector3.new(math.sin(targetYaw), 0, math.cos(targetYaw))
local direction = distance > 0.001 and delta.Unit or fallbackDirection
local destination = root.Position + direction * 50000
if app.validVector(destination) then
autoDodgeState.lastDodge = now
root.Position = destination
break
end
end
end
end
end
end))
end
app.stopAutoDodge = function()
config.autoDodge = false
autoDodgeState.connection = disconnect(autoDodgeState.connection)
end
local function restorePositionVelocity(root, realPosition)
if not root or not root.Parent or not realPosition then
return
end
local delta = realPosition - root.Position
if delta.Magnitude >= 0.01 then
pcall(setProperty, root, "AssemblyLinearVelocity", delta / (1 / 60))
local connection
connection = runService.Heartbeat:Connect(function()
connection:Disconnect()
pcall(setProperty, root, "AssemblyLinearVelocity", zeroVector)
pcall(setProperty, root, "AssemblyAngularVelocity", zeroVector)
end)
else
pcall(setProperty, root, "AssemblyLinearVelocity", zeroVector)
end
end
local falsePositionState = { connection = nil, render = nil, root = nil, realPosition = nil, offset = Vector3.zero, rollAt = 0 }
app.startFalsePosition = function()
config.falsePosition = true
falsePositionState.connection = disconnect(falsePositionState.connection)
falsePositionState.render = disconnect(falsePositionState.render)
falsePositionState.root = nil
falsePositionState.realPosition = nil
falsePositionState.rollAt = 0
falsePositionState.connection = track(runService.Heartbeat:Connect(function()
if not config.falsePosition then
return
end
local root = app.getHumanoidRootPart(player)
if not root then
return
end
local now = os.clock()
if now >= falsePositionState.rollAt then
local angle = math.random() * math.pi * 2
local radius = 40 + math.random() * 60
falsePositionState.rollAt = now + 1.5
falsePositionState.offset = Vector3.new(math.cos(angle) * radius, 0, math.sin(angle) * radius)
end
local realPosition = root.Position
falsePositionState.root = root
falsePositionState.realPosition = realPosition
pcall(setPosition, root, realPosition + falsePositionState.offset)
end))
falsePositionState.render = track(runService.RenderStepped:Connect(function()
local root = falsePositionState.root
local realPosition = falsePositionState.realPosition
if config.falsePosition and root and root.Parent and realPosition then
pcall(setPosition, root, realPosition)
end
end))
end
app.stopFalsePosition = function()
config.falsePosition = false
falsePositionState.connection = disconnect(falsePositionState.connection)
falsePositionState.render = disconnect(falsePositionState.render)
local root = falsePositionState.root
local realPosition = falsePositionState.realPosition
restorePositionVelocity(root, realPosition)
falsePositionState.root = nil
falsePositionState.realPosition = nil
end
local desyncState = { connection = nil, render = nil, root = nil, realPosition = nil, fakePosition = nil }
app.startDesync = function()
config.desync = true
desyncState.connection = disconnect(desyncState.connection)
desyncState.render = disconnect(desyncState.render)
desyncState.root, desyncState.realPosition, desyncState.fakePosition = nil, nil, nil
desyncState.connection = track(runService.Heartbeat:Connect(function()
if not config.desync then return end
local root = app.getHumanoidRootPart(player)
if not root then return end
local realPosition = root.Position
local distance = math.clamp(tonumber(config.desyncDistance) or 60, 5, 500)
local mode = config.desyncMode or "Position Desync V2"
local offsetX, offsetY, offsetZ = 0, 0, 0
if mode == "Lite Desync" then
local scale = 0.25
offsetX = (math.random() < 0.5 and -1 or 1) * distance * scale
offsetY = (math.random() < 0.5 and -1 or 1) * distance * scale
elseif mode == "Position Desync V1" then
local scale = 0.65
offsetX = (math.random() < 0.5 and -1 or 1) * distance * scale
offsetZ = (math.random() < 0.5 and -1 or 1) * distance * scale
elseif mode == "Voidspam Desync" then
local point = routePlan.reactivePositions[1]
if not point or not finiteVector(point) then
meleeFlow.farRoll()
point = meleeFlow.farStep(root)
end
if finiteVector(point) then
offsetX = point.X - realPosition.X
offsetY = point.Y - realPosition.Y
offsetZ = point.Z - realPosition.Z
end
else
offsetX = (math.random() < 0.5 and -1 or 1) * distance * (0.5 + math.random() * 0.5)
offsetY = (math.random() < 0.5 and -1 or 1) * distance * (0.5 + math.random() * 0.5)
end
local fakePosition = realPosition + Vector3.new(offsetX, offsetY, offsetZ)
desyncState.root, desyncState.realPosition, desyncState.fakePosition = root, realPosition, fakePosition
pcall(function() root.Position = fakePosition end)
publishPositionDesync("desync", realPosition, fakePosition)
end))
desyncState.render = track(runService.RenderStepped:Connect(function()
local root, realPosition = desyncState.root, desyncState.realPosition
if config.desync and root and root.Parent and realPosition then
pcall(setPosition, root, realPosition)
end
end))
end
app.stopDesync = function()
config.desync = false
desyncState.connection = disconnect(desyncState.connection)
desyncState.render = disconnect(desyncState.render)
local root, realPosition = desyncState.root, desyncState.realPosition
restorePositionVelocity(root, realPosition)
desyncState.root, desyncState.realPosition, desyncState.fakePosition = nil, nil, nil
clearPositionDesync()
end
end
end
ui.boxModuleTools = tabs.settings:AddLeftGroupbox("module tools")
ui.boxModuleTools:AddButton("reinit modules", function()
app.reinitGunModules()
end)
ui.boxModuleTools:AddButton("check modules", function()
app.checkGunModules()
end)
ui.boxAntiAim = tabs.character:AddLeftGroupbox("anti aim")
ui.boxAntiAim:AddToggle("charAaEn", { Text = "anti aim", Default = false }):OnChanged(function(v)
config.antiAim = v
if v then
app.callFeature("startAntiAim") else app.callFeature("stopAntiAim")
end
end)
ui.boxAntiAim:AddDropdown("charAaPitchMode", {
Text = "pitch",
Default = "disabled",
Values = { "disabled", "offset", "random", "look up", "look down", "custom", "extended custom", "extended random" },
}):OnChanged(function(v)
config.antiAimPitchMode = v
end)
ui.boxAntiAim:AddSlider("charAaCustomPitch", {
Text = "pitch angle",
Default = 0,
Min = -180,
Max = 180,
Rounding = 0,
}):OnChanged(function(v)
config.antiAimCustomPitch = v
end)
ui.boxAntiAim:AddDropdown("charAaYawMode", {
Text = "yaw",
Default = "disabled",
Values = { "disabled", "offset", "backwards", "left", "right", "spin", "sway", "jitter", "random", "custom" },
}):OnChanged(function(v)
config.antiAimYawMode = v
end)
ui.boxAntiAim:AddSlider("charAaCustomYaw", {
Text = "yaw angle",
Default = 0,
Min = -180,
Max = 180,
Rounding = 0,
}):OnChanged(function(v)
config.antiAimCustomYaw = v
end)
ui.boxAntiAim:AddSlider("charAaSpeed", {
Text = "anti aim speed",
Default = 100,
Min = 1,
Max = 500,
Rounding = 0,
}):OnChanged(function(v)
config.antiAimSpeed = v
end)
local importedFeatureConnections = {}
local importedDesyncOriginalAnchored = nil
local importedAutoHealthOriginalDestroyHeight = nil
local importedFakeRealCFrame = nil
local importedAutoBlockLastAt = 0
local function importedDisconnect(key)
local connection = importedFeatureConnections[key]
importedFeatureConnections[key] = nil
if connection then pcall(function() connection:Disconnect() end) end
end
local function importedRoot()
return app.getHumanoidRootPart(player)
end
local function importedAliveTarget(other)
if not other or other == player or not other.Character then return false end
if player.Team and other.Team and player.Team == other.Team then return false end
local root = app.getHumanoidRootPart(other)
local humanoid = other.Character:FindFirstChildOfClass("Humanoid")
return root ~= nil and humanoid ~= nil and humanoid.Health > 0 and other.Character:FindFirstChildOfClass("ForceField") == nil
end
app.startFakePosition = function()
importedDisconnect("fakePosition")
importedDisconnect("fakePositionRender")
config.fakePosition = true
local angle, linearT, lastWrite = 0, 0, 0
local realCFrame = nil
importedFeatureConnections.fakePosition = track(runService.Heartbeat:Connect(function(dt)
if not config.fakePosition then return end
local root = importedRoot()
if not root then return end
realCFrame = root.CFrame
importedFakeRealCFrame = realCFrame
local speed = math.max(1, tonumber(config.fakePositionSpeed) or 30)
if tick() - lastWrite < 1 / speed then return end
lastWrite = tick()
local radius = math.max(1, tonumber(config.fakePositionRadius) or 500)
local height = tonumber(config.fakePositionHeight) or 0
local count = math.clamp(math.floor(tonumber(config.fakePositionCount) or 5), 1, 20)
local pattern = config.fakePositionPattern or "Scatter"
local distribution = config.fakePositionDistribution or "Random"
local axis = config.fakePositionAxis or "None"
angle = (angle + dt * speed * 0.6) % (math.pi * 2)
linearT = (linearT + dt * speed * 0.3) % 1
for _ = 1, count do
local effectiveRadius = config.fakePositionRandomRadius and math.random() * radius or radius
if config.fakePositionReverse then effectiveRadius = -effectiveRadius end
local ox, oy, oz = 0, height, 0
if pattern == "Circle" or pattern == "Orbit" then
ox, oz = math.cos(angle) * effectiveRadius, math.sin(angle) * effectiveRadius
elseif pattern == "Linear" then
ox, oz = (linearT - 0.5) * 2 * effectiveRadius, (linearT - 0.5) * 2 * effectiveRadius
elseif pattern == "Spiral" then
local r = math.abs(effectiveRadius) * linearT
ox, oz, oy = math.cos(angle * 3) * r, math.sin(angle * 3) * r, height + (linearT - 0.5) * 100
elseif pattern == "Pendulum" then
ox, oy = math.sin(angle) * effectiveRadius, height + math.abs(math.sin(angle)) * 50
elseif pattern == "Zigzag" then
ox, oz = (math.floor(linearT * 8) % 2 == 0 and linearT - 0.5 or 0.5 - linearT) * 2 * effectiveRadius, (linearT - 0.5) * 2 * effectiveRadius
else
ox, oz = (math.random() * 2 - 1) * math.abs(effectiveRadius), (math.random() * 2 - 1) * math.abs(effectiveRadius)
if pattern == "Scatter" or pattern == "Random" then oy = height + (math.random() - 0.5) * 100 end
end
if distribution == "Weighted" then ox, oz = ox * 0.6, oz * 0.6 end
if distribution == "Clustered" then
local a = math.floor(math.random() * 8) * math.pi * 0.25
ox, oz = math.cos(a) * math.abs(effectiveRadius), math.sin(a) * math.abs(effectiveRadius)
end
if axis == "X" then oz, oy = 0, height elseif axis == "Y" then ox, oz = 0, 0 elseif axis == "Z" then ox, oy = 0, height elseif axis == "XZ" then oy = height end
pcall(setPosition, root, realCFrame.Position + Vector3.new(ox, oy, oz))
end
end))
importedFeatureConnections.fakePositionRender = track(runService.RenderStepped:Connect(function()
local root = importedRoot()
if config.fakePosition and root and realCFrame then pcall(function() root.CFrame = realCFrame end) end
end))
end
app.stopFakePosition = function()
config.fakePosition = false
importedDisconnect("fakePosition")
importedDisconnect("fakePositionRender")
local root = importedRoot()
if root and importedFakeRealCFrame then pcall(function() root.CFrame = importedFakeRealCFrame end) end
importedFakeRealCFrame = nil
clearPositionDesync()
end
app.startDesync = function()
importedDisconnect("desync")
config.desync = true
local pulseClock, burstClock, stutterClock, stutterAnchored = 0, 0, 0, false
importedDesyncOriginalAnchored = nil
importedFeatureConnections.desync = track(runService.Heartbeat:Connect(function(dt)
if not config.desync then return end
local root = importedRoot()
if not root then return end
local mode = config.desyncMode or "Velocity Spin"
local intensity = math.clamp(tonumber(config.desyncOffsetAmount) or 40, 1, 5000)
local speed = math.clamp(tonumber(config.desyncSpeed) or 10, 1, 1000)
local angle = math.rad(tonumber(config.desyncAngle) or 90)
local jitter = math.clamp(tonumber(config.desyncJitter) or 20, 0, 360)
pulseClock = pulseClock + dt
if pulseClock >= math.max(0.005, tonumber(config.desyncPulseDelay) or 0.03) then
pulseClock = 0
local t, v = tick(), Vector3.zero
if mode == "Velocity Spin" then
local a = t * speed * 3 + angle
v = Vector3.new(math.sin(a) * intensity * 40, math.sin(a * 1.7) * intensity * 14, math.cos(a) * intensity * 40)
elseif mode == "Orbit" then
local a, r = t * speed * 6, math.max(tonumber(config.desyncOrbitRadius) or 500, 1)
v = Vector3.new(math.cos(a) * r, math.sin(a * 1.3) * r * 0.2, math.sin(a) * r)
elseif mode == "Random Walk" or mode == "Chaos" then
local scale = mode == "Chaos" and 120 or 60
v = Vector3.new((math.random() - 0.5) * 2 * intensity * scale, (math.random() - 0.5) * intensity * scale, (math.random() - 0.5) * 2 * intensity * scale)
elseif mode == "Axis Lock X" then v = Vector3.new(intensity * 80 * (config.desyncFlip and -1 or 1), 0, 0)
elseif mode == "Axis Lock Y" then v = Vector3.new(0, intensity * 80, 0)
elseif mode == "Axis Lock Z" then v = Vector3.new(0, 0, intensity * 80 * (config.desyncFlip and -1 or 1))
elseif mode == "Pulse" then
local pulse = math.abs(math.sin(t * speed * 3))
v = Vector3.new((math.random() - 0.5) * intensity * 120 * pulse, 0, (math.random() - 0.5) * intensity * 120 * pulse)
elseif mode == "Spiral" then
local a = t * speed * 4
local r = intensity * 40 * ((t * speed * 0.2) % 1)
v = Vector3.new(math.cos(a) * r, r * 0.4, math.sin(a) * r)
elseif mode == "Sine Wave" then
local a = t * speed * 4
v = Vector3.new(math.sin(a) * intensity * 40, math.cos(a * 1.3) * intensity * 40, math.sin(a * 0.7) * intensity * 40)
elseif mode == "Mirror" then
local closest, closestDistance = nil, math.huge
for _, other in ipairs(players:GetPlayers()) do
if importedAliveTarget(other) then
local targetRoot = app.getHumanoidRootPart(other)
local d = (targetRoot.Position - root.Position).Magnitude
if d < closestDistance then closest, closestDistance = targetRoot, d end
end
end
if closest then v = -closest.AssemblyLinearVelocity end
elseif mode == "Teleport Pulse" then
local off = intensity * 50
pcall(function() root.CFrame = root.CFrame + Vector3.new((math.random() < 0.5 and -1 or 1) * off, 0, (math.random() < 0.5 and -1 or 1) * off) end)
end
if jitter > 0 then v = v + Vector3.new((math.random() - 0.5) * jitter * 10, (math.random() - 0.5) * jitter * 5, (math.random() - 0.5) * jitter * 10) end
pcall(function() root.AssemblyLinearVelocity = Vector3.new(v.X, root.AssemblyLinearVelocity.Y + v.Y, v.Z) end)
task.delay(0.05, function() if config.desync and root.Parent then pcall(function() root.AssemblyLinearVelocity = Vector3.zero end) end end)
end
if config.desyncBurstEnabled then
burstClock = burstClock + dt
if burstClock >= 0.025 then
burstClock = 0
local d = Vector3.new(math.random() - 0.5, 0, math.random() - 0.5)
if d.Magnitude > 0 then d = d.Unit end
local power = tonumber(config.desyncBurstPower) or 1500
pcall(function() root.AssemblyLinearVelocity = Vector3.new(d.X * power, root.AssemblyLinearVelocity.Y, d.Z * power) end)
end
end
if config.desyncAnchorStutter then
if importedDesyncOriginalAnchored == nil then importedDesyncOriginalAnchored = root.Anchored end
stutterClock = stutterClock + dt
if stutterClock >= math.max(0.01, tonumber(config.desyncStutterDelay) or 0.08) then
stutterClock = 0
stutterAnchored = not stutterAnchored
pcall(function() root.Anchored = stutterAnchored end)
end
elseif importedDesyncOriginalAnchored ~= nil then
pcall(function() root.Anchored = importedDesyncOriginalAnchored end)
importedDesyncOriginalAnchored, stutterAnchored = nil, false
end
end))
end
app.stopDesync = function()
config.desync = false
importedDisconnect("desync")
local root = importedRoot()
if root then
pcall(function() root.AssemblyLinearVelocity = Vector3.zero end)
if importedDesyncOriginalAnchored ~= nil then
pcall(function() root.Anchored = importedDesyncOriginalAnchored end)
end
end
importedDesyncOriginalAnchored = nil
clearPositionDesync()
end
app.startAutoDodge = function()
importedDisconnect("autoDodge")
config.autoDodge = true
importedFeatureConnections.autoDodge = track(runService.Heartbeat:Connect(function()
if not config.autoDodge then return end
local root = importedRoot()
if not root then return end
local closest, closestDistance = nil, math.clamp(tonumber(config.autoDodgeRadius) or 10, 1, 500)
for _, other in ipairs(players:GetPlayers()) do
if importedAliveTarget(other) then
local targetRoot = app.getHumanoidRootPart(other)
local distance = (root.Position - targetRoot.Position).Magnitude
if distance < closestDistance then closest, closestDistance = targetRoot, distance end
end
end
if closest then
local delta = root.Position - closest.Position
local direction = delta.Magnitude > 0.001 and delta.Unit or Vector3.new(1, 0, 0)
pcall(function() root.AssemblyLinearVelocity = Vector3.new(direction.X * 60, root.AssemblyLinearVelocity.Y, direction.Z * 60) end)
end
end))
end
app.stopAutoDodge = function()
config.autoDodge = false
importedDisconnect("autoDodge")
end
app.startAutoBlock = function()
importedDisconnect("autoBlock")
config.autoBlock = true
importedFeatureConnections.autoBlock = track(runService.Heartbeat:Connect(function()
if not config.autoBlock then return end
local root = importedRoot()
if not root then return end
local inRange = false
local range = math.clamp(tonumber(config.autoBlockRange) or 15, 1, 100)
for _, other in ipairs(players:GetPlayers()) do
if importedAliveTarget(other) then
local targetRoot = app.getHumanoidRootPart(other)
if (root.Position - targetRoot.Position).Magnitude <= range then inRange = true break end
end
end
if inRange then
local tool = player.Character and player.Character:FindFirstChildOfClass("Tool")
if tool and VirtualUser and workspace.CurrentCamera then
pcall(function()
VirtualUser:Button2Down(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
task.delay(0.05, function()
pcall(function()
if VirtualUser and workspace.CurrentCamera then VirtualUser:Button2Up(Vector2.new(0, 0), workspace.CurrentCamera.CFrame) end
end)
end)
end)
end
end
end))
end
app.stopAutoBlock = function()
config.autoBlock = false
importedDisconnect("autoBlock")
end
app.startAutoHealth = function()
importedDisconnect("autoHealth")
config.autoHealth = true
local function bind(character)
importedDisconnect("autoHealth")
local humanoid = character and character:FindFirstChildOfClass("Humanoid")
if not humanoid then return end
importedFeatureConnections.autoHealth = track(humanoid.HealthChanged:Connect(function(health)
if config.autoHealth and health > 0 and health <= (tonumber(config.autoHealthThreshold) or 20) then
local root = importedRoot()
if root then
if importedAutoHealthOriginalDestroyHeight == nil then
importedAutoHealthOriginalDestroyHeight = workspace.FallenPartsDestroyHeight
end
pcall(function() workspace.FallenPartsDestroyHeight = -math.huge end)
local characterModel = player.Character
if characterModel then
for _, part in ipairs(characterModel:GetDescendants()) do
if part:IsA("BasePart") then pcall(function() part.CanCollide = false end) end
end
end
local destination = root.Position - Vector3.new(0, 15, 0)
pcall(function() root.CFrame = CFrame.new(destination) end)
end
end
end))
end
if player.Character then bind(player.Character) end
importedFeatureConnections.autoHealthCharacter = track(player.CharacterAdded:Connect(bind))
end
app.stopAutoHealth = function()
config.autoHealth = false
importedDisconnect("autoHealth")
importedDisconnect("autoHealthCharacter")
if importedAutoHealthOriginalDestroyHeight ~= nil then
pcall(function() workspace.FallenPartsDestroyHeight = importedAutoHealthOriginalDestroyHeight end)
importedAutoHealthOriginalDestroyHeight = nil
end
end
local targetStrafeAngle = 0
app.startTargetStrafe = function()
importedDisconnect("targetStrafe")
config.targetStrafe = true
importedFeatureConnections.targetStrafe = track(runService.Heartbeat:Connect(function(dt)
if not config.targetStrafe then return end
local root = importedRoot()
if not root then return end
local target, bestDistance = nil, math.clamp(tonumber(config.targetStrafeRadius) or 999999, 1, 1000000)
for _, other in ipairs(players:GetPlayers()) do
if importedAliveTarget(other) then
local targetRoot = app.getHumanoidRootPart(other)
local distance = (root.Position - targetRoot.Position).Magnitude
if distance < bestDistance then target, bestDistance = other, distance end
end
end
if not target then return end
local targetRoot = app.getHumanoidRootPart(target)
if not targetRoot then return end
targetStrafeAngle = (targetStrafeAngle + dt * math.clamp(tonumber(config.targetStrafeAggression) or 3, 1, 5) * 2) % (math.pi * 2)
local method = config.targetStrafeMethod or "Adaptive"
local targetPosition = targetRoot.Position
if method == "Predictive" or method == "Aggressive" then
local lead = method == "Aggressive" and 1.5 or 1
targetPosition = targetPosition + targetRoot.AssemblyLinearVelocity * lead
elseif method == "Interpolated" then
targetPosition = targetPosition + targetRoot.AssemblyLinearVelocity * 0.5
end
local distance = math.clamp(tonumber(config.targetStrafeDistance) or 5, 1, 30)
local destination = targetPosition + Vector3.new(math.cos(targetStrafeAngle) * distance, 0, math.sin(targetStrafeAngle) * distance)
pcall(function() root.CFrame = CFrame.lookAt(destination, targetPosition) end)
end))
end
app.stopTargetStrafe = function()
config.targetStrafe = false
importedDisconnect("targetStrafe")
end
if config.fakePosition then app.startFakePosition() end
if config.desync then app.startDesync() end
if config.autoDodge then app.startAutoDodge() end
if config.autoBlock then app.startAutoBlock() end
if config.autoHealth then app.startAutoHealth() end
if config.targetStrafe then app.startTargetStrafe() end
ui.boxFakePosition = tabs.character:AddLeftGroupbox("fake position")
ui.boxFakePosition:AddToggle("fpEn", { Text = "fake position", Default = config.fakePosition == true }):OnChanged(function(v)
config.fakePosition = v
if v then app.callFeature("startFakePosition") else app.callFeature("stopFakePosition") end
end)
ui.boxFakePosition:AddDropdown("fpPattern", { Text = "pattern", Default = config.fakePositionPattern or "Scatter", Values = { "Scatter", "Linear", "Circle", "Random", "Spiral", "Pendulum", "Zigzag", "Orbit" } }):OnChanged(function(v)
config.fakePositionPattern = v
end)
ui.boxFakePosition:AddSlider("fpSpeed", { Text = "speed", Default = config.fakePositionSpeed or 30, Min = 1, Max = 120, Rounding = 0 }):OnChanged(function(v)
config.fakePositionSpeed = v
end)
ui.boxFakePosition:AddSlider("fpRadius", { Text = "radius", Default = config.fakePositionRadius or 500, Min = 1, Max = 5000, Rounding = 0 }):OnChanged(function(v)
config.fakePositionRadius = v
end)
ui.boxFakePosition:AddSlider("fpCount", { Text = "count", Default = config.fakePositionCount or 5, Min = 1, Max = 20, Rounding = 0 }):OnChanged(function(v)
config.fakePositionCount = v
end)
ui.boxFalsePosition = tabs.character:AddLeftGroupbox("false position")
ui.boxFalsePosition:AddToggle("falsePosEn", { Text = "false position", Default = false }):OnChanged(function(v)
config.falsePosition = v
if v then app.callFeature("startFalsePosition") else app.callFeature("stopFalsePosition") end
end)
ui.boxDesync = tabs.character:AddRightGroupbox("desync")
ui.boxDesync:AddToggle("desyncEn", { Text = "desync", Default = false }):OnChanged(function(v)
config.desync = v
if v then app.callFeature("startDesync") else app.callFeature("stopDesync") end
end)
ui.boxDesync:AddDropdown("desyncMode", {
Text = "desync mode",
Default = config.desyncMode or "Velocity Spin",
Values = { "Velocity Spin", "Orbit", "Random Walk", "Axis Lock X", "Axis Lock Y", "Axis Lock Z", "Pulse", "Spiral", "Sine Wave", "Mirror", "Chaos", "Teleport Pulse" },
}):OnChanged(function(v)
config.desyncMode = v
end)
ui.boxDesync:AddSlider("desyncIntensity", { Text = "intensity", Default = config.desyncOffsetAmount or 40, Min = 1, Max = 200, Rounding = 0 }):OnChanged(function(v)
config.desyncOffsetAmount = v
end)
ui.boxDesync:AddSlider("desyncSpeed", { Text = "speed", Default = config.desyncSpeed or 10, Min = 1, Max = 100, Rounding = 0 }):OnChanged(function(v)
config.desyncSpeed = v
end)
ui.boxDesync:AddSlider("desyncJitter", { Text = "jitter", Default = config.desyncJitter or 20, Min = 0, Max = 360, Rounding = 0 }):OnChanged(function(v)
config.desyncJitter = v
end)
ui.boxDesync:AddToggle("desyncBurstEn", { Text = "burst desync", Default = config.desyncBurstEnabled == true }):OnChanged(function(v)
config.desyncBurstEnabled = v == true
end)
ui.boxDesync:AddToggle("desyncStutterEn", { Text = "anchor stutter", Default = config.desyncAnchorStutter == true }):OnChanged(function(v)
config.desyncAnchorStutter = v == true
end)
ui.boxModeratorDetector = tabs.settings:AddLeftGroupbox("moderator detector")
ui.boxModeratorDetector:AddToggle("moderatorDetectorEn", { Text = "moderator detector", Default = config.moderatorDetector == true }):OnChanged(function(v)
app.setModeratorDetector(v)
end)
xpcall(function()
local spf = { dead = false, tracked = setmetatable({}, { __mode = "k" }), regionConnections = {} }
local regionTarget = "discord.gg/BvGcexm5GV"
local function disconnectAll(list)
for _, c in list do
disconnect(c)
end
end
local function trackRegionLabel(Label)
if spf.tracked[Label] then
return
end
spf.tracked[Label] = true
Label.Text = (tostring(regionTarget):lower())
spf.regionConnections[#spf.regionConnections + 1] = track(Label:GetPropertyChangedSignal("Text"):Connect(function()
if Label.Text ~= regionTarget then
Label.Text = (tostring(regionTarget):lower())
end
end))
end
local function checkRegionInstance(inst)
if inst.Name == "Title" and inst:IsA("TextLabel") and inst.Parent and inst.Parent.Name == "ServerRegion" then
trackRegionLabel(inst)
end
end
app.stopProfileSpoof = function()
spf.dead = true
disconnectAll(spf.regionConnections)
spf.regionConnections = {}
spf.tracked = setmetatable({}, { __mode = "k" })
end
task.spawn(function()
local gui = player:WaitForChild("PlayerGui", 30)
if not gui or spf.dead then
return
end
local descendants = gui:GetDescendants()
for index, inst in descendants do
pcall(checkRegionInstance, inst)
if index % 150 == 0 then
task.wait()
if spf.dead or not gui.Parent then
return
end
end
end
spf.regionConnections[#spf.regionConnections + 1] = track(gui.DescendantAdded:Connect(function(inst)
if not spf.dead then
pcall(checkRegionInstance, inst)
end
end))
end)
end, function(e)
warn("region spoof: " .. tostring(e))
end)
ui.boxKeybinds = tabs.settings:AddLeftGroupbox("keybinds")
ui.menuGroup = tabs.settings:AddLeftGroupbox("menu")
ui.menuGroup:AddToggle("KeybindMenuOpen", {
Text = "open keybind menu",
Default = false,
Callback = function(secondaryValue)
if library.KeybindFrame then
library.KeybindFrame.Visible = secondaryValue
end
end,
})
ui.menuGroup:AddDivider()
ui.menuGroup:AddLabel("menu bind"):AddKeyPicker("MenuKeybind", { Default = "RightShift", NoUI = true, Text = "menu keybind" })
ui.menuGroup:AddButton("unload", function() app.unloadAll() end)
ui.boxBowDaggerBypass = tabs.combat:AddLeftGroupbox("bow/dagger bypass")
ui.bowDaggerBypassToggle = ui.boxBowDaggerBypass:AddToggle("bowDaggerBypassEn", { Text = "bow/dagger bypass", Default = false })
ui.bowDaggerBypassInfiniteRange = ui.boxBowDaggerBypass:AddToggle("bowDaggerBypassInfiniteRangeEn", { Text = "infinite range", Default = true })
ui.bowDaggerBypassNoGravity = ui.boxBowDaggerBypass:AddToggle("bowDaggerBypassNoGravityEn", { Text = "no gravity", Default = true })
ui.bowDaggerBypassTeleport = ui.boxBowDaggerBypass:AddToggle("bowDaggerBypassTeleportEn", { Text = "teleport projectiles", Default = true })
ui.bowDaggerBypassRapidFire = ui.boxBowDaggerBypass:AddToggle("bowDaggerBypassRapidFireEn", { Text = "rapid fire", Default = true })
ui.bowDaggerBypassIgnoreWalls = ui.boxBowDaggerBypass:AddToggle("bowDaggerBypassIgnoreWallsEn", { Text = "ignore walls", Default = true })
ui.bowDaggerBypassHeatSeeking = ui.boxBowDaggerBypass:AddToggle("bowDaggerBypassHeatSeekingEn", { Text = "heat seeking", Default = false })
ui.bowDaggerBypassInstantKill = ui.boxBowDaggerBypass:AddToggle("bowDaggerBypassInstantKillEn", { Text = "instant kill", Default = true })
ui.bowDaggerBypassDamageMult = ui.boxBowDaggerBypass:AddSlider("bowDaggerBypassDamageMultSl", {
Text = "damage multiplier",
Default = 100,
Min = 1,
Max = 1000,
Rounding = 0,
})
ui.bowDaggerBypassRadius = ui.boxBowDaggerBypass:AddSlider("bowDaggerBypassRadiusSl", {
Text = "teleport radius",
Default = 5000,
Min = 100,
Max = 50000,
Rounding = 0,
})
ui.bowDaggerBypassInfiniteRange:OnChanged(function(value)
config.bowDaggerBypassInfiniteRange = value
end)
ui.bowDaggerBypassNoGravity:OnChanged(function(value)
config.bowDaggerBypassNoGravity = value
end)
ui.bowDaggerBypassTeleport:OnChanged(function(value)
config.bowDaggerBypassTeleportProjectiles = value
end)
ui.bowDaggerBypassRapidFire:OnChanged(function(value)
config.bowDaggerBypassRapidFire = value
end)
ui.bowDaggerBypassIgnoreWalls:OnChanged(function(value)
config.bowDaggerBypassIgnoreWalls = value
end)
ui.bowDaggerBypassHeatSeeking:OnChanged(function(value)
config.bowDaggerBypassHeatSeeking = value
end)
ui.bowDaggerBypassInstantKill:OnChanged(function(value)
config.bowDaggerBypassInstantKill = value
end)
ui.bowDaggerBypassDamageMult:OnChanged(function(value)
config.bowDaggerBypassDamageMult = value
end)
ui.bowDaggerBypassRadius:OnChanged(function(value)
config.bowDaggerBypassRadius = value
end)
ui.bowDaggerBypassToggle:OnChanged(function(value)
if value then
app.callFeature("startBowDaggerBypass")
else
app.callFeature("stopBowDaggerBypass")
end
end)
ui.boxSlingshotBypass = tabs.combat:AddRightGroupbox("slingshot bypass")
ui.slingshotBypassToggle = ui.boxSlingshotBypass:AddToggle("slingshotBypassEn", { Text = "slingshot bypass", Default = false })
ui.slingshotBypassRange = ui.boxSlingshotBypass:AddSlider("slingshotBypassRange", {
Text = "manipulation range",
Default = 9e25,
Min = 100,
Max = 9e25,
Rounding = 0,
})
ui.slingshotBypassChance = ui.boxSlingshotBypass:AddSlider("slingshotBypassChance", {
Text = "chance",
Default = 100,
Min = 1,
Max = 100,
Rounding = 0,
Suffix = "%",
})
ui.slingshotBypassSpeed = ui.boxSlingshotBypass:AddSlider("slingshotBypassSpeed", {
Text = "send speed",
Default = 299792458,
Min = 1,
Max = 299792458,
Rounding = 0,
})
ui.slingshotBypassRange:OnChanged(function(value)
config.slingshotBypassManipRange = value
end)
ui.slingshotBypassChance:OnChanged(function(value)
config.slingshotBypassChance = value
end)
ui.slingshotBypassSpeed:OnChanged(function(value)
config.slingshotBypassSendSpeed = value
end)
ui.slingshotBypassToggle:OnChanged(function(value)
config.slingshotBypass = value
if value then
app.callFeature("startSlingshotBypass")
else
app.callFeature("stopSlingshotBypass")
end
end)
library.ToggleKeybind = (library.Options or {}).MenuKeybind
themeManager:SetLibrary(library)
saveManager:SetLibrary(library)
saveManager:IgnoreThemeSettings()
do
local ignoreList = {}
for ignoredId in app.uiIgnored or {} do
ignoreList[#ignoreList + 1] = ignoredId
end
saveManager:SetIgnoreIndexes(ignoreList)
end
themeManager:SetFolder("astral lua/themes")
saveManager:SetFolder("astral lua/configs")
local themeApplyOk, themeApplyError = pcall(themeManager.ApplyToTab, themeManager, tabs.settings._raw)
if not themeApplyOk then
warn("[astral] theme manager failed: " .. tostring(themeApplyError))
end
local saveManagerRightTab = {
AddLeftGroupbox = function(_, title)
return tabs.settings._raw:AddRightGroupbox(title)
end,
AddRightGroupbox = function(_, title)
return tabs.settings._raw:AddRightGroupbox(title)
end,
}
local configSectionOk, configSectionError = pcall(function()
saveManager:BuildConfigSection(saveManagerRightTab)
end)
if not configSectionOk then
warn("[astral] Configuration Manager UI failed: " .. tostring(configSectionError))
pcall(function()
saveManager:BuildConfigSection(tabs.settings._raw)
end)
end
app.originalLoadConfig = saveManager.Load
local saveManagerLoadGeneration = 0
saveManager.Load = function(self2, ...)
local callSucceeded, err = app.originalLoadConfig(self2, ...)
saveManagerLoadGeneration = saveManagerLoadGeneration + 1
local generation = saveManagerLoadGeneration
task.defer(function()
if generation ~= saveManagerLoadGeneration then
return
end
app.normalizeVoidConfig()
app.voidspamReconcile(true)
for index = 1, #featureRegistry do
local state = featureRegistry[index]
local handler = env[config[state[1]] and state[2] or state[3]]
if handler then
pcall(handler)
end
end
if config.slingshotBypass then
app.callFeature("startSlingshotBypass")
else
app.callFeature("stopSlingshotBypass")
end
if config.bowDaggerBypass then
app.callFeature("startBowDaggerBypass")
else
app.callFeature("stopBowDaggerBypass")
end
end)
return callSucceeded, err
end
track(player.CharacterAdded:Connect(function()
task.wait(0.3)
if app.loadGeneration ~= app.internalastralGeneration then
return
end
app.clearTeleportConstraint()
teleportationTargetCache = nil
targetCacheMode = nil
teleportationTargetRootPart = nil
teleportationTargetHead = nil
teleportationState.reset()
app.voidResetCharacterState()
app.voidspamReconcile(true)
end))
local baitOk, baitErr = pcall(function()
local state = app.evasionState
local BaitPulse = app.crimsonBaitPulse
if not state or not BaitPulse then
return
end
ui.boxBaitPulse = tabs.combat:AddRightGroupbox("Bait Pulse")
ui.baitPulseToggle = ui.boxBaitPulse:AddToggle("BaitPulse", { Text = "Bait Pulse", Default = false })
ui.baitPulseToggle:OnChanged(function(b)
state.baitPulseEnabled = b == true
if b then
BaitPulse.start()
else
BaitPulse.stop()
end
end)
local function addBaitSlider(text, id, min, max, default, rounding, key)
local control = ui.boxBaitPulse:AddSlider(id, { Text = text, Min = min, Max = max, Default = default, Rounding = rounding })
control:OnChanged(function(v)
state[key] = v
end)
end
ui.baitPulseMode = ui.boxBaitPulse:AddDropdown("BaitPulseMode", {
Text = "Bait Mode",
Values = { "Classic", "Rapid", "Chaos", "Layered", "Ambush" },
Default = "Classic",
})
ui.baitPulseMode:OnChanged(function(v)
if v then
state.baitPulseMode = v
end
end)
addBaitSlider("Rate (pulses/s)", "BaitPulseRate", 0.25, 12, 2, 2, "baitPulseRate")
addBaitSlider("Hold Duration (ms)", "BaitPulseHeldMs", 50, 1000, 300, 0, "baitPulseHeldMs")
addBaitSlider("Hold Jitter %", "BaitPulseJitter", 0, 1, 0.25, 2, "baitPulseJitter")
addBaitSlider("Burst Cap", "BaitPulseBurstCap", 1, 12, 6, 0, "baitPulseBurstCap")
addBaitSlider("Arm Frames", "BaitPulseArmFrames", 1, 60, 12, 0, "baitPulseArmFramesCfg")
addBaitSlider("Proximity Gate", "BaitPulseProxGate", 0, 200, 0, 0, "baitPulseProximityGate")
addBaitSlider("Min Part Distance", "BaitPulseMinPartDist", 0, 5000, 0, 0, "baitPulseMinPartDist")
ui.boxBaitPulse:AddButton("Force Pulse Now", function() BaitPulse.force() end)
ui.boxBaitPulse:AddButton("Reset Bait Counters", function() BaitPulse.resetCounters() end)
ui.baitCounterLabel = ui.boxBaitPulse:AddLabel("Pulses: 0  |  Held: 0  |  Refused: 0  |  Ring: 0")
end)
if not baitOk then
warn("[astral] bait pulse failed: " .. tostring(baitErr))
end
pcall(saveManager.LoadAutoloadConfig, saveManager)
uiStage = "finishing UI setup"
uiReady = true
end, function(message)
local errorText = tostring(message)
if debug and type(debug.traceback) == "function" then
local tracebackOk, traceback = pcall(debug.traceback, errorText, 2)
if tracebackOk and type(traceback) == "string" then
errorText = traceback
end
end
return "UI stage: " .. tostring(uiStage) .. "\nError: " .. errorText
end)
if app.loadGeneration == app.internalastralGeneration then
app.astralLoading = false
app.astralLoaded = uiOk and uiReady
if not uiOk then
warn("[astral] UI initialization failed: " .. tostring(uiError))
pcall(app.notify, "astral UI initialization failed", tostring(uiError), 7.5)
end
end
local armGeneration = app.loadGeneration
task.delay(2, function()
if app.loadGeneration == armGeneration and app.internalastralGeneration == armGeneration then
app.sharedArmed = true
end
end)
end)
return true