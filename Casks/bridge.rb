cask "bridge" do
  version "0.2.2"
  sha256 "915a47bbeb1166b31a4f066928026b8ccaa1d1e4b333875e86d7c0a4f3e75295"

  url "https://github.com/Mohi1038/bridge/releases/download/v#{version}/Bridge-v#{version}-macos-universal.zip"
  name "Bridge"
  desc "Local-first device layer for Mac/PC and Android with mTLS 1.3, OCR inbox, and relay"
  homepage "https://github.com/Mohi1038/bridge"

  app "Bridge.app"

  postflight do
    system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{appdir}/Bridge.app"]
  end

  zap trash: [
    "~/Library/Application Support/Bridge",
    "~/Library/LaunchAgents/dev.bridge.app.plist",
  ]
end
