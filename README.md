# mac-scripts

Login-time automation for the MacBook, shipped as a `.pkg`.

| Piece | What it does |
|---|---|
| `tz-per-user.sh` + `me.tz-per-user` daemon | every 10 s sets the system timezone from the console user (`working` → Europe/Podgorica, `alex` → Asia/Kuala_Lumpur) |
| `wg-user-switch` + daemon | on every login or user switch, for any user: only the tunnels listed for that user in `/etc/mac-scripts.conf` stay up (`working: wg1`, `alex: wg0`, `*: wg1`; applied once per login or switch, manual changes are then left alone) |
| `me.focus.off` agent | in `working`: runs the "Work Focus" shortcut at login and "Work Focus Off" at logout (also restart / shutdown; not fast user switching). Any other user logging in also runs "Work Focus Off", as a fallback for a logout where it didn't get through. Log: `~/Library/Logs/work-focus.log` |
| `login-tabs` + `me.login-tabs` agent | at login, for every user: opens `userbot` and `claudesrv` as tabs of the existing Terminal window (a new window only if there is none), once the tunnel is up and both servers answer (after 120 s it opens them anyway). Idle `userbot` / `claudesrv` tabs restored by macOS are closed first. Each user has to allow the macOS prompts once: Automation (Terminal, System Events) and Accessibility (for Cmd+T); without the latter they open in separate windows. Log: `~/Library/Logs/login-tabs.log` |
| `wgup` / `wgdown` fish functions | swap between wg0 and wg1 by hand (fine if the wanted tunnel is already up) |
| `userbot` / `claudesrv` fish functions | `userbot [since]`: follow the userbot's docker logs; `claudesrv [session]`: attach to the tmux session on the Claude server (both need wg0) |
| `ssh/mac-scripts.conf` → `/etc/ssh/ssh_config.d/50-mac-scripts.conf` | ssh connection reuse (10 min) for the `claudesrv` / `userbot` servers, every user |
| `sudoers/mac-scripts` → `/etc/sudoers.d/mac-scripts` | `working` runs `wg-quick up/down wg0/wg1` without a password (installed only if `visudo -c` accepts it) |
| `wireguard/wg0.conf`, `wg1.conf` + `wg-keychain` | the tunnel configs, without keys: `PostUp` takes them from the System keychain |

Fish functions go to `/usr/local/share/fish/vendor_functions.d`, so every user gets them; a copy with the same name in `~/.config/fish/functions` wins over the shipped one.

## Install
```
brew install --cask centralhardware/mac-scripts/mac-scripts
```
Pulls in `wireguard-tools` (wg-quick, wireguard-go, bash 4+).
Updates come with `brew upgrade` (asks for sudo, reinstalls the pkg, reloads the daemons).
`brew uninstall --cask mac-scripts` unloads everything and removes the files.

## Release
Push a tag `vX.Y.Z` → GitHub Actions builds `mac-scripts-vX.Y.Z.pkg`, attaches it to a release, and bumps `Casks/mac-scripts.rb`.

## WireGuard keys
The configs here have no keys. Every install and `brew upgrade` writes them to `/etc/wireguard` (root-only, and
searched by wg-quick before the user-writable `/opt/homebrew/etc/wireguard`), overwriting what's there, so a config change rolls out with a release:
edit the config in this repo, not on the machine.
On up, `PostUp = /usr/local/bin/wg-keychain apply %i <tunnel>` reads the keys from the System keychain
(service `wg-<tunnel>`); with no key there, the tunnel doesn't come up.

- Existing config with keys inside: the install moves them to the keychain first (`wg-keychain import`, old file kept as `wg0.conf.bak`, delete it once the tunnel works). If that fails the old config stays.
- New machine: `sudo wg-keychain set wg0` and paste the private key (preshared key: put it in the config once and run `sudo wg-keychain import wg0`).

After `brew uninstall` the configs stay but `wg-keychain` is gone, so the tunnels won't come up until the key lines are put back (`wg0.conf.bak`).

## License

AGPL-3.0, see [LICENSE](LICENSE).
