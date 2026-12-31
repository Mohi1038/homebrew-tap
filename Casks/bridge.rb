cask "bridge" do
  version "0.3.0"
  sha256 "07b52d96efdf6448a5be764ad27fea503879007a71f6d102d2b0be2008d088af"

  url "https://github.com/Mohi1038/bridge/releases/download/v#{version}/Bridge-v#{version}-macos-universal.zip"
  name "Bridge"
  desc "Local-first file transfer, OCR inbox, clipboard sync, and mTLS 1.3 relay"
  homepage "https://github.com/Mohi1038/bridge"

  depends_on :macos

  app "Bridge.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Bridge.app"]
  end

  zap trash: [
    "~/.bridge",
    "~/Library/LaunchAgents/dev.bridge.app.plist",
  ]
end
