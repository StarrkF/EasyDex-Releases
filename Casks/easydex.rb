cask "easydex" do
  arch arm: "aarch64"

  version "0.1.0"
  sha256 "79c5cf1acd7f5c4afa705a93e0dce126ad9c1e437e69df252d935e27687e400b"

  url "https://github.com/StarrkF/EasyDex-Releases/releases/download/v#{version}/EasyDex_#{version}_#{arch}.dmg"
  name "EasyDex"
  desc "Keyboard-first, offline-capable desktop productivity launcher"
  homepage "https://github.com/StarrkF/EasyDex-Releases"

  depends_on arch: :arm64
  depends_on macos: ">= :ventura"

  app "EasyDex.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-cr", "#{appdir}/EasyDex.app"],
                   sudo: false
  end

  zap trash: [
    "~/Library/Application Support/com.easydex.desktop",
    "~/Library/Caches/com.easydex.desktop",
    "~/Library/Preferences/com.easydex.desktop.plist",
    "~/Library/LaunchAgents/EasyDex.plist",
  ]
end
