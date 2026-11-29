cask "pmpwrk" do
  version "0.1.0-beta.1"
  sha256 "13212dcff1e5738ae68cefa0641a583f2fac55e175df4ab5fa2609f32cfd8aad"

  url "https://github.com/us3tech/us3/releases/download/v#{version}/pmpwrk-#{version}-macos-arm64.dmg"
  name "pmpwrk"
  desc "Posts files to Usenet with parity data and writes the NZB"
  homepage "https://us3.tech/pmpwrk/"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "pmpwrk.app"

  uninstall launchctl: "us3.pmpwrk",
            quit:      "us3.pmpwrk.app"

  zap trash: [
    "~/Library/LaunchAgents/us3.pmpwrk.plist",
    "~/Library/Preferences/us3.pmpwrk.app.plist",
  ]

  caveats <<~EOS
    pmpwrk is not notarised. On first start macOS blocks it: open
    System Settings > Privacy & Security and click "Open Anyway".

    The shared data folder ~/Library/Application Support/us3 is kept on
    uninstall, also with --zap.
  EOS
end
