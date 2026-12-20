cask "mac-scripts" do
  version "1.2.2"
  sha256 "7e0c98405d878ca55f63dde137760e14fd954635354fd3879424fa6d3473f5d6"

  url "https://github.com/centralhardware/homebrew-mac-scripts/releases/download/v#{version}/mac-scripts-v#{version}.pkg"
  name "mac-scripts"
  desc "Login automation: per-user timezone, WireGuard configs and switch, Focus off, fish helpers"
  homepage "https://github.com/centralhardware/homebrew-mac-scripts"

  depends_on formula: "wireguard-tools" # wg-quick, wireguard-go, bash 4+

  pkg "mac-scripts-v#{version}.pkg"

  uninstall launchctl: [
              "me.tz-per-user",
              "me.centralhardware.wg-user-switch",
              "me.focus.off",
            ],
            pkgutil:   "me.centralhardware.mac-scripts",
            delete:    [
              "/etc/ssh/ssh_config.d/50-mac-scripts.conf",
              "/etc/sudoers.d/mac-scripts",
            ]
end
