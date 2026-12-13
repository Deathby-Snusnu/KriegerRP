-- SPDX-License-Identifier: CC-BY-SA-4.0
-- Additive, original warrior spell and ambient voices; no event handlers.
local _, addon = ...
local root = addon.localeData.frFR
local function add(existing, texts)
    if type(existing) ~= "table" then return end
    for _, line in ipairs(texts) do
        local found = false
        for _, old in ipairs(existing) do if old == line then found = true; break end end
        if not found then existing[#existing + 1] = line end
    end
end
add(root.texts.TAUNT.gruppe, { "Par ici ! Mes compagnons ont plus important à faire.", "*frappe le bord du bouclier et sort délibérément de son abri.*" })
add(root.texts.SHIELD_WALL.gruppe, { "Ce bouclier n'est pas une promesse pour demain. Il tient maintenant.", "*plante ses bottes et dresse son bouclier comme un mur.*" })
add(root.texts.CHARGE.gruppe, { "Si le chemin est trop long, je le raccourcis en prenant de l'élan.", "*baisse l'épaule et fonce avec détermination.*" })
add(root.texts.EXECUTE.gruppe, { "Un combat ne se termine pas par des mots, mais par une décision.", "*resserre sa prise et rassemble ses forces pour un coup décisif.*" })
add(root.texts.BATTLE_SHOUT.gruppe, { "Respirez ! Boucliers levés ! Nous rentrerons ensemble !", "*lève son arme et rassemble ses compagnons épaule contre épaule.*" })
add(root.ambient.DWARF, { "Mon bouclier a plus de bosses que je n'ai d'excuses. C'est dire.", "*vérifie le manche de sa hache et secoue sa barbe d'un air sceptique.*" })
add(root.ambient.GNOME, { "Mon armure a un plan de secours, et un plan pour secourir ce plan.", "*resserre une vis du casque avec un minuscule tournevis.*" })
add(root.ambient.ORC, { "Une vraie victoire ramène aussi nos compagnons debout.", "*pose sa hache et examine sa lame en silence.*" })

-- Distinct stance, shield, morale and everyday scenes; preserve target pools.
local individual = {
    BATTLE_STANCE = {"Un bon combat commence par un esprit clair.", "*détend les épaules et observe attentivement les environs.*"},
    DEFENSIVE_STANCE = {"Je n'ai pas besoin de briller. Je dois tenir bon.", "*se place devant ses compagnons pour les protéger et respire calmement.*"},
    BERSERKER_STANCE = {"Aujourd'hui ma patience porte une armure. Elle vient de se fissurer.", "*renifle et se redresse avec une résolution nouvelle.*"},
    BATTLE_SHOUT = {"Nous arrivons ensemble et rentrons ensemble !", "*lève la main et encourage ses compagnons d'un cri.*"},
    DEMORALIZING_SHOUT = {"Votre conviction semble soudain bien silencieuse.", "*laisse rouler un cri rauque sur le champ de bataille.*"},
    CHALLENGING_SHOUT = {"Qui a encore un compte à régler ? Me voici !", "*élève la voix et attire l'attention sur soi.*"},
    INTIMIDATING_SHOUT = {"Je demanderais poliment, mais ma voix ne s'y prête pas.", "*pousse un cri tonitruant et reste debout avec résolution.*"},
    SHIELD_WALL = {"Il reste de la place derrière moi. Que cela dure.", "*maintient fermement le bouclier devant ses compagnons.*"},
    SHIELD_BLOCK = {"Mon bouclier vient de présenter une réplique très convaincante.", "*observe brièvement la nouvelle éraflure du bouclier et hoche la tête.*"},
    SHIELD_BASH = {"Une brève objection à ce long discours.", "*lève le bouclier et interrompt le geste d'un coup résolu.*"},
    SHIELD_SLAM = {"Le bouclier est plus qu'une porte décorative.", "*porte un puissant coup de bouclier et retrouve ses appuis.*"},
    LAST_STAND = {"Je n'ai pas fini. Les autres ont besoin de moi.", "*se redresse malgré une fatigue visible.*"},
    RECKLESSNESS = {"Le plan est ambitieux. Mon armure ne sera pas du même avis.", "*pousse un cri résolu et lève son arme.*"},
    BERSERKER_RAGE = {"Ma colère a une mission. Elle n'a pas besoin d'autres instructions.", "*serre les poings et laisse entendre un son rauque.*"},
    WHIRLWIND = {"La piste de danse est un peu encombrée.", "*fait décrire un large arc à son arme puis s'immobilise.*"},
    CLEAVE = {"Une brève discussion à plusieurs participants.", "*fait passer son arme dans l'air d'un large mouvement.*"},
    SLAM = {"Parfois un point est plus convaincant qu'un paragraphe.", "*lève son arme et porte un coup lourd.*"},
    TACTICAL_MASTERY = {"L'expérience est ce qui reste du dernier mauvais plan.", "*observe les environs et évalue les possibilités en silence.*"},
    ARMOR_CHECK = {"La bosse reste. Elle a mérité sa place.", "*vérifie d'une main exercée les sangles et boucles de son armure.*"},
    WEAPON_DRILL = {"L'outil peut changer. Le soin demeure.", "*exécute quelques mouvements d'entraînement et examine sa posture.*"},
    FORMATION = {"Un rang est plus qu'un rassemblement de combattants isolés.", "*indique calmement leurs places à ses compagnons d'un geste.*"},
    BATTLEFIELD_AID = {"Le combat peut attendre. Le bandage non.", "*sort des bandes propres et s'agenouille près de la personne blessée.*"},
    BANNER_OATH = {"Une bannière est du tissu. La promesse qu'elle porte est la nôtre.", "*pose la main sur sa poitrine et incline respectueusement la tête.*"},
    AFTER_BATTLE = {"La victoire est bruyante. La fatigue qui suit est sincère.", "*s'assoit lourdement et observe son équipement en silence.*"},
}
for key,lines in pairs(individual) do add(assert(root.texts[key].gruppe,key),lines) end
local reflections = {
    GNOME = {"Le rapport de réparation sera plus long que le rapport de bataille.", "*range de petites pièces de rechange dans une boîte étiquetée.*"},
    HUMAN = {"Les histoires de la garde ne deviennent intéressantes qu'après la relève.", "*pose son casque à côté et contemple le chemin avec réflexion.*"},
    DWARF = {"Mon équipement a passé le contrôle qualité. La chope suit.", "*vérifie les sangles de cuir et boit une gorgée avec satisfaction.*"},
    NIGHTELF = {"Certaines batailles méritent un souvenir silencieux.", "*pose une main sur l'ancienne gravure de son arme et marque une pause.*"},
    DRAENEI = {"Le voyage m'a appris à apprécier même les courtes pauses.", "*range son équipement et contemple un petit cristal.*"},
    ORC = {"Un combat honorable ne rend pas le prochain repas moins important.", "*s'assoit près de ses compagnons et partage les provisions en silence.*"},
    TROLL = {"Les loas entendront mon histoire plus tard. Il faut d'abord retrouver mes bottes.", "*fredonne un bref air et fouille son paquetage.*"},
    TAUREN = {"La plaine n'a besoin d'aucun trophée pour célébrer notre retour.", "*s'assoit calmement et laisse son regard parcourir l'étendue.*"},
    UNDEAD = {"Les pièces de rechange sont pratiques. Hélas, elles ne conviennent pas toutes à mon armure.", "*vérifie une attache desserrée avec un sourire sec.*"},
    BLOODELF = {"Une retraite digne vers le prochain repas serait maintenant appropriée.", "*lisse ses vêtements et observe la poussière sur ses gants.*"},
    NEUTRAL = {"Aujourd'hui il me suffit que tout le monde se retrouve près du feu.", "*pose son équipement et fait de la place à ses compagnons.*"},
}
for race,lines in pairs(reflections) do add(assert(root.ambient[race],race),lines) end
