# Changelog

## Aktueller Quellstand: 0.2.7 (unveröffentlicht)

Optionale persönliche Textpriorität pro Charakter/App: `/krp personal chance [0-100]` (ohne Zahl: Status). 100 = persönliche Pools bevorzugen und bisherige Standard-Fallbacks (voreingestellt), 0 = nur Standard, 1–99 = gewichtete Quellenwahl mit Rückfall auf die jeweils andere verfügbare Quelle. Gilt jeweils für normale RP-Texte, Ambient und innerhalb des bestehenden MusicRP-Zufallschecks. Vorhandene lokalisierte und ältere persönliche Pools bleiben unverändert; keine Migration, keine Charakternamen, kein neuer Chat-Ausgabeweg. Die Priorität ist keine zusätzliche Chat-Auslösewahrscheinlichkeit.

## Historischer Quellstand: 0.2.6 (unveröffentlicht)

Persönliche Ambient- und MusicRP-Texte verwenden weiterhin die bestehenden, charaktergebundenen `personalTextsByLocale`-Pools. Ambient: `AMBIENT_DEFAULT`. MusicRP: `MUSIC_<ZAUBERSCHLÜSSEL>` nach bestandenem bestehendem MusicRP-Aktivierungs- und Zufallscheck. Reguläre persönliche Zaubertexte behalten Vorrang; fehlende oder ungültige persönliche Sonderpools fallen auf die bisherigen Sammlungen zurück. Kein neuer automatischer Chatversand, keine Migration und keine fest verdrahteten Charakternamen.

## Historischer Quellstand: 0.2.5 (unveröffentlicht)

Charaktergebundene RP-Texte: optionales, sprachbezogenes `personalTextsByLocale` in der bestehenden `KriegerRP_CharacterDB` (deDE/enUS/frFR). Gültiger persönlicher Pool der aktuellen RP-Ausgabesprache hat Vorrang, danach vorhandener sprachunabhängiger `personalTexts`-Pool und die reguläre Textauswahl. Keine Migration oder Löschung der alten Daten; fehlende/ungültige neue Pools fallen zurück. Keine automatische Chat-Ausgabe. Editor-Verwaltung und Live-Abnahme folgen separat.

## Historischer Quellstand: 0.2.4 (unveröffentlicht)

