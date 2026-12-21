cask "bridge" do
  version "0.2.3"
  sha256 "0d5de113a778d3547ae40d657ce5fb2aa0af073ef8b4b6c7ccfca480d736ceda"

  url "https://github.com/Mohi1038/bridge/releases/download/v#{version}/Bridge-v#{version}-macos-universal.zip"
  name "Bridge"
  desc "Local-first device layer for Mac/PC and Android with mTLS 1.3, OCR inbox, and relay"
  homepage "https://github.com/Mohi1038/bridge"

  app "Bridge.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Bridge.app"]
  end

  zap trash: [
    "~/Library/Application Support/Bridge",
    "~/Library/LaunchAgents/dev.bridge.app.plist",
  ]
end
