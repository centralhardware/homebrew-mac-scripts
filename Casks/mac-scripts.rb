cask "mac-scripts" do
  version "1.3.1"
  sha256 "b0d205cdb7f2672c9f0b1af6502eba18edc6f7377a264520c05c768a2c1ee20c"

  url "https://github.com/centralhardware/homebrew-mac-scripts/releases/download/v#{version}/mac-scripts-v#{version}.pkg"
  name "mac-scripts"
  desc "Login automation: per-user timezone, WireGuard configs and switch, Focus off, login tabs, fish helpers"
  homepage "https://github.com/centralhardware/homebrew-mac-scripts"

  depends_on formula: "wireguard-tools" # wg-quick, wireguard-go, bash 4+

  pkg "mac-scripts-v#{version}.pkg"

  uninstall launchctl: [
              "me.tz-per-user",
              "me.centralhardware.wg-user-switch",
              "me.focus.off",
              "me.login-tabs",
            ],
            pkgutil:   "me.centralhardware.mac-scripts",
            delete:    [
              "/etc/ssh/ssh_config.d/50-mac-scripts.conf",
              "/etc/sudoers.d/mac-scripts",
            ]
end
