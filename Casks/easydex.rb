cask "easydex" do
  version "0.1.0"
  sha256 "79c5cf1acd7f5c4afa705a93e0dce126ad9c1e437e69df252d935e27687e400b"

  url "https://github.com/StarrkF/EasyDex-Releases/releases/download/v#{version}/EasyDex_#{version}_aarch64.dmg"
  name "EasyDex"
  desc "Keyboard-first, offline-capable desktop productivity launcher"
  homepage "https://github.com/StarrkF/EasyDex-Releases"

  depends_on macos: :ventura

  app "EasyDex.app"

  caveats <<~EOS
    Because EasyDex is not notarized with a paid Apple Developer certificate,
    clear the Gatekeeper quarantine attribute once before first launch:
      xattr -cr /Applications/EasyDex.app
  EOS

  zap trash: [
    "~/Library/Application Support/com.easydex.desktop",
    "~/Library/Caches/com.easydex.desktop",
    "~/Library/Preferences/com.easydex.desktop.plist",
    "~/Library/LaunchAgents/EasyDex.plist",
  ]
end
