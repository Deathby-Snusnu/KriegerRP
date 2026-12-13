-- SPDX-License-Identifier: CC-BY-SA-4.0
-- Additive, original warrior spell and ambient voices; no event handlers.
local _, addon = ...
local root = addon.localeData.deDE
local function add(existing, texts)
    if type(existing) ~= "table" then return end
    for _, line in ipairs(texts) do
        local found = false
        for _, old in ipairs(existing) do if old == line then found = true; break end end
        if not found then existing[#existing + 1] = line end
    end
end
add(root.texts.TAUNT.gruppe, { "Hierher! Meine Gefährten haben Wichtigeres zu tun.", "*schlägt gegen den Schildrand und tritt bewusst aus der Deckung.*" })
add(root.texts.SHIELD_WALL.gruppe, { "Dieser Schild ist kein Versprechen für später. Er steht jetzt.", "*verankert beide Stiefel und richtet den Schild wie eine Mauer auf.*" })
add(root.texts.CHARGE.gruppe, { "Wenn der Weg zu lang ist, verkürze ich ihn eben mit Anlauf.", "*duckt sich hinter die Schulter und stürmt mit entschlossenem Schritt vorwärts.*" })
add(root.texts.EXECUTE.gruppe, { "Ein Kampf endet nicht mit Worten, sondern mit einer Entscheidung.", "*fasst die Waffe fester und sammelt die letzte Kraft für einen gezielten Hieb.*" })
add(root.texts.BATTLE_SHOUT.gruppe, { "Einatmen! Kopf hoch! Wir kommen gemeinsam zurück!", "*hebt die Waffe und ruft die Gefährten Schulter an Schulter.*" })
add(root.ambient.DWARF, { "Mein Schild hat mehr Dellen als ich Ausreden. Und das will etwas heißen.", "*prüft den Axtgriff und schüttelt skeptisch den Kopf.*" })
add(root.ambient.GNOME, { "Meine Rüstung hat einen Notfallplan. Und einen Notfallplan für den Notfallplan.", "*zieht mit einem winzigen Schraubendreher die Helmschraube fest.*" })
add(root.ambient.ORC, { "Ein wahrer Sieg lässt auch den Gefährten aufrecht heimkehren.", "*legt die Axt beiseite und überprüft schweigend die Klinge.*" })

-- Distinct stance, shield, morale and everyday scenes; preserve target pools.
local individual = {
    BATTLE_STANCE = {"Ein guter Kampf beginnt mit einem klaren Kopf.", "*lockert die Schultern und betrachtet aufmerksam die Umgebung.*"},
    DEFENSIVE_STANCE = {"Ich muss nicht glänzen. Ich muss standhalten.", "*stellt sich schützend vor die Gefährten und atmet ruhig.*"},
    BERSERKER_STANCE = {"Heute trägt meine Geduld Rüstung. Sie ist gerade gerissen.", "*schnaubt und richtet sich mit neuer Entschlossenheit auf.*"},
    BATTLE_SHOUT = {"Wir kommen als Gruppe an und gehen als Gruppe heim!", "*ruft den Gefährten mit erhobener Hand Mut zu.*"},
    DEMORALIZING_SHOUT = {"Eure Überzeugung klingt plötzlich erstaunlich leise.", "*lässt einen rauen Ruf über das Schlachtfeld rollen.*"},
    CHALLENGING_SHOUT = {"Wer noch eine Rechnung offen hat, hier bin ich!", "*hebt die Stimme und lenkt die Aufmerksamkeit auf sich.*"},
    INTIMIDATING_SHOUT = {"Ich würde euch ja freundlich bitten. Dafür fehlt mir die Stimme.", "*stößt einen donnernden Ruf aus und bleibt entschlossen stehen.*"},
    SHIELD_WALL = {"Hinter mir ist noch Platz. Das soll so bleiben.", "*hält den Schild unerschütterlich vor die Gefährten.*"},
    SHIELD_BLOCK = {"Mein Schild hat soeben eine sehr überzeugende Gegenrede gehalten.", "*betrachtet kurz die neue Schramme am Schild und nickt.*"},
    SHIELD_BASH = {"Ein kurzer Einwand gegen diesen langen Vortrag.", "*hebt den Schild und unterbricht die Geste mit einem entschlossenen Stoß.*"},
    SHIELD_SLAM = {"Der Schild ist nicht bloß eine hübsche Tür.", "*führt einen wuchtigen Schildstoß und gewinnt wieder festen Stand.*"},
    LAST_STAND = {"Ich bin noch nicht fertig. Die anderen brauchen mich.", "*richtet sich trotz sichtbarer Erschöpfung wieder auf.*"},
    RECKLESSNESS = {"Der Plan ist ehrgeizig. Meine Rüstung wird anderer Meinung sein.", "*stößt einen entschlossenen Ruf aus und hebt die Waffe.*"},
    BERSERKER_RAGE = {"Meine Wut hat einen Auftrag. Sie braucht keine weiteren Anweisungen.", "*ballt die Fäuste und lässt einen rauen Laut hören.*"},
    WHIRLWIND = {"Die Tanzfläche ist etwas überfüllt.", "*führt die Waffe in einem weiten Schwung und kommt wieder zum Stehen.*"},
    CLEAVE = {"Eine kurze Unterhaltung mit mehreren Beteiligten.", "*lässt die Waffe in einer breiten Bewegung durch die Luft fahren.*"},
    SLAM = {"Manchmal ist ein Punkt überzeugender als ein Absatz.", "*hebt die Waffe und führt einen schweren Hieb.*"},
    TACTICAL_MASTERY = {"Erfahrung ist das, was vom letzten schlechten Plan übrig blieb.", "*mustert die Umgebung und wägt schweigend die Möglichkeiten ab.*"},
    ARMOR_CHECK = {"Die Delle bleibt. Sie hat sich ihren Platz verdient.", "*prüft die Riemen und Schnallen der Rüstung mit geübter Hand.*"},
    WEAPON_DRILL = {"Das Werkzeug mag wechseln. Die Sorgfalt nicht.", "*führt einige ruhige Übungsbewegungen aus und betrachtet die eigene Haltung.*"},
    FORMATION = {"Eine Reihe ist mehr als eine Ansammlung von Einzelkämpfern.", "*deutet den Gefährten mit einer ruhigen Handbewegung ihre Plätze an.*"},
    BATTLEFIELD_AID = {"Der Kampf kann warten. Der Verband nicht.", "*holt sauberes Verbandszeug hervor und kniet neben der verletzten Person.*"},
    BANNER_OATH = {"Ein Banner ist Stoff. Das Versprechen darunter ist unseres.", "*legt die Hand an die Brust und neigt ehrfürchtig den Kopf.*"},
    AFTER_BATTLE = {"Der Sieg ist laut. Die Erschöpfung danach ist ehrlich.", "*setzt sich schwer nieder und betrachtet schweigend die Ausrüstung.*"},
}
for key,lines in pairs(individual) do add(assert(root.texts[key].gruppe,key),lines) end
local reflections = {
    GNOME = {"Der Reparaturbericht wird länger als der Schlachtbericht.", "*sortiert kleine Ersatzteile in eine beschriftete Schachtel.*"},
    HUMAN = {"Die Geschichten der Wache werden erst interessant, wenn die Schicht vorbei ist.", "*legt den Helm neben sich und blickt nachdenklich zum Weg.*"},
    DWARF = {"Meine Ausrüstung hat eine Qualitätsprüfung bestanden. Der Krug folgt gleich.", "*prüft die Lederriemen und nimmt zufrieden einen Schluck aus dem Krug.*"},
    NIGHTELF = {"Es gibt Schlachten, an die man sich besser in Stille erinnert.", "*legt eine Hand auf die alte Gravur der Waffe und verweilt.*"},
    DRAENEI = {"Die Reise hat mich gelehrt, auch kleine Ruhepausen zu schätzen.", "*ordnet die Ausrüstung und betrachtet einen kleinen Kristall.*"},
    ORC = {"Ein ehrenvoller Kampf macht die nächste Mahlzeit nicht weniger wichtig.", "*setzt sich zu den Gefährten und teilt schweigend den Proviant.*"},
    TROLL = {"Die Loa hören meine Geschichte später. Erst muss ich meine Stiefel finden.", "*summt eine kurze Melodie und durchsucht das Gepäck.*"},
    TAUREN = {"Die Ebene braucht keine Trophäen, um unsere Heimkehr zu feiern.", "*setzt sich ruhig nieder und lässt den Blick über die Weite wandern.*"},
    UNDEAD = {"Ersatzteile sind praktisch. Leider passen nicht alle zu meiner Rüstung.", "*prüft einen lockeren Verschluss mit trockenem Lächeln.*"},
    BLOODELF = {"Ein würdevoller Rückzug zur nächsten Mahlzeit wäre jetzt angebracht.", "*glättet die Kleidung und betrachtet den Staub auf den Handschuhen.*"},
    NEUTRAL = {"Heute reicht es mir, wenn alle wieder am Feuer sitzen.", "*legt die Ausrüstung ab und macht Platz für die Gefährten.*"},
}
for race,lines in pairs(reflections) do add(assert(root.ambient[race],race),lines) end
