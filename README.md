<div align="center">
  <img src=".github/banner.png" alt="Pigeon Point" width="100%" />

  <h1>Pigeon Point</h1>

  <p><strong>Point your finger where you look on B, with GTA Online's own pointing animation, synced for everyone.</strong></p>

  <p>
    <a href="https://github.com/pigeon-studios-uk/pigeon-point/releases/latest"><img src="https://img.shields.io/github/v/release/pigeon-studios-uk/pigeon-point?label=release&color=2ea043" alt="Latest release" /></a>
    <a href="LICENSE.md"><img src="https://img.shields.io/badge/licence-Pigeon%20Studios%20Free-6f42c1" alt="Licence: Pigeon Studios Free Licence" /></a>
    <a href="https://discord.gg/2NFVWEUmDF"><img src="https://img.shields.io/badge/support-Discord-5865F2?logo=discord&logoColor=white" alt="Discord support" /></a>
    <img src="https://img.shields.io/badge/FiveM-resource-F40552" alt="FiveM resource" />
  </p>

  <p>
    <a href="https://github.com/pigeon-studios-uk/pigeon-point/releases/latest"><strong>Download</strong></a> ·
    <a href="https://pigeonstudios.co.uk/free/pigeon-point/">Website</a> ·
    <a href="#installation">Install</a> ·
    <a href="#configuration">Configure</a> ·
    <a href="CHANGELOG.md">Changelog</a> ·
    <a href="https://discord.gg/2NFVWEUmDF">Support</a>
  </p>
</div>

---

## Contents

