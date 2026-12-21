# Readme

## Aktueller Quellstand: 0.2.7 (unveröffentlicht)

Optionale persönliche Textpriorität pro Charakter/App: `/krp personal chance [0-100]` (ohne Zahl: Status). 100 = persönliche Pools bevorzugen und bisherige Standard-Fallbacks (voreingestellt), 0 = nur Standard, 1–99 = gewichtete Quellenwahl mit Rückfall auf die jeweils andere verfügbare Quelle. Gilt jeweils für normale RP-Texte, Ambient und innerhalb des bestehenden MusicRP-Zufallschecks. Vorhandene lokalisierte und ältere persönliche Pools bleiben unverändert; keine Migration, keine Charakternamen, kein neuer Chat-Ausgabeweg. Die Priorität ist keine zusätzliche Chat-Auslösewahrscheinlichkeit.

## Historischer Quellstand: 0.2.6 (unveröffentlicht)

Persönliche Ambient- und MusicRP-Texte verwenden weiterhin die bestehenden, charaktergebundenen `personalTextsByLocale`-Pools. Ambient: `AMBIENT_DEFAULT`. MusicRP: `MUSIC_<ZAUBERSCHLÜSSEL>` nach bestandenem bestehendem MusicRP-Aktivierungs- und Zufallscheck. Reguläre persönliche Zaubertexte behalten Vorrang; fehlende oder ungültige persönliche Sonderpools fallen auf die bisherigen Sammlungen zurück. Kein neuer automatischer Chatversand, keine Migration und keine fest verdrahteten Charakternamen.

Für Ambient und MusicRP im RPTextStudio (ab 2.3.0 über „Persönliche Texte“ als neue lokalisierte persönliche Schlüssel anlegbar):

- `AMBIENT_DEFAULT`: eigene Ambient-Pooltexte in der gewählten RP-Ausgabesprache.
- `MUSIC_CHARGE` (Beispiel): eigener MusicRP-Pool für einen bestehenden Zauberschlüssel, nur bei aktiviertem MusicRP und erfolgreicher Zufallsprüfung. Normale persönliche Zaubertexte bleiben vorrangig.
- Ambient-Texte ohne Zielplatzhalter; MusicRP-Texte ebenfalls ohne Ziel-/Begleiterplatzhalter. `%%` ergibt ein Prozentzeichen. Sternchen-Emotes nutzen den bestehenden Ausgabeweg.
- Die Sonderpools sind in der bestehenden persönlichen Schlüsselsammlung gespeichert und können über deren gewöhnliche manuelle Textfunktion weiterhin ausdrücklich aufgerufen werden. Keine automatische neue Chat-Ausgabe. Leere/ungültige Pools oder nicht ausgewählte Sprachen ändern nichts an der Standardauswahl.

## Historischer Quellstand: 0.2.5 (unveröffentlicht)

Charaktergebundene RP-Texte: optionales, sprachbezogenes `personalTextsByLocale` in der bestehenden `KriegerRP_CharacterDB` (deDE/enUS/frFR). Gültiger persönlicher Pool der aktuellen RP-Ausgabesprache hat Vorrang, danach vorhandener sprachunabhängiger `personalTexts`-Pool und die reguläre Textauswahl. Keine Migration oder Löschung der alten Daten; fehlende/ungültige neue Pools fallen zurück. Keine automatische Chat-Ausgabe. Editor-Verwaltung und Live-Abnahme folgen separat.

### Sprachbezogene persönliche Textpools

Bei geschlossenem WoW die charakterbezogene SavedVariables-Datei zunächst sichern. Optionaler zusätzlicher Eintrag innerhalb der vorhandenen DB (Beispiel, keine vollständige Datei):

```lua
personalTextsByLocale = {
    deDE = { REND = { "Mein eigener RP-Text." } },
    enUS = { REND = { "My own RP line." } },
    frFR = { REND = { "Mon texte RP." } },
},
```

