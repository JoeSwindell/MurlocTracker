# MurlocTracker

**Count every murloc you kill. Mrglglglgl!**

MurlocTracker keeps a running tally of every murloc you send back to the sea, and celebrates
each one with a funny line in chat.

Built for **World of Warcraft: Forever**.

> **Alpha:** please report anything odd in the comments, especially murlocs it doesn't count.

## Features

- **Kill counter:** a small counter with a murloc icon that you can drag anywhere on screen.
- **A funny saying after every kill:** with your new total, for example
  *"Murloc #42. The coastline is getting quieter."* There are a dozen lines, and you never get
  the same one twice in a row.
- **Brag button:** click the counter and your character **yells** the count to everyone
  around, for example *"BEHOLD! 500 MURLOCS HAVE FALLEN BEFORE ME! THE SEA TREMBLES AT MY
  NAME!"* There are a dozen boastful lines.
- **Minimap button:** click to brag, right-click to show or hide the counter, drag to move it.
- **Stats on hover:** kills this session, kills across all your characters, the
  murlocs you kill most and your top zones.
- **Group kills count:** a murloc counts if it was fighting you or your group when it died, and
  it wasn't tapped by someone else.
- **Milestones:** a message every 100 kills.
- **Add your own murlocs:** target any mob and type `/murloc add` to count it.

## Where the saying goes

The saying is an **emote** by default, so players near you see it. Change it with `/murloc chat`:

| Setting | Where it goes |
|---|---|
| `emote` | Emote to players near you (default) |
| `say` | /say in dungeons and raids, emote everywhere else |
| `party` | Party chat (your own chat window when you're not in a group) |
| `guild` | Guild chat |
| `self` | Only your own chat window |
| `off` | No saying |

Outside dungeons and raids, WoW only lets addons use /say or /yell when you click something or
type a command. Kill sayings happen on their own, so `say` falls back to an emote in the open
world. Bragging works everywhere, because you click to do it.
If the game blocks automatic messages on a channel, MurlocTracker shows the kill sayings in your
own chat window instead and tells you.

## Commands

`/mt` works the same as `/murloc`.

| Command | What it does |
|---|---|
| `/murloc` | Show your stats in chat |
| `/murloc brag` | Yell your count (same as clicking the counter) |
| `/murloc show` / `hide` | Show or hide the counter |
| `/murloc minimap` | Show or hide the minimap button |
| `/murloc lock` / `unlock` | Lock the counter in place (or right-click it) |
| `/murloc add [name]` | Count a mob as a murloc (your target if no name) |
| `/murloc remove <name>` | Stop counting a name you added |
| `/murloc list` | List the names you added |
| `/murloc chat <setting>` | Choose where the kill saying goes |
| `/murloc announce` | Turn the 100-kill milestone message on or off |
| `/murloc reset confirm` | Reset this character's count |

## Notes

- Murlocs are recognized by name: anything with "Murloc", "Mur'gul" or "Mrgl" in it, the
  Bluegill, Greymist, Mirefin and Torn Fin tribes, Old Murk-Eye and Murkdeep. Missed one? Use
  `/murloc add` and let me know in the comments so the next version includes it.
- **Turn on enemy nameplates** (default key: V). MurlocTracker sees murlocs through their
  nameplates, your target, your focus and your mouse, so with nameplates on it also counts the
  ones you kill without targeting them, for example with area spells.
- Murlocs tapped by another player (grey name) don't count.

Free, no automation, nothing paywalled. Feedback and bug reports are welcome in the comments.
