-- SPDX-License-Identifier: MPL-2.0
local addon={}
for line in io.lines("KriegerRP.toc") do
    local path=line:gsub("\\","/")
    if path:match("^locales/.*%.lua$") then assert(loadfile(path))("KriegerRP",addon) end
end
local keys={"BATTLE_STANCE","DEFENSIVE_STANCE","BERSERKER_STANCE","SHIELD_WALL","BATTLE_SHOUT"}
local expanded={"BATTLE_STANCE","DEFENSIVE_STANCE","BERSERKER_STANCE","BATTLE_SHOUT","DEMORALIZING_SHOUT","CHALLENGING_SHOUT","INTIMIDATING_SHOUT","SHIELD_WALL","SHIELD_BLOCK","SHIELD_BASH","SHIELD_SLAM","LAST_STAND","RECKLESSNESS","BERSERKER_RAGE","WHIRLWIND","CLEAVE","SLAM","TACTICAL_MASTERY","ARMOR_CHECK","WEAPON_DRILL","FORMATION","BATTLEFIELD_AID","BANNER_OATH","AFTER_BATTLE"}
local function count(t) local n=0 for _ in pairs(t) do n=n+1 end return n end
local function valid(s)
    assert(type(s)=="string" and #s>0 and #s<=255 and not s:find("[%c|]"),s)
    assert((s:sub(1,1)=="*")==(s:sub(-1)=="*"),s)
    assert(not s:find("%%"),s)
end
local function pair(p)
    assert(type(p)=="table" and #p>=2)
    valid(p[#p-1]);valid(p[#p])
    assert(p[#p-1]:sub(1,1)~="*" and p[#p]:sub(1,1)=="*")
end
for _,lang in ipairs({"deDE","enUS","frFR"}) do
    local d=addon.localeData[lang]
    assert(count(d.texts)==49 and count(d.racial)==10 and count(d.ambient)==11)
    local seen={}
    for race,p in pairs(d.racial) do
        assert(count(p)==43,race)
        for _,key in ipairs(keys) do
            local pool=p[key]
            assert(#pool==4,race.."/"..key)
            for i,s in ipairs(pool) do
                valid(s)
                assert((s:sub(1,1)=="*")==(i%2==0),s)
                assert(not seen[s],race.."/"..key)
                seen[s]=true
            end
        end
    end
    for _,key in ipairs(expanded) do pair(d.texts[key].gruppe) end
    for _,p in pairs(d.ambient) do pair(p) end
end
print("KriegerRP: 49 general actions, 430 racial pools, 50 rewritten pools and 11 ambient profiles per language")
