cask "wowterminal" do
  arch arm: "aarch64", intel: "x64"

  version "0.22.4"
  sha256 arm:   "7f98972e4930dd4f4e8c2dc2b2d8e0c8d86ddf1619cd553db8298be081ceb0d9",
         intel: "62baf6b8d2d484141f0f91bf648c0ebb8bceca259af4e3282e8fef0e95c5404a"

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
