# Uploading MurlocTracker 0.1.2 to CurseForge

## 1. Create the project (first time only)
CurseForge → Authors → Create Project → World of Warcraft → Addons.

| Field | Value |
|---|---|
| Name | MurlocTracker |
| Summary | Counts every murloc you kill, cracks a joke in chat for each one, and lets you yell your total. Mrglglgl! |
| Main category | Achievements |
| Additional categories | Combat or Miscellaneous (optional) |
| License | All Rights Reserved (or MIT if you want others to reuse the code) |
| Avatar | `curseforge-icon.png` |
| Description | paste `curseforge-description.md` (set the editor to Markdown) |

## 2. Upload the file
Project → Files → Upload File.

| Field | Value |
|---|---|
| File | `MurlocTracker-0.1.2.zip` |
| Display name | MurlocTracker 0.1.2 |
| Release type | **Alpha** |
| Game version | WoW Forever 1.60.1 |
| Changelog | paste `CHANGELOG.md` (type: Markdown) |

## 3. Relations
None. MurlocTracker has no dependencies.

## 4. After it's approved
- Alpha files aren't shown to people who only take Release files. Friends need to set
  MurlocTracker to "Alpha" in the CurseForge app (right-click → Release Type → Alpha), or you
  can send them the zip directly.
- Watch the comments for murlocs it doesn't count. Add their names to `BUILTIN_KEYWORDS` or
  `BUILTIN_NAMES` in `Core.lua` for the next version, and bump the version when you do.
