# mac-scripts

Login-time automation for the MacBook, shipped as a `.pkg`.

| Piece | What it does |
|---|---|
| `tz-per-user.sh` + `me.tz-per-user` daemon | every 10 s sets the system timezone from the console user (`working` → Europe/Podgorica, `alex` → Asia/Kuala_Lumpur) |
| `wg-user-switch` + daemon | on every login or user switch, for any user: only the tunnels listed for that user in `/etc/mac-scripts.conf` stay up (`working: wg1`, `alex: wg0`, `*: wg1`; applied once per login or switch, manual changes are then left alone) |
| `me.focus.off` agent | in `working`: runs the "Work Focus" shortcut at login and "Work Focus Off" at logout (also restart / shutdown; not fast user switching). Any other user logging in also runs "Work Focus Off", as a fallback for a logout where it didn't get through. Log: `~/Library/Logs/work-focus.log` |
| `wgup` / `wgdown` fish functions | swap between wg0 and wg1 by hand |
| `userbot` / `claudesrv` fish functions | `userbot [since]`: follow the userbot's docker logs; `claudesrv [session]`: attach to the tmux session on the Claude server (both need wg0) |
| `wireguard/wg0.conf`, `wg1.conf` + `wg-keychain` | the tunnel configs, without keys: `PostUp` takes them from the System keychain |

Fish functions go to `/usr/local/share/fish/vendor_functions.d`, so every user gets them; a copy with the same name in `~/.config/fish/functions` wins over the shipped one.

## Install
```
brew install --cask centralhardware/mac-scripts/mac-scripts
```
Updates come with `brew upgrade` (asks for sudo, reinstalls the pkg, reloads the daemons).
`brew uninstall --cask mac-scripts` unloads everything and removes the files.

## Release
Push a tag `vX.Y.Z` → GitHub Actions builds `mac-scripts-vX.Y.Z.pkg`, attaches it to a release, and bumps `Casks/mac-scripts.rb`.

## WireGuard keys
The configs here have no keys. The pkg installs them into `/etc/wireguard` (or `/opt/homebrew/etc/wireguard`)
when a tunnel's config is missing, and on upgrade overwrites only the ones it installed (marked `# managed by mac-scripts`).
On up, `PostUp = /usr/local/bin/wg-keychain apply %i <tunnel>` reads the keys from the System keychain
(service `wg-<tunnel>`); with no key there, the tunnel doesn't come up.

- Existing config with keys inside: `sudo wg-keychain import wg0` moves the keys to the keychain and swaps in the shipped config (old file kept as `wg0.conf.bak`).
- New machine: `sudo wg-keychain set wg0` and paste the private key.

After `brew uninstall` the configs stay but `wg-keychain` is gone, so the tunnels won't come up until the key lines are put back (`wg0.conf.bak`).

## License

AGPL-3.0, see [LICENSE](LICENSE).
