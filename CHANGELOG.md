# MurlocTracker 0.1.11

## Changed
- First version uploaded to CurseForge automatically. It has everything since 0.1.2: the
  options window (right-click or Shift-click the counter or minimap button), kill sayings shown
  as big text and in your chat window every 1, 10 or 100 kills, 62 kill sayings and 62 brags,
  and the fix for the "blocked from an action only available to the Blizzard UI" popup.

# MurlocTracker 0.1.10

## Changed
- New versions are now uploaded to CurseForge automatically, so the CurseForge app gets
  updates at the same time as GitHub. No changes in the game.

# MurlocTracker 0.1.9

## Fixed
- The "blocked from an action only available to the Blizzard UI" popup after kills. WoW: Forever
  doesn't let addons send chat messages on their own, and the kill saying was sent as an emote.
  Kill sayings are now only shown to you, so it can't happen again.

## Changed
- Kill sayings show in your chat window and as big text in the middle of your screen. In the
  options you can pick one of them or turn them off. The emote, party and guild choices are
  gone.
- Shift-clicking the counter or the minimap button also opens the options window.
- Bragging still yells your count to everyone, because you click to do it.

# MurlocTracker 0.1.8

## Removed
- The **Say** choice for kill sayings. WoW doesn't let addons use /say for messages they send on
  their own. If you had picked Say, kill sayings now go out as an emote.

# MurlocTracker 0.1.7

## New
- 50 more kill sayings and 50 more brags, for 62 of each. You'll hear the same line a lot less
  often.

# MurlocTracker 0.1.6

## New
- **How often** in the options window, under Kill sayings: say a funny line after every kill,
  every 10 kills or every 100 kills. Every kill is the default.

# MurlocTracker 0.1.5

## New
- **Options window.** Every setting now has a checkbox, button or list instead of a typed
  command:
  - show or hide the counter, lock it, show or hide the minimap button
  - where kill sayings go (emote, say, party, guild, only your chat window, or off)
  - the message every 100 kills
  - extra murloc names: type one or click **Add my target**, and remove them from the list
  - **Yell my count!**, and **Reset this character's count** with a confirmation
- Your kill totals are shown at the top of the window.

## Changed
- Right-clicking the counter or the minimap button opens the options window. Lock the counter
  in the options.
- `/murloc` and `/mt` open the options window. It's also in Options → AddOns → MurlocTracker.
  The old typed settings commands are gone.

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
