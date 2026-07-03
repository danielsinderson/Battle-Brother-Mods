# The Mentors Origin

A starting-origin mod for [Battle Brothers](https://battlebrothersgame.com/).

## Features

Adds a new starting scenario, **The Mentors**. It borrows the "living world"
idea from [Sato's Established Company](https://github.com/jcsato/sato_established_company_mod)
origin — a randomized world state with your company's history already written
into faction relations, renown, mood, food, tools and coin — but it fixes the
one thing that is *not* random: who you start with.

Every Mentors campaign begins with **four brothers**:

- **Two mentors** — veteran combat backgrounds (sellsword, hedge knight,
  retired soldier, raider, and the like), each guaranteed to start at **level 3**
  with **decent talent stars** and **no permanent injuries**. These are the men
  who have already survived a war.
- **Two students** — lowborn backgrounds (farmhand, poacher, ratcatcher, …) at
  **level 1**, but each guaranteed **excellent potential**: a strong spread of
  talent stars (two three-star talents plus a two-star) in generally useful,
  melee-leaning attributes. Raw, but the kind of raw that veterans dream of
  shaping.

The fantasy: forge the students in the fire the mentors already walked out of.

Everything else about the start — the settlement you spawn near, the friendly
and hostile factions, your renown and coin, starting food and tools, and a
themed intro event — stays randomized in the spirit of Established Company, so
no two Mentors campaigns feel quite the same.

### Notes on the starting brothers

- The mentors' two level-ups are left **pending** (the same approach Established
  Company uses): you resolve them yourself from the character screen, and their
  decent talent stars steer those rolls toward strong attributes. If a brother
  shows a level-up chevron on turn one, that is expected.
- Because you begin with four capable brothers instead of the usual band of
  cheap hires, starting coin is lean — a deliberate trade-off for the stronger,
  larger roster.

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
`dist/the_mentors_origin_<version>.zip`. Battle Brothers loads raw `.nut`
scripts directly, so no compiler is needed — you only need the `zip` utility.

**Windows:** run `build.bat`. As written it invokes the modkit's
`masscompile.bat` to pre-compile the scripts (edit `modkitdir` to point at your
modkit `bin` folder first). If you don't have the modkit, you can skip that step
and simply compress the `scripts` folder into a `.zip` whose root entry is
`scripts\`.

## Credits

- Built on the excellent [Established Company origin](https://github.com/jcsato/sato_established_company_mod)
  by **Sato**, which supplies the randomized world- and company-state design
  that The Mentors reuses. The starting-roster concept and the mentor/student
  code are original to this mod.
