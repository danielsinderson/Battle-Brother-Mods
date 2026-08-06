# The Mentors Origin

Adds a new starting scenario, **The Mentors** that borrows extensively from [Sato's Established Company](https://github.com/jcsato/sato_established_company_mod) origin, and that starts with two combat backgrounds at level three and two miscellaneous backgrounds with excellent growth potential. The idea is you start with one combat mentor/mentee pair and one ranged mentor/mentee pair.

Everything else about the start is random: faction relationships, starting supplies and money, etc.


## Requirements

1. [Modding Script Hooks](https://www.nexusmods.com/battlebrothers/mods/42) (v19 or later)

## Installation

1. Build the mod (see below) or download a release `.zip`.
2. Without extracting it, drop `the_mentors_origin_*.zip` into your game's
   `data` directory:
   - Steam: `.../steamapps/common/Battle Brothers/data`
   - GOG: `.../GOG Galaxy/Games/Battle Brothers/data`
   - Steam on Linux/Proton: `~/.steam/steam/steamapps/common/Battle Brothers/data`
3. Start a new campaign — "The Mentors" appears in the origin list.

## Uninstallation

Remove `the_mentors_origin_*.zip` from your `data` directory. Like Established
Company, this is save-game safe for campaigns started with other origins.

## Building

**Linux / macOS:** run `./build.sh`. It zips the `scripts/` folder into
`dist/the_mentors_origin_<version>.zip`.

**Windows:** run `build.bat`.

## Credits

- [Established Company origin](https://github.com/jcsato/sato_established_company_mod)
  by **Sato** supplies the randomized world state and company state.