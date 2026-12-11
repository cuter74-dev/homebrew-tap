cask "wowterminal" do
  arch arm: "aarch64", intel: "x64"

  version "0.23.0"
  sha256 arm:   "397ce5643ef69db5eab2303e0fdcd75355dce156557fb176e56be9ff947ef4d0",
         intel: "8c8c04d5fbc9a117c3648bd34d325670823b227c145d6e3a1f888fc2a07cbcad"

  url "https://github.com/cuter74-dev/wowTerminal/releases/download/v#{version}/wowTerminal_#{version}_#{arch}.dmg"
  name "wowTerminal"
  desc "Terminal with an AI assistant, SSH host manager and dual-pane SFTP"
  homepage "https://wowterminal.oopnwow.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on :macos

  app "wowTerminal.app"

  uninstall quit: "com.oopnwow.wowterminal"

  zap trash: [
    "~/Library/Application Support/com.oopnwow.wowterminal",
    "~/Library/Application Support/wowterminal",
    "~/Library/Caches/com.oopnwow.wowterminal",
    "~/Library/Preferences/com.oopnwow.wowterminal.plist",
    "~/Library/Saved Application State/com.oopnwow.wowterminal.savedState",
    "~/Library/WebKit/com.oopnwow.wowterminal",
  ]
end
