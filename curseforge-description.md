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
- **Minimap button:** click to brag, right-click for options, drag to move it.
- **Stats on hover:** kills this session, kills across all your characters, the
  murlocs you kill most and your top zones.
- **Group kills count:** a murloc counts if it was fighting you or your group when it died, and
  it wasn't tapped by someone else.
- **Milestones:** a message every 100 kills.
- **Options window:** every setting in one window, opened by right-clicking the counter or the
  minimap button.

## Options window

Everything is set in an options window, no typing needed. Open it by **right-clicking the counter
or the minimap button**, from **Options → AddOns → MurlocTracker**, or with `/murloc` (`/mt`).

- **Display:** show or hide the counter, lock it in place, show or hide the minimap button.
- **Kill sayings:** where the line after each kill goes: an emote to players near you (default),
  say, party chat, guild chat, only your own chat window, or off.
- **How often:** say it after every kill, every 10 kills or every 100 kills.
- **Milestones:** turn the message every 100 kills on or off.
- **Extra murlocs:** type a name or click **Add my target** to count a mob MurlocTracker missed, and
  remove names from the list.
- **Yell my count!** and **Reset this character's count** (it asks first).

Outside dungeons and raids, WoW only lets addons use /say or /yell when you click something.
Kill sayings happen on their own, so "Say" falls back to an emote in the open world. Bragging
works everywhere, because you click to do it. If the game blocks automatic messages on a
channel, MurlocTracker shows the kill sayings in your own chat window instead and tells you.

## Notes

- Murlocs are recognized by name: anything with "Murloc", "Mur'gul" or "Mrgl" in it, the
  Bluegill, Greymist, Mirefin and Torn Fin tribes, Old Murk-Eye and Murkdeep. Missed one? Add it in
  the options window and let me know in the comments so the next version includes it.
- **Turn on enemy nameplates** (default key: V). MurlocTracker sees murlocs through their
  nameplates, your target, your focus and your mouse, so with nameplates on it also counts the
  ones you kill without targeting them, for example with area spells.
- Murlocs tapped by another player (grey name) don't count.

Free, no automation, nothing paywalled. Feedback and bug reports are welcome in the comments.
