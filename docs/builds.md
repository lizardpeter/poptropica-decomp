# Builds

Both packages are Flashpoint's curations of the web site, kept at the Internet Archive as
[poptropica-gamezips](https://archive.org/details/poptropica-gamezips). `target.toml` pins them by sha256; their sha1 also
matches the Archive's own listing.

| Build | What | Code |
|---|---|---|
| `as2` | The classic client, curation 1.2.0: 4,769 files, 3,368 movies with code | ActionScript 1 and 2 only |
| `as3` | The later client: 32,426 files. `game/` is new, the rest is the classic client again | ActionScript 3 in 142 movies, nearly all of the program in `game/Shell.swf` |

## Undoing Flashpoint's edits

Flashpoint changed some files so the game runs without its server, and kept the originals. `tools/fetch_originals.py` puts them
back and leaves Flashpoint's own folder out. The `origin` column of `analysis/inventory/<build>.tsv` says what each file is:

| Origin | Meaning | `as2` | `as3` |
|---|---|---:|---:|
| `package` | as found | 4,719 | 32,313 |
| `restored` | original put back in place of the edited copy | 27 | 41 |
| `edited` | Flashpoint's version, original not kept: `items/item3233.swf` (one eye state) | 1 | 1 |
| `server` | PHP pages. Stand-ins for the old web server, written or captured by Flashpoint, not the server's code | 22 | 71 |

The list of edits is Flashpoint's: `flashpoint/changes.txt` and `changesList.txt` in the package. For `package` files nothing
proves independently that they are what Poptropica served, only that Flashpoint does not claim to have changed them. The
`as3` notes describe edits in less detail, so an unlisted edit is more likely there.

## Same path, different file

Of the 4,673 files both packages have, 23 differ even with the originals put back. Some are edits
of one curation, others are real revisions of Poptropica's: for example the Early Poptropica scenes `sceneBalance`,
`sceneCommon` and `sceneJamestown`. They are in `analysis/swf/as3/`, which lists only movies that `as2` does not have.

## Not collected

- **Steam** (app 1813270, depot 1813271): said to have AS3 scenes that Flashpoint lacks. Needs a copy the owner bought.
- **Mobile (AIR)**, **Haxe/HTML5** and **Poptropica Worlds (Unity)**: other clients. Out of scope for now.