- [Overview](#overview)
- [Features](#features)
- [Requirements](#requirements)
- [Installation](#installation)
- [Updating](#updating)
- [Configuration](#configuration)
- [Localisation](#localisation)
- [Commands and exports](#commands-and-exports)
- [How it works](#how-it-works)
- [Update checker](#update-checker)
- [Performance](#performance)
- [Security](#security)
- [Troubleshooting](#troubleshooting)
- [FAQ](#faq)
- [Support](#support)
- [Contributing](#contributing)
- [Licence](#licence)
- [Credits](#credits)

## Overview

Pigeon Point is a free resource by [Pigeon Studios](https://pigeonstudios.co.uk) that lets players point. "That one, over there": directing traffic, picking someone out of a line-up, showing the way. GTA Online has a pointing animation, but FiveM servers don't get it on a key.

Press B and the character points their finger where the camera is looking. The arm follows the camera up, down and around, lowers a little when something's in the way, and everyone sees it. Press B again to stop, or set it to point only while the key is held.

## Features

- **One key.** B by default, which players can change in GTA's key bindings, or `/point`.
- **Points where you look.** The arm follows the camera, in third person and first person.
- **GTA Online's own animation.** The real pointing move network, synced by the game for everyone.
- **Toggle or hold.** Press to start and stop, or point only while the key is held.
- **Out of the way.** The weapon is put away while pointing and comes back after.
- **Shares B with a seatbelt.** It does nothing in vehicles, so the same key can do up a seatbelt there.
- **23 languages.** Follows ox_lib's language, or set your own.
- **Standalone.** No framework or other resources needed.

## Requirements

| Requirement | Version | Notes |
|---|---|---|
| FXServer | A [recommended artifact](https://runtime.fivem.net/artifacts/) | |
| [ox_lib](https://github.com/communityox/ox_lib) | Optional | Used for the language if it's running |

**Frameworks:** none needed. It works the same on standalone and vMenu servers, ESX Legacy, QBCore, Qbox and ox_core.

## Installation

1. **Download** `pigeon-point.zip` from the [latest release](https://github.com/pigeon-studios-uk/pigeon-point/releases/latest). Don't use the green **Code** button; release zips are the tested builds.
2. **Extract** it into your server's `resources` folder. The folder must be called `pigeon-point`.
3. **Start it** by adding this to `server.cfg`, after ox_lib if you use it:

   ```cfg
   ensure pigeon-point
   ```

4. **Configure** it in `configuration/config.lua` if you want to change anything. The defaults work as they are.
5. **Restart** your server. The console shows one line from the update checker:

   ```text
   [Pigeon Studios] Pigeon Point v1.0.0 is up to date.
   ```

## Updating

1. Read the [changelog](CHANGELOG.md) for every version between yours and the latest, especially any **Upgrade notes**.
2. Back up your `configuration/` and `locales/` folders.
3. Replace the `pigeon-point` folder with the new release.
4. Copy your changed settings into the new `configuration/config.lua`. Don't copy the old file over the new one; new versions can add settings.
5. Restart the resource.

## Configuration

All settings are in `configuration/config.lua`, each explained by a comment next to it.

| Setting | Default | What it does |
|---|---|---|
| `Config.Locale` | `'auto'` | The language of the key binding's name. `'auto'` follows ox_lib's; or a code such as `'de'` (see [Localisation](#localisation)) |
| `Config.Key` | `'B'` | The default key. Players can change it in GTA's key bindings |
| `Config.Command` | `'point'` | The command, which the key runs |
| `Config.Mode` | `'toggle'` | `'toggle'`: press to start, press again to stop. `'hold'`: point while the key is held |

## Localisation

Pigeon Point comes in 23 languages: `en` English, `cs` Czech, `da` Danish, `de` German, `es` Spanish, `et` Estonian, `fi` Finnish, `fr` French, `hr` Croatian, `hu` Hungarian, `id` Indonesian, `it` Italian, `nl` Dutch, `no` Norwegian, `pl` Polish, `pt` Portuguese, `pt-br` Brazilian Portuguese, `ro` Romanian, `sl` Slovenian, `sv` Swedish, `tr` Turkish, `zh-cn` Simplified Chinese and `zh-tw` Traditional Chinese. They're the languages ox_lib ships, so your server may already have one set.

With `Config.Locale = 'auto'` (the default), it uses ox_lib's language, so one line in `server.cfg` sets it for this and every other resource that follows ox_lib:

```cfg
setr ox:locale "de"
```

Use `setr`, not `set`, so players' games get it too. Without it, or for a language that isn't in `locales/`, the text is English. To choose a language for this resource only, set `Config.Locale` to its code, such as `'fr'` or `'pt-br'`.

The only text is the key binding's name in GTA's settings, which is set the first time a player joins, in the language the server had then. Chinese text can show as blank in GTA's own text, such as its notifications, because GTA only loads its Chinese font when the game itself is set to Chinese. ox_lib's notifications show every language.

Every file was checked for missing text and placeholders, but not every translation has been read by a native speaker yet. If something reads wrong, please send a fix; see [Contributing](#contributing). To add a language, copy `locales/en.lua` to a new file named with the language's code (such as `ja.lua`), change `Locales.en` at the top to match (`Locales.ja`), and translate the text in quotes.

## Commands and exports

### Commands

| Command | Who | What it does |
|---|---|---|
| `/point` | Everyone | Start pointing, or stop. The B key runs it |

With `Config.Mode = 'hold'`, the key runs `+point` when pressed and `-point` when let go instead.

### Exports

Client exports, for other resources in the player's game:

```lua
-- True while the player is pointing.
local pointing = exports['pigeon-point']:IsPointing()

-- Stop pointing, for example before playing another animation.
exports['pigeon-point']:Stop()
```

## How it works

When the player presses the key on foot, the resource loads GTA Online's pointing animations (`anim@mp_point`), puts the weapon away and starts the pointing move network (`task_mp_pointing`), the same one GTA Online uses.

Every frame while pointing, it tells the move network where the camera is looking: the pitch (up and down, from 70° below to 42° above) and the heading (all the way around), and whether the view is first person. It also checks a short way in front of the shoulder, and when something is right there, such as a wall, it tells the network the arm is blocked so it lowers instead of going through.

Pointing stops when the player presses the key again (or lets go, with `'hold'`), gets into a vehicle, swims, falls, climbs, ragdolls or dies, or another animation takes over. The weapon is then shown again. Move networks are synced by the game, so everyone sees where the player points.

## Update checker

When it starts, Pigeon Point checks our public [version registry](https://github.com/pigeon-studios-uk/pigeon-versions) once and prints one line in the server console saying whether it's up to date. If there's an update, it shows what's new and where to get it. The check is a single request to GitHub and sends nothing about your server or players.

Control it for every Pigeon Studios resource at once in `server.cfg`:

```cfg
set pigeon_update_check "on"      # default: one line per resource
set pigeon_update_check "quiet"   # only when there's an update or a problem
set pigeon_update_check "off"     # never check
```

## Performance

Nothing runs while the player isn't pointing, apart from the key binding. While pointing, it reads the camera and does one short collision check each frame, which costs next to nothing. Nothing runs on the server apart from the update check at start-up.

## Security

- It runs only in each player's own game and only changes their own character.
- It has no network events, so there is nothing other players or the server can send it. The exports can only be called by resources in the player's own game.
- The only network request is the update check at start-up, from the server to GitHub. It sends nothing about your server or players.

Found a problem? Please don't open a public issue. Use the **Report a vulnerability** button in this repository's **Security** tab, or follow our [Security Policy](https://github.com/pigeon-studios-uk/.github/blob/main/SECURITY.md).

## Troubleshooting

**Nothing happens when I press B.**
Check the key in **Settings → Key Bindings → FiveM → Point**; if another resource uses B on foot, change one of them. Try `/point`. Pointing only works on foot, not swimming, falling or climbing.

**Pointing stops by itself.**
Another animation started, for example from an emote menu or a phone, which takes over from pointing. Press B again afterwards.

**B also does my seatbelt.**
That's fine: pointing does nothing in vehicles, and seatbelts only work in them.

**The text is in the wrong language.**
Check `setr ox:locale` in `server.cfg` (with `setr`, not `set`), or set `Config.Locale` to the language's code.

**The console says "isn't in the version registry" or "couldn't check for updates".**
Your server couldn't reach GitHub, or the check is blocked by a firewall. The resource works normally either way. Turn the check off with `set pigeon_update_check "off"`.

## FAQ

**Is it really free?**
Yes. Use it on as many servers as you like, including ones that take donations. You just can't reupload, resell or bundle it. See [Licence](#licence).

**Does it work on standalone and vMenu servers?**
Yes. It needs no framework at all, and works alongside vMenu.

**Can I point in a vehicle?**
No. GTA's pointing animation is made for on foot.

**Does it work with my emote menu?**
Yes. They're separate. Playing an emote ends pointing.

**Can I hold B instead of pressing it twice?**
Yes. Set `Config.Mode = 'hold'`. Players who already joined keep the old binding until they set B again in GTA's key bindings.

## Support

Read [Troubleshooting](#troubleshooting) first, then ask in the support channels of our [Discord](https://discord.gg/2NFVWEUmDF). Please include your Pigeon Point version, FXServer artifact and any errors from the console (F8 in game). See [Getting help](https://github.com/pigeon-studios-uk/.github/blob/main/SUPPORT.md).

Found a bug? Open a [bug report](https://github.com/pigeon-studios-uk/pigeon-point/issues/new/choose).

## Contributing

Fixes, improvements and translations are welcome. Please read the [contributing guide](https://github.com/pigeon-studios-uk/.github/blob/main/CONTRIBUTING.md) first, and open a feature request before working on anything big.

## Licence

Pigeon Point is free to use under the **[Pigeon Studios Free Licence](LICENSE.md)**.

- ✅ Use it on any number of servers, including monetised ones
- ✅ Change it for your own servers
- ✅ Show it in videos and streams
- ❌ Don't reupload, share or mirror the files; link to this repository instead
- ❌ Don't sell it, bundle it in packs, or put it behind escrow
- ❌ Don't remove the credits

This summary isn't the licence; [LICENSE.md](LICENSE.md) is. Third-party components are listed in [NOTICE.md](NOTICE.md).

## Credits

Made by [Pigeon Studios](https://pigeonstudios.co.uk). Thanks to everyone who has contributed fixes and translations; see the [changelog](CHANGELOG.md).

<sub>Not affiliated with or endorsed by Rockstar Games, Take-Two Interactive or Cfx.re.</sub>
