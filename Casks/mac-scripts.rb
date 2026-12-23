cask "mac-scripts" do
  version "1.4.2"
  sha256 "8fc9a0f5765cd51e22b09228e29f94dde0e74ba738e44dcf48e2f9bc6a9f92e1"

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
