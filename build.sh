#!/bin/bash
# Build mac-scripts-<version>.pkg. Usage: ./build.sh <version>
set -euo pipefail
V=${1:?version}
root=$(mktemp -d)
install -d "$root/usr/local/bin" "$root/Library/LaunchDaemons" "$root/Library/LaunchAgents" \
  "$root/usr/local/share/mac-scripts/daemons" "$root/usr/local/share/mac-scripts/wireguard" \
  "$root/usr/local/share/fish/vendor_functions.d"
install -m 755 bin/* "$root/usr/local/bin/"
install -m 644 LaunchDaemons/*.plist "$root/Library/LaunchDaemons/"
install -m 644 LaunchDaemons/*.plist "$root/usr/local/share/mac-scripts/daemons/"
install -m 644 LaunchAgents/*.plist "$root/Library/LaunchAgents/"
install -m 644 fish/*.fish "$root/usr/local/share/fish/vendor_functions.d/"
install -m 600 wireguard/*.conf "$root/usr/local/share/mac-scripts/wireguard/"
install -m 644 ssh/mac-scripts.conf "$root/usr/local/share/mac-scripts/"
install -m 440 sudoers/mac-scripts "$root/usr/local/share/mac-scripts/sudoers"
visudo -cf sudoers/mac-scripts
# configs must never carry keys: they live in the System keychain (wg-keychain)
if grep -El '^[[:space:]]*(PrivateKey|PresharedKey)' wireguard/*.conf; then
  echo "key in a shipped WireGuard config" >&2; exit 1
fi
echo "$V" > "$root/usr/local/share/mac-scripts/VERSION"
xattr -cr "$root"   # no ._ AppleDouble files in the payload
pkgbuild --root "$root" --scripts scripts --identifier me.centralhardware.mac-scripts \
  --version "${V#v}" --ownership recommended "mac-scripts-$V.pkg"
