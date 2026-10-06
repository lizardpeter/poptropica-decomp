# Online corpus sources

Verified on 2026-10-06.

## Flashpoint preservation packages

Flashpoint's Legacy Poptropica Support documentation publishes two game-data packages:

- **AS2 / classic Poptropica** — approximately 215 MB.
  - Source: Internet Archive, identifier `poptropica-gamezips`.
  - Gamezip: `AS2/83e1b5e7-4282-4bbd-868e-dcfa965e4abf.zip`.
- **AS3 / later Flash Poptropica** — approximately 629 MB.
  - Source: MEGA link published by Flashpoint's support documentation.
  - Flashpoint states this AS3 package is newer than the copy bundled with Flashpoint 11.1.

Flashpoint's guide also states that by Infinity 12 both AS2 and AS3 were available directly through Flashpoint. Current Flashpoint should therefore be treated as another acquisition route, but exact hashes must be recorded after download because preservation packages may be revised.

## Steam Poptropica

Steam app: `1813270`
Depot: `1813271`

The public depot manifest dated 2024-03-11 reports:

- 47,282 files
- 938.15 MiB of enumerated file content / 1.49 GiB depot size on disk
- 26,228 SWF files (269.95 MiB)
- 17,084 XML files (16.86 MiB)
- 2,214 MP3 files (347.21 MiB)
- 1 AIR package (45.52 MiB)
- 1,404 PNG files
- 192 JPG files
- 7 FLV files
- executables and DLLs

The Steam build is therefore a high-value AS3-era reference corpus and should be compared against Flashpoint rather than treated as interchangeable with it.

## Browser preservation

Poptropica.love is a 2026 browser preservation project described as being ported from Flashpoint's Poptropica. It includes most AS2 and AS3 classic islands, but it also adds its own account/server behavior. Use it as a behavioral comparison target, not as canonical original-client evidence.

## Acquisition priority

1. Flashpoint AS2 gamezip
2. Flashpoint AS3 gamezip
3. Steam depot 1813271 (legitimate owned copy)
4. Current Flashpoint on-demand Poptropica data for diffing
5. Browser caches / archived official files
6. AIR/mobile packages
7. Haxe-era assets
8. Poptropica Worlds / Unity as a separate lineage

For every acquired package, record SHA-256 before extraction and retain package-level provenance.
