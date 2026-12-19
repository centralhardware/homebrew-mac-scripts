# mac-scripts

Login-time automation for the MacBook, shipped as a `.pkg`.

| Piece | What it does |
|---|---|
| `tz-per-user.sh` + `me.tz-per-user` daemon | every 10 s sets the system timezone from the console user (`working` → Europe/Podgorica, `alex` → Asia/Kuala_Lumpur) |
| `wg-user-switch` + daemon | on every login or user switch, for any user: only the tunnels listed for that user in `/etc/mac-scripts.conf` stay up (`working: wg1`, `alex: wg0`, `*: wg1`; applied once per login or switch, manual changes are then left alone) |
| `me.focus.off` agent | in `working`: runs the "Work Focus" shortcut at login and "Work Focus Off" at logout (also restart / shutdown; not fast user switching). Any other user logging in also runs "Work Focus Off", as a fallback for a logout where it didn't get through. Log: `~/Library/Logs/work-focus.log` |
| `wgup` / `wgdown` fish functions | swap between wg0 and wg1 by hand |

## Install
```
brew install --cask centralhardware/mac-scripts/mac-scripts
```
Updates come with `brew upgrade` (asks for sudo, reinstalls the pkg, reloads the daemons).
`brew uninstall --cask mac-scripts` unloads everything and removes the files.

## Release
Push a tag `vX.Y.Z` → GitHub Actions builds `mac-scripts-vX.Y.Z.pkg`, attaches it to a release, and bumps `Casks/mac-scripts.rb`.

WireGuard configs (`/etc/wireguard`, or `/opt/homebrew/etc/wireguard`) hold keys and stay out of this repo.

## License

AGPL-3.0, see [LICENSE](LICENSE).
