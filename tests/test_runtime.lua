-- SPDX-License-Identifier: MPL-2.0
-- Source-only KriegerRP regression harness (Lua 5.1 or 5.4).
-- Run from addons/KriegerRP: lua tests/test_runtime.lua
local root = (arg and arg[0] or "tests/test_runtime.lua"):gsub("\\", "/")
root = root:match("^(.*)tests/test_runtime%.lua$") or "./"
local state = { class="WARRIOR", race="Dwarf", target="Trainingspuppe",
    hostile=true, now=100, sent={}, messages={}, timers={} }
local env = {assert=assert, error=error, ipairs=ipairs, pairs=pairs, select=select,
    tostring=tostring, tonumber=tonumber, type=type, next=next, string=string,
    table=table, math={}, print=function(m) state.messages[#state.messages+1]=m end}
for k,v in pairs(math) do env.math[k] = v end
env.math.random = function(limit) return 1 end
env._G = env
env.SlashCmdList = {}
env.UnitClass = function() return "Warrior", state.class end
env.UnitRace = function() return "Dwarf", state.race end
env.UnitExists = function(unit) return unit=="target" and state.target~=nil end
env.UnitCanAttack = function() return state.hostile end
env.UnitIsUnit = function(a,b) return a=="target" and b=="player" and state.target=="Bromli" end
env.UnitName = function(unit) return unit=="player" and "Bromli" or state.target end
env.GetTime = function() return state.now end
env.IsInGroup = function() return false end
env.UnitAffectingCombat = function() return false end
env.C_Timer = {After=function(seconds, callback)
    state.timers[#state.timers + 1] = {seconds=seconds, callback=callback}
end}
env.IsInRaid = function() return false end
env.C_ChatInfo = {SendChatMessage=function(line, channel, languageID)
    state.sent[#state.sent+1] = {line=line, channel=channel, languageID=languageID}
end}
env.CreateFrame = function()
    local obj={events={}, scripts={}}
    function obj:RegisterEvent(name) self.events[name]=true end
    function obj:SetScript(name, callback) self.scripts[name]=callback end
    state.frame=obj
    return obj
end

local function loadInEnv(filename)
    local chunk, why
    if setfenv then
        chunk, why=loadfile(root..filename)
        assert(chunk, why)
        setfenv(chunk, env)
    else
        chunk, why=loadfile(root..filename, "t", env)
        assert(chunk, why)
    end
    return chunk
end
local addon={}
local toc=assert(io.open(root.."KriegerRP.toc","r"))
for line in toc:lines() do
    line=line:match("^%s*(.-)%s*$")
    if line~="" and line:sub(1,1)~="#" then
        loadInEnv(line:gsub("\\","/"))("KriegerRP",addon)
    end
end
toc:close()
assert(type(env.SlashCmdList.KRIEGERRP)=="function", "slash handler missing")
state.frame.scripts.OnEvent(state.frame, "PLAYER_LOGIN")
assert(addon.ready and addon.db and addon.db.outputLanguage=="deDE")
assert(addon.db.textChance==30)
assert(addon.db.cooldown==20)
assert(addon.db.ambientChance==70)
assert(addon.db.ambientMinInterval==180 and addon.db.ambientMaxInterval==420)
assert(addon.db.ambientEnabled==true)
assert(type(addon.ResetAmbientTimer)=="function")
addon.db.racialTextChance=0
local prefix="|cffC79C6EKriegerRP:|r "
for _, case in ipairs({
    {"list invalid", "Benutzung: /krp list [racial|all]"},
    {"ambient chance 101", "Benutzung: /krp ambient chance 0-100"},
    {"ambient interval 420 180", "Benutzung: /krp ambient interval MIN MAX (30-7200s)"},
    {"ambient invalid", "/krp ambient [test|on|off|status|chance 0-100|combat on/off|interval MIN MAX]"},
    {"music chance 101", "Benutzung: /krp music chance 0-100"},
    {"music invalid", "Benutzung: /krp music on|off|status|chance 0-100"},
    {"language invalid", "Benutzung: /krp language deDE|enUS|frFR"},
    {"channel INVALID", "Ungueltiger Kanal."},
    {"chance 101", "Benutzung: /krp chance 0-100"},
    {"racial 101", "Benutzung: /krp racial 0-100"},
    {"invalid", "Unbekannter Faehigkeits-Schluessel: INVALID (/krp list)"},
}) do
    env.SlashCmdList.KRIEGERRP(case[1])
    assert(state.messages[#state.messages]==prefix.."|cffFF6060"..case[2].."|r")
end
addon.ready=false
env.SlashCmdList.KRIEGERRP("help")
assert(state.messages[#state.messages]==prefix.."|cffFF6060Noch nicht initialisiert.|r")
addon.ready=true
state.class="MAGE"
env.SlashCmdList.KRIEGERRP("ambient test")
assert(state.messages[#state.messages]==prefix.."|cffFFD166Ambient derzeit blockiert (Klasse, Kampf, Cooldown oder Textchance).|r")
state.class="WARRIOR"
env.SlashCmdList.KRIEGERRP("channel")
assert(state.messages[#state.messages]==prefix.."channel: SAY")

local function noEnemy(key)
    local line=assert(addon.BuildText(key), "missing "..key)
    assert(not line:find("Trainingspuppe",1,true), key.." leaked selected target")
end
for _,key in ipairs({"SHIELD_WALL","SHIELD_BLOCK","BATTLE_SHOUT",
    "THUNDER_CLAP","WHIRLWIND","LAST_STAND","RECKLESSNESS","RECKLESS_SWINGS","BLOODRAGE",
    "BATTLE_STANCE","DEFENSIVE_STANCE","BERSERKER_STANCE","PIERCING_HOWL","TACTICAL_MASTERY"}) do
    noEnemy(key)
end
local line=addon.BuildText("CHARGE")
assert(line:find("Trainingspuppe",1,true), "direct attack should name hostile target")
state.hostile=false
noEnemy("CHARGE")
noEnemy("SPEARING_STRIKE")
state.hostile=true
assert(addon.BuildText("SPEARING_STRIKE"):find("Trainingspuppe",1,true),
    "Spearing Strike should name a hostile target")
local required={"BATTLE_STANCE","DEFENSIVE_STANCE","BERSERKER_STANCE",
    "PIERCING_HOWL","SPEARING_STRIKE","TACTICAL_MASTERY","RECKLESS_SWINGS"}
for _, lang in ipairs({"deDE","enUS","frFR"}) do
    addon.db.outputLanguage=lang
    for _, key in ipairs(required) do
        assert(addon.localeData[lang].texts[key], lang .. " lacks " .. key)
        assert(addon.BuildText(key), lang .. " cannot build " .. key)
    end
end
addon.db.outputLanguage="deDE"
env.RPChatMod={GetChatLanguageID=function() return 6 end}
assert(addon.SendText("Vorwärts!"))
assert(state.sent[#state.sent].languageID==6, "shared language policy ignored")
assert(addon.SendText("*hebt den Schild.*"))
assert(state.sent[#state.sent].channel=="EMOTE")
assert(state.sent[#state.sent].line=="hebt den Schild.")
assert(state.sent[#state.sent].languageID==nil)
addon.db.textChance=0
assert(not addon.TryText("CHARGE"), "chance 0 should suppress text")
addon.db.textChance=100
state.class="MAGE"
assert(not addon.TryText("CHARGE"), "other classes should not speak warrior texts")
state.class="WARRIOR"
assert(addon.TryText("CHARGE"), "warrior text should be sent")
assert(#state.sent==3)
-- Timer callbacks must never send chat. They only set a pending flag.
addon.db.ambientChance=100
addon.db.cooldown=0
state.now=200 -- last actual send started the previous default 20s cooldown
addon.ResetAmbientTimer()
assert(#state.timers > 0)
local lastTimer=state.timers[#state.timers].callback
local before=#state.sent
lastTimer()
assert(#state.sent==before, "timer sent chat without a player action")
assert(addon.HasPendingAmbient(), "timer did not queue ambient")
assert(addon.TryText("SHIELD_BLOCK"), "queued ambient should flush on action")
assert(#state.sent==before+1 and not addon.HasPendingAmbient())
addon.ResetAmbientTimer()
state.timers[#state.timers].callback()
assert(addon.HasPendingAmbient())
addon.db.textChance=30
local originalRandom=env.math.random
local randomCalls=0
env.math.random=function()
    randomCalls=randomCalls+1
    return randomCalls==1 and 31 or 1
end
local pendingSent=#state.sent
assert(not addon.TryText("SHIELD_BLOCK"), "failed ambient chance must not reroll ability text")
assert(#state.sent==pendingSent and addon.HasPendingAmbient())
assert(randomCalls==1, "RP action should roll global text chance only once")
env.math.random=originalRandom
addon.db.textChance=0
local muted=#state.sent
assert(not addon.TryText("SHIELD_BLOCK"), "chance 0 must mute queued ambient and ability text")
assert(#state.sent==muted and not addon.HasPendingAmbient())
addon.db.textChance=100
-- Turning ambient off must invalidate stale timers and discard queued lines.
addon.ResetAmbientTimer()
local stale=state.timers[#state.timers].callback
addon.db.ambientEnabled=false
addon.ResetAmbientTimer()
local stopped=#state.sent
stale()
assert(#state.sent==stopped and not addon.HasPendingAmbient())
assert(addon.TryAmbient(nil,true), "manual ambient should work when automatic is off")
-- Rich list and diagnosis commands must be available.
env.SlashCmdList.KRIEGERRP("list racial")
env.SlashCmdList.KRIEGERRP("list all")
env.SlashCmdList.KRIEGERRP("status")
env.SlashCmdList.KRIEGERRP("debug")
env.SlashCmdList.KRIEGERRP("ambient interval 180 420")
assert(addon.db.ambientMinInterval==180 and addon.db.ambientMaxInterval==420)
env.SlashCmdList.KRIEGERRP("ambient on")
assert(addon.db.ambientEnabled)
env.SlashCmdList.KRIEGERRP("ambient off")
assert(not addon.db.ambientEnabled)
-- New MusicRP layer must remain off by default, persist settings and keep spell pools.
assert(addon.db.musicEnabled==false and addon.db.musicChance==15)
assert(type(addon.musicRPReferences)=="table")
local amount=0
for key, ref in pairs(addon.musicRPReferences) do
    amount=amount+1
    assert(type(ref.artist)=="string" and type(ref.song)=="string")
    for _, lang in ipairs({"deDE","enUS","frFR"}) do
        local pool=addon.musicRP[lang][key]
        assert(type(pool)=="table" and #pool>=2 and #pool%2==0)
        for i, line in ipairs(pool) do
            assert(#line<=255)
            if i%2==0 then assert(line:sub(1,1)=="*" and line:sub(-1)=="*") end
        end
    end
end
assert(amount==8)
env.SlashCmdList.KRIEGERRP("music on")
env.SlashCmdList.KRIEGERRP("music chance 100")
assert(addon.db.musicEnabled and addon.db.musicChance==100)
addon.db.outputLanguage="deDE"
local musicResult=addon.ChooseMusicText("CHARGE")
assert(musicResult==addon.musicRP.deDE.CHARGE[1] or musicResult==addon.musicRP.deDE.CHARGE[2])
assert(addon.BuildText("CHARGE")==musicResult, "BuildText did not select MusicRP")
local sentBeforeMusic=#state.sent
addon.db.textChance=0
assert(not addon.TryText("CHARGE"), "chance 0 must suppress MusicRP")
assert(#state.sent==sentBeforeMusic)
addon.db.textChance=100
addon.db.cooldown=20
assert(addon.TryText("CHARGE"), "MusicRP should use the normal chat pipeline")
assert(#state.sent==sentBeforeMusic+1 and state.sent[#state.sent].line==musicResult,
    "MusicRP text did not reach chat")
assert(not addon.TryText("CHARGE"), "cooldown must suppress MusicRP")
assert(#state.sent==sentBeforeMusic+1)
state.now=state.now+20
addon.db.cooldown=0
env.SlashCmdList.KRIEGERRP("music chance 999")
assert(addon.db.musicChance==100)
env.SlashCmdList.KRIEGERRP("music off")
assert(addon.ChooseMusicText("CHARGE")==nil)
assert(addon.BuildText("CHARGE"):find("Trainingspuppe",1,true),
    "disabling MusicRP should restore normal targeted text")

-- SavedVariables overrides must win over MusicRP and survive DB initialization.
local personal = {
    CHARGE = {ziel={"Treffer %s, 100%%!"}, gruppe={"Angriff bereit"}},
    SHIELD_WALL = {"%s", "*hebt den Schild.*"},
    PRIVATE_NOTE = {"Eigene Szene"},
}
addon.db.personalTexts = personal
addon.InitializeDatabase()
assert(addon.db.personalTexts == personal)
addon.db.musicEnabled, addon.db.musicChance = true, 100
addon.db.ambientEnabled = false
addon.ResetAmbientTimer()
addon.db.textChance, addon.db.cooldown = 100, 0
state.hostile = true
state.target = "Ziel%1"
for _, lang in ipairs({"deDE","enUS","frFR"}) do
    addon.db.outputLanguage = lang
    assert(addon.BuildText("CHARGE") == "Treffer Ziel%1, 100%!")
end
env.issecretvalue = function(value) return value == "SECRET" end
state.target = "SECRET"
assert(addon.BuildText("CHARGE") == "Angriff bereit")
state.target = "Trainingspuppe"
state.hostile = false
assert(addon.BuildText("CHARGE") == "Angriff bereit")
state.hostile = true
assert(addon.BuildText("SHIELD_WALL") == "*hebt den Schild.*")
env.SlashCmdList.KRIEGERRP("SHIELD_WALL")
assert(state.sent[#state.sent].channel == "EMOTE")
assert(state.sent[#state.sent].line == "hebt den Schild.")
env.SlashCmdList.KRIEGERRP("list")
assert(table.concat(state.messages,"\n"):find("PRIVATE_NOTE",1,true))
env.SlashCmdList.KRIEGERRP("PRIVATE_NOTE")
assert(state.sent[#state.sent].line == "Eigene Szene")
addon.db.personalTexts.CHARGE = {false,"","*","*broken","a|b","a\nb",string.rep("x",256),"%p"}
assert(addon.BuildText("CHARGE") == addon.ChooseMusicText("CHARGE"))
addon.db.personalTexts.CHARGE = {"%s"}
state.target = string.rep("x",256)
assert(addon.BuildText("CHARGE") == addon.ChooseMusicText("CHARGE"))
addon.db.personalTexts = "invalid"
addon.InitializeDatabase()
assert(type(addon.db.personalTexts) == "table")
assert(addon.db.personalTexts.PRIVATE_NOTE == nil)
print("KriegerRP runtime smoke checks passed.")
