cask "wowterminal" do
  arch arm: "aarch64", intel: "x64"

  version "0.22.3"
  sha256 arm:   "5e1901458058a2b6a8cb3ef1a2adda6a4b68836e9629dc0b49d82c23ecf06d7e",
         intel: "4e4ee7078cb73f50fbce934b58c245325aab8ca91a4944b7c5c611cb8572a3f8"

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
