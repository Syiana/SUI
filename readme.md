# SUI

A minimalistic, modular enhancement of the World of Warcraft interface with an intuitive configuration menu.

## Features

- Enhanced WoW interface
- Intuitive and powerful configuration menu
- Minimalistic and modular

## Quick start

Type `/SUI` into your chat and hit enter to open the configuration menu.

## Issues and help

- Found something that is clearly wrong, or got an error? [Post an issue](https://github.com/Syiana/SUI/issues/new/choose).
- Join the [Discord community](https://discord.gg/GBdV2DBm6w) to talk, get help and discuss everything about SUI.

## Support

If you want to help with development without writing code yourself, you can donate via PayPal. You can also follow
[Syiana on Twitch](https://www.twitch.tv/syiana).

<p>
  <a href="https://www.paypal.com/donate/?return=https://www.curseforge.com/projects/283939&amp;cn=Add+special+instructions+to+the+addon+author%28%29&amp;business=suiaddon%40gmail.com&amp;bn=PP-DonationsBF:btn_donateCC_LG.gif:NonHosted&amp;cancel_return=https://github.com/Syiana/SUI/&amp;lc=US&amp;item_name=SUI+%28from+github.com%29&amp;cmd=_donations&amp;rm=1&amp;no_shipping=1&amp;currency_code=EUR"><img src="https://i.imgur.com/Ugdh5p9.png" alt="Donate via PayPal" width="48" height="48" /></a>
  <a href="https://discord.gg/GBdV2DBm6w"><img src="https://i.imgur.com/TMEOSOY.png" alt="Discord" width="48" height="48" /></a>
  <a href="https://www.twitch.tv/syiana"><img src="https://i.imgur.com/2x5x5wx.png" alt="Twitch" width="48" height="48" /></a>
</p>

## Supported clients

SUI picks its table of contents by client. Libraries and file lists differ per client; modules are switched per client in
`Core/Compat.lua`.

| Client | TOC |
|---|---|
| Retail | `SUI_Mainline.toc` |
| Forever | `SUI_Mainline.toc` (same modern UI code, Interface 16001) |
| Classic Era, Hardcore, Season of Discovery | `SUI_Vanilla.toc` |
| TBC Classic | `SUI_TBC.toc` |
| MoP Classic | `SUI_Mists.toc` |
| Wrath, Cataclysm | `SUI_Classic.toc` |

Retail and Forever run every module. All other clients run in a guarded mode:

- Modules written for Blizzard's retail frames are not available: the retail `Skins.*` (except the Details and Bartender
  skins), the retail `UnitFrames.*` modules, `Chat.Quickjoin` and the arena modules.
- Any module that errors while enabling is switched off. The error is stored in
  `SUIDB.global.compat.failures[client][module]` so it can be reported, and SUI prints one chat line only when a module had to be switched off.
- The classic clients use classic-style unit frames, so `UnitFrames.Legacy` applies the same options (bar texture, class
  colour, PvP badge, hit indicator, dark frame art) to them. `Skins.Legacy` darkens the tooltip border, the action bar art
  with its end caps, the bag buttons and the minimap ring.
- Options that only make sense on retail (frame style, class bar, corner icon, personal bar, target aura layout, expansion
  button, arena options) are hidden on the classic clients.
- Classic Era and TBC Anniversary are the clients these modules were written and first tried on. MoP, Wrath and Cataclysm
  use the same code but have not been run yet.

### Compatibility commands

| Command | Effect |
|---|---|
| `/suicompat` | Shows the state of the current client |
| `/suicompat on <module or group>` | Forces a module or group on |
| `/suicompat off <module or group>` | Forces a module or group off |
| `/suicompat reset` | Clears all forced settings and the recorded errors of this client |

Run `/reload` after changing a module.

Several compatibility fixes for Forever were adapted from the Forever port by MarakaWau.

## Add custom fonts and textures

1. Open `World of Warcraft/_retail_/Interface/AddOns/SUI/Media/`.
2. Put your texture file into `Textures/Status/` and your font file into `Fonts/`.
3. Register it in `Media/Media.lua`.
4. Restart the game. `/reload` does not pick up newly added files.

**Texture** - add after the other `LSM:Register("statusbar", ...)` lines:

```lua
LSM:Register("statusbar", "YourTextureName", status .. "YourTextureName.blp")
```

**Font** - add after the other `LSM:Register("font", ...)` lines:

```lua
LSM:Register("font", "YourFontName", path .. "Fonts\\YourFontName.ttf", western)
```