Flache Listen oder `ziel`/`gruppe`-Pools; `%s` nur bei erlaubtem Ziel, `%%` für Prozentzeichen. Ungültige Zeilen (Steuerzeichen, Chat-Markup, fehlendes Ziel, leer oder über 255 Bytes) werden bei der neuen Auswahl übersprungen. Alte Pools bleiben sprachunabhängig und unverändert. `list` des jeweiligen AddOns enthält die Schlüssel der aktuellen Ausgabesprache und alte persönliche Schlüssel. Persönliche Ambient-/MusicRP-Poolverwaltung und Ergänzungsmodus folgen später.


## Historischer Quellstand: 0.2.4 (unveröffentlicht)

Sprachharmonisierung (RPAddOns #30): individuelle lokale Hilfe-, Status-, Debug-, Listen- und Fehlermeldungen nach Client-Sprache DE/EN/FR, einschließlich vorhandener Warn-/Fehlerpfade. Technische Kennungen, Befehlsgrammatik und RP-Ausgabesprache bleiben unabhängig. Keine Änderung an RP-Texten, Chatversand, Zaubererkennung, Makros oder SavedVariables. Quiet Login unverändert. Automatisierte Tests; Live-Abnahme offen.

## Historischer Quellstand: 0.2.3 (unveröffentlicht)

Quiet Login: optionaler, charakterbezogener Modus über RPChatMod; nur Login-Zeilen fremder Klassen werden unterdrückt. Ohne kompatibles RPChatMod, bei unbekannter Klasse oder deaktivierter Einstellung bleibt die Meldung sichtbar. Warnungen und Fehler bleiben immer sichtbar. Keine Änderungen an RP-Texten, Chatversand oder Makros. Live-Abnahme offen.

## Historischer Quellstand: 0.2.2 (unveröffentlicht)

Einheitliche lokale Lade-, Hilfe- und Statusmeldungen (RPAddOns #30). Eine Login-Zeile mit TOC-Version (moderne/Legacy-API, sonst ?), Klassenfarbe, geladen/inaktiv und tatsächlichem Hilfebefehl. DE/EN/FR für Login und gemeinsame Status-/Debug-Texte nach Client-Sprache; RP-Ausgabesprache unabhängig. Standalone-Helfer, keine neue Abhängigkeit oder Änderung an Chatversand, RP-Texten, SavedVariables oder Makros. Ältere individuelle Diagnose-/Fehlermeldungen bleiben in ihrer bisherigen Sprache. Prüfen im Live-Client steht aus.

## Historischer Quellstand: Version `0.2.1`

Neuer manueller Furor-Schlüssel `RECKLESS_SWINGS` für Reckless Swings (Forever-ID `1329555`), ohne Zielnamen, für DE/EN/FR. 50 allgemeine RP-Schlüssel und 440 Rassenpools je Sprache. Zentrale Cast-Zuordnung in RPChatMod/RPTextStudio separat; Ingame-Abnahme offen. Siehe [Zauberschlüssel-Audit](docs/SPELL_KEY_AUDIT.md).

## Historischer Quellstand: Version `0.2.0`

Alle zehn vorhandenen Volksprofile erhalten für Kampf-, Verteidigungs- und Berserkerhaltung sowie Schildwall und Schlachtruf jeweils vier eigenständige Dialoge und Emotes in DE/EN/FR statt kombinierter Vorlagen. Die vollständige Rassenmatrix (430 Pools je Sprache) und alle 49 allgemeinen RP-Schlüssel bleiben erhalten. Zusätzlich 24 allgemeine RP-Aktionen (einschließlich aller sechs Alltagsszenen) sowie alle elf Ambient-Profile mit je einem Dialog-/Emote-Paar pro Sprache vertieft. Neue allgemeine Haltungs- und Schlachtruftexte setzen keine bestimmte Waffe oder einen Schild voraus. Schildfähigkeiten behalten ihre spezifische Ausrüstung. Keine Änderung an Zielauflösung, persönlichen Texten, Chat, Events oder SavedVariables. Ingame-Abnahme offen.

## Historischer Quellstand: Version `0.1.6`

Gemeinsame Konsolenhilfe, Status und Debug, Sprachalias `lang` und lesende Einstellungsabfragen für chance, cooldown, racial, language/lang und channel. Diagnose bleibt lokal; keine neuen Events oder Chat-Automatik. Bestehende Makros und Einstellungen bleiben erhalten.

## Historischer Quellstand: Version `0.1.5`

Persönliche Textpools in `KriegerRP_CharacterDB.personalTexts` haben Vorrang vor MusicRP, Rassen- und Standardtexten. Beispiel (SavedVariables bei beendetem Spiel bearbeiten, vorher sichern):

```lua
personalTexts = {
    CHARGE = { ziel = {"Angriff auf %s!"}, gruppe = {"Angriff bereit!"} },
    SHIELD_WALL = {"*hebt den Schild.*"},
    PRIVATE_NOTE = {"Eine eigene Szene."},
},
```

Flache Listen und strukturierte Pools sind möglich. `%s` wird nur für ein gültiges, zur Fähigkeit passendes Ziel ersetzt; `%%` steht für ein Prozentzeichen. Ungültige Zeilen werden übersprungen; ohne brauchbare persönliche Zeile greifen die bestehenden Textpools. Eigene Schlüssel erscheinen in `/krp list` und sind manuell aufrufbar. Die vorhandenen Klassen-, Chance-, Cooldown- und Ambient-Regeln bleiben erhalten. Die Pools sind pro Charakter, nicht pro Sprache. RPTextStudio-Oberfläche und Ingame-Abnahme werden separat geprüft.

## Historischer Quellstand 0.1.4: Mehrsprachige Zauber- und Ambient-Stimmen (Entwurf)

In der nächsten Entwicklungsstufe der RP-AddOn-Familie ergänzt `locales/<Sprache>/VoicesExpansion.lua` die bestehenden Textpools **additiv** in `deDE`, `enUS` und `frFR`. Die neue Datei wird erst nach `Texts.lua` und `Ambient.lua` geladen, damit die Tabellen bereits existieren. Eigene Textänderungen bleiben erhalten.

- Fünf Kernfähigkeiten: `TAUNT`, `SHIELD_WALL`, `CHARGE`, `EXECUTE`, `BATTLE_SHOUT`. Je Fähigkeit kommen eine gesprochene Variante und eine beschreibende `*...*`-Geste pro Sprache hinzu.
- Drei charakteristische Volk-Ambient-Pools: Zwerge, Gnome, Orks. Je Volk eine neue gesprochene Variante und ein `*...*`-Emote pro Sprache.
- Insgesamt 16 neue Originalzeilen pro Sprache beziehungsweise 48 über die drei Sprachfassungen.
- Keine neuen Event-Listener, keine automatischen Buff-Danksagungen, keine geschützten WoW-UI-Funktionen. Die bestehende Entscheidung über `/say` und `/me` bleibt beim jeweiligen Klassen-AddOn.
- Test: `tests/test_voices_expansion_20261128.py` prüft Schlüssel, Laden, Rassen, Sprachparität und Textlängen. Vor Ingame-Veröffentlichung CI und praktische Tests ausführen.

**Versionspflege:** Die TOC ist für diese Entwicklung auf `0.1.4` gestellt. Dies ist noch kein Release; RPTextStudio und RPAddOns müssen beim späteren Merge/Update die neuen Dateien und diese Version berücksichtigen.

## Version 0.1.3: kreative MusicRP-Texte und RPTextStudio-Updates

Acht neue, selbst verfasste, musikalisch inspirierte Sprech-/Emote-Paare in **deDE**, **enUS** und **frFR**. Songtitel und Künstler dienen ausschließlich als interne Inspirationsmetadaten; die Chat-Ausgabe verwendet keine übernommenen Lyrics. Die normalen Text-, Rassen- und Ambient-Pools bleiben erhalten, MusicRP ist **standardmäßig deaktiviert**:

```text
/krp music on
/krp music chance 15
/krp music status
/krp music off
```

Der normale Textchance-/Cooldown-Filter bleibt wirksam. Die Version ist in `KriegerRP.toc` von **0.1.2** auf **0.1.3** erhöht, die neue `music/MusicRP.lua` steht in der TOC-Ladeliste. **RPTextStudio:** Im Entwicklungskanal wird eine neuere numerische TOC-Version auf `main` erst *nach dem Merge* erkannt. Für den stabilen Kanal ist zusätzlich ein **GitHub-Release mit Tag `v0.1.3`** erforderlich, dessen enthaltene TOC ebenfalls `0.1.3` ausweist. Ein Pull Request allein aktualisiert keinen Release; vor dem Merge/Release die Tests kontrollieren. Lokale Änderungen vor der Update-Installation sichern und die Installationsvorschau beachten.

## KriegerRP 0.1.3 (MusicRP und Textausbau)

## Neue freie RP-Aktionen (0.1.2)

Diese sechs manuellen Textaktionen ergänzen das bestehende Zauberbuch,
stehen aber **nicht für trainierbare WoW-Fähigkeiten**:

- `ARMOR_CHECK`
- `WEAPON_DRILL`
- `FORMATION`
- `BATTLEFIELD_AID`
- `BANNER_OATH`
- `AFTER_BATTLE`

Jeder Schlüssel hat eigenständige gesprochene Texte und /me-Handlungen
in Deutsch, Englisch und Französisch. Alte RP-Makros, persönliche
Texte und gespeicherte Einstellungen bleiben unverändert.

**KriegerRP** ist das eigenständige Klassen-RP-AddOn für Kriegerinnen und Krieger
im WoW-Classic+/Forever-Umfeld. Es liefert Fähigkeits- und Ambient-Texte,
volkstypische Sprechweisen, `/say` und `/me`-Emotes sowie die
gemeinsame Volkssprache von RPChatMod, sofern RPChatMod installiert ist.

**Status:** Die Erstversion ist auf `main`; die kreative Textüberarbeitung
wird in einem separaten Pull Request vorbereitet. Ein vollständiger
WoW-Forever-Ingame-Test der neuen Textsammlungen steht noch aus.

## Installation

Den Ordner `KriegerRP` direkt nach
`<WoW>/Interface/AddOns/KriegerRP/` installieren. Die Datei
`KriegerRP.toc` muss unmittelbar darin liegen. Die
`## Interface: 16001`-Angabe entspricht dem vorgesehenen Forever-Profil;
eine TOC-Anpassung allein beweist keine API-Kompatibilität.

Alternativ kann [RPAddOns](https://github.com/Deathby-Snusnu/RPAddOns)
KriegerRP als Git-Submodul paketieren und installieren. RPTextStudio enthält den
GitHub-Katalogeintrag aus dem bereits gemergten
[PR #44](https://github.com/Deathby-Snusnu/RPTextStudio/pull/44).
Installationen und Updates mit RPTextStudio behalten ihren gesonderten,
geschützten Bestätigungs- und Sicherungsablauf.

Nach der Installation das Spiel starten oder bei Änderungen `/reload` nutzen.
Hilfe: `/krp help` oder `/kriegerrp help`.

## Befehle

| Befehl | Wirkung |
| --- | --- |
| `/krp <KEY>` | RP-Text zu einer Kriegerfähigkeit, z. B. `CHARGE`, `SHIELD_BLOCK` |
| `/krp list` | Verfügbare Fähigkeitsschlüssel |
| `/krp list racial` | Schlüssel mit rassespezifischen Texten für die aktuelle Rasse |
| `/krp list all` | Alle Schlüssel und kompakte Herkunftskennzeichen (F = Fähigkeit, V = Völker) |
| `/krp status`, `/krp debug` | Einstellungen bzw. technische Diagnose |
| `/krp chance 0-100`, `/krp cooldown 0-3600` | Textwahrscheinlichkeit und Sekundenabstand |
| `/krp racial 0-100` | Chance auf rassespezifische Texte |
| `/krp language deDE\|enUS\|frFR` | Textsprache |
| `/krp channel SAY\|YELL\|AUTO\|PARTY\|RAID\|INSTANCE_CHAT` | Chatkanal für gesprochene Texte |
| `/krp ambient` bzw. `/krp ambient test` | Manuell Ambient-Text versuchen |
| `/krp ambient on\|off` | Automatische Ambient-Vormerkung aktivieren/deaktivieren |
| `/krp ambient status`, `/krp ambient chance 0-100` | Ambient-Anzeige und Wahrscheinlichkeit |
| `/krp ambient combat on\|off` | Ambient während des Kampfs erlauben/verbieten |
| `/krp ambient interval MIN MAX` | Intervall in Sekunden, jeweils 30 bis 7200 |

Die `/krp`-Befehle erzeugen nur Texte, **keine Fähigkeiten**.
Fähigkeiten werden nicht automatisch erkannt und ein Makro prüft
keinen tatsächlichen Kampferfolg.

### Makrobeispiel

```text
#showtooltip Sturmangriff
/cast Sturmangriff
/krp CHARGE
```

Die RP-Zeile ist optional. `TACTICAL_MASTERY` (**Taktiker**) ist passiv:
`/krp TACTICAL_MASTERY` ist nur Erzähltext, **kein** `/cast`-Zauber.
`DEVASTATE` wird als zusätzlicher RP-Schlüssel geführt, aber nicht als
eigenständige aktive Fähigkeit im geprüften Zauberbuch bestätigt.

## Standardwerte für neue Charaktere

| Option | Standardwert |
| --- | --- |
| Textchance | 30 % |
| Cooldown | 20 Sekunden |
| Rassenspezifische Texte | 40 % |
| Ausgabesprache und Kanal | `deDE` und `SAY` |
| Automatisches Ambient | Aktiviert (nur vormerken, **niemals direkt aus dem Timer senden**) |
| Ambient-Chance | 70 % |
| Ambient-Intervall | 180 bis 420 Sekunden |
| Ambient im Kampf | Deaktiviert |

Bereits gespeicherte Werte in `KriegerRP_CharacterDB` bleiben erhalten,
solange sie gültig sind. Die Zeitsteuerung merkt Ambient nur vor.
Ein fälliger Text wird bei der **nächsten bewusst ausgelösten RP-Aktion**
statt des Fähigkeitstextes ausgegeben, sofern Klasse, Kampf und Cooldown
passen. Damit entstehen keine unbeabsichtigten Chat-Ausgaben allein durch
einen Timer. Der manuelle Ambient-Test funktioniert auch bei deaktivierter
Automatik. Mehr dazu in [AMBIENT.md](AMBIENT.md).

## Neue Sprechstimmen und kreative Texte

KriegerRP spricht **nicht wie ein Kampflog**: der Name der gewirkten
Fähigkeit steht nur als Metadatum in den Katalogen. Die ausgewählten Zeilen
sind Dialoge, Provokationen, Schutzversprechen, situative Beobachtungen oder
Handlungen. `*...`-Einträge werden als `/me` ausgegeben; andere als
`/say` beziehungsweise über den eingestellten Kanal.

Die Version 0.1.1 enthält in jeder Sprache:

- **43 Fähigkeiten**, jeweils vier allgemeine Textvarianten (2 gesprochen,
  2 Emotes) und zwei feindbezogene Varianten für 22 gerichtete Aktionen
- **10 Rassenstimmen** mit jeweils vier Varianten für jeden Fähigkeitsschlüssel
  (je 2 gesprochen und 2 Emotes)
- **11 Ambient-Pools** mit jeweils acht Varianten, einschließlich
  neutralem Fallback

Das sind **2.024 auswählbare Rollenspieltexte pro Sprache**, zusammen
**6.072** in deDE/enUS/frFR. Titel und Fähigkeitsmetadaten sind dabei
nicht mitgezählt. Die Textauswahl behält den bisherigen Zufallsmechanismus
und die im Control Center einstellbare `racialTextChance` bei.

Auch innerhalb derselben Fähigkeit unterscheiden sich die Völker hörbar.
Ein Gnom spricht von Berechnungen und Experimenten, Zwerge von Bier,
Sturheit und Handwerk, Orcs von Ehre und Clan, Tauren von Erdenmutter
und Schutz, Untote mit trockenem Humor. Neben den spieltypischen
Anspielungen enthalten die Rassenpools besondere, gezielt für einzelne
Fähigkeiten geschriebene Sätze. Ausführliche Stilhinweise:
[TEXTSTYLE.md](TEXTSTYLE.md).

**Beispiel für einen Krieger beim Sturmangriff:**
> „Ich komme! Das ist keine Warnung, sondern eine Wegbeschreibung!“

**Beispiel für einen Zwergen-Krieger beim Schlachtruf:**
> „Wer nach dem Kampf noch steht, kriegt mein letztes Fass. Also fast.“

Die Texte geben **keine Erfolgsmeldung** des tatsächlichen Casts.
Bei `/krp`-Makros werden sie bewusst als Rollenspiel ausgegeben.

## Fähigkeitsabdeckung und Sprachen

Die drei Laufzeitkataloge `deDE`, `enUS` und `frFR` enthalten jeweils
**43 RP-Schlüssel**: die 42 Einträge des verglichenen
Forever-Beta-Kriegerzauberbuchs (Build **1.60.1.70707**,
Stand **30. Oktober 2026**) plus `DEVASTATE` als zusätzlichen
Erzähltext. Die genannte Abdeckung bezieht sich nur auf diesen
Zauberbuchstand, **nicht** auf sämtliche passiven Boni, Proc-IDs und
künftigen Forever-Änderungen.

Quelle: <https://foreverchanges.pro/spellbook/warrior>

Für jeden Schlüssel gibt es allgemeine, ausdrücklich wirkungsbezogene
Formulierungen und Emotes sowie Texte für zehn Völker: Gnome, Menschen,
Zwerge, Nachtelfen, Draenei, Orcs, Trolle, Tauren, Untote und Blutelfen.
Die Texte sind geschlechtsneutral, sodass sie zu Kriegerinnen und Kriegern
passen. Nicht erkannte Völker erhalten allgemeine Texte und neutrale
Ambient-Formulierungen.

Nur **zielgerichtete Feindfähigkeiten** dürfen den ausgewählten angreifbaren
Gegner in ihren Texten nennen. Haltungen, Schreie, Flächenangriffe und
Selbstfähigkeiten nennen keinen zufällig ausgewählten Charakter.
`%s` wird nur im zulässigen Zielpool verwendet.

## Chat und Zusammenspiel

`*...`-Texte gehen ohne Sternchen als `EMOTE` heraus. Andere Texte
nutzen den eingestellten Chatkanal. Bei `SAY` oder `YELL` wird, sofern
verfügbar, `RPChatMod.GetChatLanguageID(channel)` verwendet.
Im `AUTO`-Modus wird je nach Gruppe / Schlachtzug / Instanz der
geeignete Chatkanal gewählt.

[RPControlCenter PR #6](https://github.com/Deathby-Snusnu/RPControlCenter/pull/6)
ergänzt KriegerRP zur Ingame-Konfiguration. Alle Einstellungen bleiben
**pro Charakter** im eigenen AddOn gespeichert.

## Entwicklung und Tests

- Lua-Test: `lua tests/test_runtime.lua` mit Lua 5.1 oder 5.4.
- Statische Katalogprüfung: `python -m unittest discover -s tests -p "test_*.py"`.
- Manuelle Prüfung: WoW-Login, `/krp list racial`, `/krp ambient on`,
  mehrere Fähigkeiten mit/ohne Ziel, `/say`/`/me` und RPControlCenter.

Das Testgerüst umfasst außerdem kreative Textprüfungen für Länge,
Textvielfalt, `/say`/`/me`-Verhältnis und Zielplatzhalter. Der
vollständige Testlauf und die Ingame-Validierung stehen noch aus. Änderungen:
[CHANGELOG.md](CHANGELOG.md).

## Lizenz und Hinweise

Der **Lua-Programmcode und Tests** stehen unter **MPL-2.0**
([LICENSE-CODE](LICENSE-CODE)). Die **kreativen Texte und Übersetzungen**
stehen unter **CC BY-SA 4.0** ([LICENSE-TEXTS](LICENSE-TEXTS)).
Die Zuordnung ist *nicht* wahlweise und wird in
[LICENSING.md](LICENSING.md) und [NOTICE](NOTICE) dokumentiert.
KriegerRP ist ein unabhängiges Fanprojekt, keine offizielle
Blizzard-Veröffentlichung.