Sprachharmonisierung (RPAddOns #30): individuelle lokale Hilfe-, Status-, Debug-, Listen- und Fehlermeldungen nach Client-Sprache DE/EN/FR, einschließlich vorhandener Warn-/Fehlerpfade. Technische Kennungen, Befehlsgrammatik und RP-Ausgabesprache bleiben unabhängig. Keine Änderung an RP-Texten, Chatversand, Zaubererkennung, Makros oder SavedVariables. Quiet Login unverändert. Automatisierte Tests; Live-Abnahme offen.

## Historischer Quellstand: 0.2.3 (unveröffentlicht)

Quiet Login: optionaler, charakterbezogener Modus über RPChatMod; nur Login-Zeilen fremder Klassen werden unterdrückt. Ohne kompatibles RPChatMod, bei unbekannter Klasse oder deaktivierter Einstellung bleibt die Meldung sichtbar. Warnungen und Fehler bleiben immer sichtbar. Keine Änderungen an RP-Texten, Chatversand oder Makros. Live-Abnahme offen.

## Historischer Quellstand: 0.2.2 (unveröffentlicht)

Einheitliche lokale Lade-, Hilfe- und Statusmeldungen (RPAddOns #30). Eine Login-Zeile mit TOC-Version (moderne/Legacy-API, sonst ?), Klassenfarbe, geladen/inaktiv und tatsächlichem Hilfebefehl. DE/EN/FR für Login und gemeinsame Status-/Debug-Texte nach Client-Sprache; RP-Ausgabesprache unabhängig. Standalone-Helfer, keine neue Abhängigkeit oder Änderung an Chatversand, RP-Texten, SavedVariables oder Makros. Ältere individuelle Diagnose-/Fehlermeldungen bleiben in ihrer bisherigen Sprache. Prüfen im Live-Client steht aus.

## Historischer Quellstand: 0.2.1 (unveröffentlicht)

- `RECKLESS_SWINGS`: 4 Standard- und 40 eigenständige Volksvarianten je Sprache (132 neue Originalzeilen insgesamt).
- Zielneutrale Ausgabe; keine neuen Events, keine Chat-Automatik, keine Änderung persönlicher Texte.
- Prüfungen auf 50 allgemeine Schlüssel und 440 Rassenpools je Sprache aktualisiert; zentrale Registry-Integration separat.

## Historischer Quellstand: 0.2.0 (unveröffentlicht)

- Alle drei Kampfhaltungen, Schildwall und Schlachtruf für zehn Volksprofile mit jeweils vier individuellen Originalvarianten pro Sprache neu verfasst; 430 Rassenpools pro Sprache erhalten.
- 24 allgemeine RP-Aktionen und elf Ambient-Profile um individuelle Originalpaare je Sprache ergänzt, inklusive der sechs manuellen Alltagsszenen.
- Keine neuen Cast-Zuordnungen, Chat-Events, Ziel- oder SavedVariables-Änderungen.

## Historischer Quellstand: 0.1.6 (unveröffentlicht)

- Version `0.1.6` entspricht der TOC.
- Gemeinsame Konsolenhilfe, Status, Debug, Sprachalias lang und lesende Abfragen. Keine Änderung der Textpools oder SavedVariables.

## Historischer Quellstand: 0.1.5 (unveröffentlicht)

Version `0.1.5` entspricht der aktuellen TOC.

- Persönliche SavedVariables-Textpools vor MusicRP und Standardtexten, flache und strukturierte Listen, eigene manuelle Schlüssel.
- Sichere Zielersetzung, Emote- und Längenvalidierung; ungültige Zeilen fallen auf vorhandene Pools zurück.
- Bestehende Daten bleiben erhalten; Regressionstests und Dokumentation ergänzt.

## Historischer Quellstand: 0.1.4

- Mehrsprachige Zauber- und Ambient-Stimmen erweitert.

## 0.1.3 (unreleased)

- Optionale MusicRP-Texte und Emotes in drei Sprachen für acht Fähigkeiten, inkl. neuer Schalter und Validierung.
- TOC auf 0.1.3 aktualisiert, inklusive neuer MusicRP-Datei für Installation/Updates via RPTextStudio.
- Regressionstests für die neuen Einstellungen und Textpools.

Alle Angaben beziehen sich auf Quellstände. Ein Merge, ein Installer-Build
und eine erfolgreiche WoW-Ingame-Prüfung werden **nicht** vorausgesetzt.

## 0.1.2 (unveröffentlicht: neue Alltagsszenen)

- 6 neue allgemeine, bewusst nicht als Fähigkeiten ausgegebene Krieger-RP-Aktionen: Rüstungsprüfung, Waffentraining, Formation, Verwundetenhilfe, Bannereid und Nachbereitung des Kampfes.
- DE/EN/FR: jeweils eigene gesprochene Texte und /me-Emotes; bisherige 43 Fähigkeitsschlüssel behalten ihre Bedeutung (insgesamt jetzt 49 Textaktionen).
- Sprachen-/Versions-Regressionstest ergänzt; keine SavedVariables-Änderungen.

## 0.1.1 (unveröffentlicht: Kriegerstimmen statt Kampflog)

### Kreative Textsammlungen

- **Alle 43 Fähigkeitskataloge in Deutsch, Englisch und Französisch neu geschrieben**:
  vier situative Grundvarianten pro Fähigkeit (je zwei Dialoge, zwei
  `/me`-Emotes). Für 22 Feindfähigkeiten kommen jeweils zwei gezielte
  Varianten mit korrekt geschütztem `%s` hinzu.
- **Alle zehn Rassenpools** in jeder Sprache von Fähigkeitsansagen und
  austauschbaren Satzschablonen auf vier rollenspieltypische
  Varianten je Rasse/Fähigkeit umgestellt; inklusive 40 besonderer
  Signatursätze pro Sprachversion für hervorgehobene Fähigkeiten.
- **Ambient-Sammlungen vollständig neu formuliert**, acht
  Varianten für jedes der zehn Völker plus neutrale Stimme.
- Pro Sprachversion damit 2.024 wählbare RP-Texte,
  insgesamt **6.072 Dialog- und Emote-Varianten**. Metadaten
  und die Namen der Fähigkeiten sind nicht mitgezählt.
- Bewusst verschiedene Grundhaltungen: Zwergenhumor,
  gnomische Versuchsfreude, orkische Ehre, taurischer
  Schutzgedanke, untoter Sarkasmus und weitere Volksstimmen.

### Qualität und Kompatibilität

- /say und /me je Textpool ausgewogen, Markierung `*...` für /me.
- `%s` nur für 22 ausdrücklich feindbezogene Ziel-Pools;
  keine Zielnamen in allgemeinen, volkstypischen oder Ambient-Texten.
- Alle ausgegebenen Texte nach UTF-8-Bytelänge geprüft,
  keine über 255 Bytes, keine mehrfachen Fülltext-Zeilen.
- Fähigkeitsschlüssel, Slashtags, SavedVariables, Klassenbegrenzung,
  Chatausgabe und Ambient-System technisch beibehalten.
- Neue Tests `tests/test_creative_voice_catalog.py`
  und `TEXTSTYLE.md` für künftige RPTextStudio-Erweiterungen.
- Die sichtbare AddOn-Versionskennung auf `0.1.1` angehoben.

Ein vollständiger automatischer Testlauf und ein WoW-Ingame-Test
der erweiterten Inhalte sind vor einem Release noch erforderlich.

## 0.1.0 (Entwicklungsstand, noch unveröffentlicht)

### Hinzugefügt

- Eigenständiges KriegerRP-AddOn mit `/krp` und `/kriegerrp`.
- 43 RP-Schlüssel (42 Einträge des geprüften Forever-Beta-Zauberbuchs plus
  `DEVASTATE` als zusätzlichen Erzähltext).
- Übersetzte Fähigkeits- und Ambient-Textpools in deDE, enUS und frFR.
- Für zehn Völker jeweils 43 Fähigkeitspools und geschlechtsneutrale Texte.
- Differenzierung zwischen gezielten Feindfähigkeiten, Selbstfähigkeiten,
  Haltungen, Schreien und Flächenangriffen.
- Gemeinsame SAY/YELL-Sprachentscheidung über optionales RPChatMod,
  sichere EMOTE-Ausgabe und konfigurierbarer Gruppenkanal.
- `/krp list [racial|all]`, Status, Debug, Ambient-Verwaltung und
  individuelle Einstellung pro Charakter.
- Queue-basiertes Ambient mit `QueueAmbient`, `FlushPendingAmbient`,
  `ResetAmbientTimer` und separater Cooldown-API.
- Lua-Smoke-Tests und statische Katalog-/Lizenzprüfungen.

### Geändert

- Textchance von 100 % auf 30 % und Cooldown von 0 auf 20 Sekunden für
  **neue Charaktere** angeglichen. Bereits gespeicherte Werte bleiben erhalten.
- Ambient-Chance 70 %, Intervalle 180 bis 420 Sekunden und standardmäßig
  aktivierte Vormerkung. Ambient im Kampf bleibt standardmäßig gesperrt.
- Wiederholte allgemeine Kampf-Füllsätze in den drei Textsprachen durch
  individuelle Fähigkeitsformulierungen und Emotes ersetzt.
- Ambient-Timer versenden **keinen Chat** mehr; Texte gehen nur auf
  spielerausgelöste RP-Aktionen hin heraus.
- `/krp list all` verwendet kompakte Quellenkennzeichen, damit Chatzeilen
  nicht unnötig lang werden.

### Hinweise

- Eine RP-Makrozeile beweist keinen erfolgreichen Fähigkeitseinsatz.
- Passiver `TACTICAL_MASTERY`-Schlüssel ist nur erzählerisch abrufbar.
- `DEVASTATE` ist hier kein bestätigter eigenständig wirkbarer Zauber.
- Classic+/Forever-APIs, Ingame-Verhalten und Testläufe sind noch zu prüfen.
