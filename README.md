# pogue-data

Files that [wine-pogue](https://github.com/geoffwoollams/wine-pogue) and [Pogue](https://github.com/geoffwoollams/pogue) download on players' machines, kept apart from their own releases so that updating them never needs a new wine-pogue or Pogue release and never becomes wine-pogue's "latest" release.

- **DOSBox-X** (`dosbox-x-*` releases, up to pogue5; newer ones are in [dosbox-x-pogue](https://github.com/geoffwoollams/dosbox-x-pogue/releases)): wine-pogue's own build of [DOSBox-X](https://dosbox-x.com) for DOS games, with [FluidSynth](https://www.fluidsynth.org) and the [GeneralUser GS](https://schristiancollins.com/generaluser.php) soundfont. Each archive has its licences in `dosbox-x/LICENSES`.
- **[`downloads.txt`](downloads.txt)**: which file wine-pogue downloads, its SHA-256 and the addresses to try. wine-pogue reads it from here (at most once a day); releases before pogue17 read the copy in [wine-pogue](https://github.com/geoffwoollams/wine-pogue/blob/main/downloads.txt), which is kept the same. Every download is checked against its SHA-256 before it is used.
- **[`knownapps.json`](knownapps.json)**: the games Pogue knows, by their program's SHA-256 or Store package name: their name, default options, notes and pictures (in [`art/`](art)). Pogue fetches it each time its library opens and matches every Windows, Windows 3.x and DOS game set up in it, and every Store app by its package name, so a DOS game's `GAUNTLET.EXE` shows as "Gauntlet II" with its icon. What a player changed themselves (a name, an option, an icon) is never replaced.
- **[`patches/`](patches)**: Pogue's own patches for console games, such as a higher frame rate for a game that has no other patch for it, in a folder for each console. Pogue downloads them beside the public ones and shows them among a game's patches; none is on until a player chooses it.

## Licence

The lists, the patches and the text here are under the GPL 3.0 or later ([LICENSE](LICENSE)). The pictures in `art/` belong to the games' owners,
and the files in the releases keep their own licences.

One term is added under section 7(b) of the GPL 3: the attribution **"Based on pogue-data by Geoff Woollams,
https://github.com/geoffwoollams/pogue-data"** must be kept in every copy, modified version and work based on it. [NOTICE](NOTICE)
says where.
