cask "pastearc" do
  arch arm: "arm64"

  version "1.0.0"
  sha256 "cfab2a01cc66ba53214985911c5b363f1aa35f45887b2bd2bde65da2b2ac39c6"

  url "https://github.com/arcsuite/pastearc/releases/download/v#{version}/PasteArc-v#{version}-#{arch}.dmg"
  name "PasteArc"
  desc "Native Swift 6 clipboard studio for macOS with Liquid Glass and RAM-only secret vault"
  homepage "https://github.com/arcsuite/pastearc"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sonoma"
  depends_on arch: :arm64

  app "PasteArc.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-cr", "#{appdir}/PasteArc.app"]
  end

  zap trash: [
    "~/Library/Application Support/PasteArc",
    "~/Library/Caches/com.pastearc.macos",
    "~/Library/Preferences/com.pastearc.macos.plist",
    "~/Library/Saved Application State/com.pastearc.macos.savedState",
  ]
end
