# MurlocTracker 0.1.4

## Fixed
- The "blocked from an action only available to the Blizzard UI" popup at login. WoW: Forever
  doesn't let addons read the combat log, and MurlocTracker was asking for it. That also meant no
  kills were counted.
- Kills are now counted by watching the murlocs you can see: their nameplates, your target, your
  focus and the mob under your mouse. A murloc counts when it dies after it was fighting you or your
  group and its name wasn't grey (tapped by someone else).

## Changed
- **Turn on enemy nameplates** (default key: V) so murlocs you kill without targeting them, for
  example with area spells, are counted too.
- Killing blows are no longer counted. The game doesn't tell addons who landed the killing blow
  without the combat log.

# MurlocTracker 0.1.3

## Fixed
- No more "blocked from an action only available to the Blizzard UI" popup over and over. The game
  doesn't let addons send automatic chat messages on some channels, which the kill saying did.
  When that happens, MurlocTracker now sends kill sayings on that channel to your own chat window
  instead and tells you once. Party and guild chat may still work: `/murloc chat party`. Picking a
  channel with `/murloc chat` tries it again.
- If the game ever blocks something else, MurlocTracker says what it was in chat.

# MurlocTracker 0.1.2

## New
- **Minimap button** with the murloc icon. Click it to yell your count, right-click to show or
  hide the counter, and drag it to move it around the minimap. Hover over it for your stats.
- `/murloc minimap` shows or hides the minimap button.

# MurlocTracker 0.1.1

## New
- **Brag button:** click the counter to yell your murloc count to everyone nearby, with one of
  12 shamelessly boastful lines. `/murloc brag` does the same. There's a 10-second cooldown so
  you don't spam.
- The count on the counter is bigger.

## Changed
- Left-click on the counter now brags. Right-click still locks and unlocks it, and dragging
  still moves it.

# MurlocTracker 0.1.0

First release.

## Features
- Counts every murloc that dies after you, your pet or your group hit it. Killing blows that
  you or your pet land are counted separately.
- A small counter you can move, with a murloc icon. Hover over it to see killing blows, kills
  this session, kills on all your characters, the murlocs you kill most and your top zones.
- A random funny saying with your new total after every kill. It goes out as an emote by
  default. Use `/murloc chat` to send it to party, guild, only your own chat window, or nowhere.
- A milestone message every 100 kills.
- Murlocs are found by name ("Murloc", "Mur'gul", Bluegill, Greymist, Mirefin, Torn Fin, Old
  Murk-Eye and others). Use `/murloc add` to count any other mob as a murloc.
- Commands: `/murloc` (or `/mt`) with `show`, `hide`, `lock`, `unlock`, `add`, `remove`,
  `list`, `chat`, `announce`, `reset confirm`.

## Known limits
- WoW doesn't let addons use /say or /yell outside dungeons and raids. If you pick `say`, the
  saying goes out as an emote in the open world.
- A murloc counts if your group hit it, even if another player tagged it first.
