cask "mac-scripts" do
  version "1.4.0"
  sha256 "4b6462dd454392076050a3dcfe655fb602a032b00d7896a10686ae70f774750b"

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
