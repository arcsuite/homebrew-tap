cask "pastearc" do
  arch arm: "arm64"

version "1.1.0"
  sha256 "220deb8d5c8f8c068294b58a7e8566d146cce16076a321e88845afb27812fd84"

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
