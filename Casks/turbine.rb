cask "turbine" do
  version "0.1.0-beta.1"
  sha256 "dd911fab6d720704e280225823bd64fff4bed5746910a82ebc56cded7ec54210"

  url "https://github.com/us3tech/us3/releases/download/v#{version}/turbine-#{version}-macos-arm64.dmg"
  name "turbine"
  desc "Streams and downloads from Usenet and serves the library over WebDAV"
  homepage "https://us3.tech/turbine/"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "turbine.app"

  uninstall launchctl: "us3.turbine",
            quit:      "us3.turbine.app"

  zap trash: [
    "~/Library/LaunchAgents/us3.turbine.plist",
    "~/Library/Preferences/us3.turbine.app.plist",
  ]

  caveats <<~EOS
    turbine is not notarised. On first start macOS blocks it: open
    System Settings > Privacy & Security and click "Open Anyway".

    The shared data folder ~/Library/Application Support/us3 is kept on
    uninstall, also with --zap.
  EOS
end
