# Uploading MurlocTracker 0.1.11 to CurseForge

## 1. Create the project (first time only)
CurseForge → Authors → Create Project → World of Warcraft → Addons.

| Field | Value |
|---|---|
| Name | MurlocTracker |
| Summary | Counts every murloc you kill, cracks a joke for each one, and lets you yell your total. Mrglglgl! |
| Main category | Achievements |
| Additional categories | Combat or Miscellaneous (optional) |
| License | All Rights Reserved (or MIT if you want others to reuse the code) |
| Avatar | `curseforge-icon.png` |
| Description | paste `curseforge-description.md` (set the editor to Markdown) |

## 2. Upload the file
Project → Files → Upload File.

| Field | Value |
|---|---|
| File | `MurlocTracker-0.1.11.zip` |
| Display name | MurlocTracker 0.1.11 |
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

## Automatic packaging

The repository is set up for automatic packaging, the same way as AuctionSuite. Two ways:

**Locally:** `python tools/package.py` checks everything (Lua compiles with LuaJIT, the TOC has a
version, no BOMs, every file the TOC lists exists), then writes `dist/MurlocTracker-<version>.zip`.
`--check-only` skips the zip.

**On GitHub** (`.github/workflows/release.yml`, using the BigWigs packager and `.pkgmeta`):
1. Bump `## Version` in `MurlocTracker/MurlocTracker.toc` (and `MT.VERSION` in `Core.lua`), add
   the release notes at the top of `CHANGELOG.md`, and commit.
2. Tag and push the tag, for example `git tag v0.1.11` then `git push origin v0.1.11`.
3. The workflow runs the checks, builds the zip and attaches it to a GitHub release, with only the
   newest `CHANGELOG.md` section as the release notes. Tags with "alpha" or "beta" in them are
   marked as such.

To upload to CurseForge automatically as well, add `## X-Curse-Project-ID: <id>` to
`MurlocTracker/MurlocTracker.toc` (the ID is on the project page once it is approved), and add a
repository secret `CF_API_KEY` (or `CURSEAPI`) with an API token from https://legacy.curseforge.com/account/api-tokens.
For Wago: `## X-Wago-ID: <id>` and a `WAGO_API_TOKEN` secret. Without them those uploads are skipped.
