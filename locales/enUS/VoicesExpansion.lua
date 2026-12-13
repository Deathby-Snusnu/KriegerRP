-- SPDX-License-Identifier: CC-BY-SA-4.0
-- Additive, original warrior spell and ambient voices; no event handlers.
local _, addon = ...
local root = addon.localeData.enUS
local function add(existing, texts)
    if type(existing) ~= "table" then return end
    for _, line in ipairs(texts) do
        local found = false
        for _, old in ipairs(existing) do if old == line then found = true; break end end
        if not found then existing[#existing + 1] = line end
    end
end
add(root.texts.TAUNT.gruppe, { "Over here! My companions have more important work to do.", "*strikes the shield rim and steps deliberately out of cover.*" })
add(root.texts.SHIELD_WALL.gruppe, { "This shield is not a promise for later. It stands now.", "*plants both boots and raises the shield like a wall.*" })
add(root.texts.CHARGE.gruppe, { "If the road is too long, I shorten it with a running start.", "*drops behind a shoulder and surges forward with purpose.*" })
add(root.texts.EXECUTE.gruppe, { "A battle ends not with words, but with a decision.", "*tightens the grip and gathers strength for a decisive strike.*" })
add(root.texts.BATTLE_SHOUT.gruppe, { "Breathe! Shields up! We all come home together!", "*raises a weapon and calls companions shoulder to shoulder.*" })
add(root.ambient.DWARF, { "My shield has more dents than I have excuses. And that's saying something.", "*checks the axe haft and shakes a skeptical beard.*" })
add(root.ambient.GNOME, { "My armor has a backup plan. And a backup plan for the backup plan.", "*tightens a helmet screw with a tiny screwdriver.*" })
add(root.ambient.ORC, { "A true victory brings our companions home standing.", "*sets the axe down and silently inspects the blade.*" })

-- Distinct stance, shield, morale and everyday scenes; preserve target pools.
local individual = {
    BATTLE_STANCE = {"A good fight begins with a clear head.", "*loosens the shoulders and attentively surveys the surroundings.*"},
    DEFENSIVE_STANCE = {"I need not shine. I need to stand firm.", "*stands protectively before the companions and breathes calmly.*"},
    BERSERKER_STANCE = {"Today my patience wears armor. It has just cracked.", "*snorts and straightens with renewed resolve.*"},
    BATTLE_SHOUT = {"We arrive together and go home together!", "*raises a hand and calls encouragement to the companions.*"},
    DEMORALIZING_SHOUT = {"Your conviction suddenly sounds remarkably quiet.", "*lets a rough cry roll across the battlefield.*"},
    CHALLENGING_SHOUT = {"Anyone with an outstanding account, here I am!", "*raises the voice and draws attention to the self.*"},
    INTIMIDATING_SHOUT = {"I would ask politely, but my voice is not suited to it.", "*gives a thunderous cry and stands resolutely.*"},
    SHIELD_WALL = {"There is still room behind me. Let us keep it that way.", "*holds the shield unwaveringly before the companions.*"},
    SHIELD_BLOCK = {"My shield has just delivered a very convincing rebuttal.", "*glances at the fresh scratch on the shield and nods.*"},
    SHIELD_BASH = {"A brief objection to this lengthy lecture.", "*raises the shield and interrupts the gesture with a resolute bash.*"},
    SHIELD_SLAM = {"The shield is more than a decorative door.", "*delivers a powerful shield bash and regains firm footing.*"},
    LAST_STAND = {"I am not finished yet. The others need me.", "*straightens despite visible exhaustion.*"},
    RECKLESSNESS = {"The plan is ambitious. My armor will disagree.", "*gives a resolute cry and raises the weapon.*"},
    BERSERKER_RAGE = {"My anger has a task. It needs no further instructions.", "*clenches both fists and lets out a rough sound.*"},
    WHIRLWIND = {"The dance floor is rather crowded.", "*sweeps the weapon in a broad arc and comes to a halt.*"},
    CLEAVE = {"A brief discussion with several participants.", "*sweeps the weapon through the air in a broad motion.*"},
    SLAM = {"Sometimes a full stop is more convincing than a paragraph.", "*raises the weapon and delivers a heavy blow.*"},
    TACTICAL_MASTERY = {"Experience is what remained of the last bad plan.", "*surveys the surroundings and silently weighs the possibilities.*"},
    ARMOR_CHECK = {"The dent stays. It earned its place.", "*checks armor straps and buckles with a practised hand.*"},
    WEAPON_DRILL = {"The tool may change. The care does not.", "*performs a few calm practice motions and considers the stance.*"},
    FORMATION = {"A line is more than a collection of individual fighters.", "*indicates positions to the companions with a calm gesture.*"},
    BATTLEFIELD_AID = {"The fight can wait. The bandage cannot.", "*takes out clean dressings and kneels beside the injured person.*"},
    BANNER_OATH = {"A banner is cloth. The promise beneath it is ours.", "*places a hand on the chest and bows the head respectfully.*"},
    AFTER_BATTLE = {"Victory is loud. The exhaustion afterward is honest.", "*sits down heavily and silently studies the equipment.*"},
}
for key,lines in pairs(individual) do add(assert(root.texts[key].gruppe,key),lines) end
local reflections = {
    GNOME = {"The repair report will be longer than the battle report.", "*sorts small spare parts into a labeled box.*"},
    HUMAN = {"Guard stories only become interesting after the shift ends.", "*sets the helmet aside and looks thoughtfully toward the road.*"},
    DWARF = {"My equipment passed inspection. The tankard is next.", "*checks the leather straps and takes a satisfied sip from the tankard.*"},
    NIGHTELF = {"Some battles are better remembered in silence.", "*rests a hand on the weapon's old engraving and pauses.*"},
    DRAENEI = {"The journey taught me to treasure even brief rests.", "*arranges the equipment and studies a small crystal.*"},
    ORC = {"An honorable battle makes the next meal no less important.", "*sits beside the companions and silently shares provisions.*"},
    TROLL = {"The loa can hear my story later. First I must find my boots.", "*hums a brief tune and searches the pack.*"},
    TAUREN = {"The plains need no trophies to celebrate our return.", "*sits calmly and lets the gaze travel across the open land.*"},
    UNDEAD = {"Spare parts are useful. Unfortunately not all fit my armor.", "*checks a loose fastener with a dry smile.*"},
    BLOODELF = {"A dignified retreat to the next meal would now be appropriate.", "*smooths the clothing and studies the dust on the gloves.*"},
    NEUTRAL = {"Today it is enough if everyone sits by the fire again.", "*sets the equipment aside and makes room for the companions.*"},
}
for race,lines in pairs(reflections) do add(assert(root.ambient[race],race),lines) end
