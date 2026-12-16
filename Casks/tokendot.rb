cask "tokendot" do
  version "0.1.1"
  sha256 "f22768ad3568061a762e18fb12d3ed197edd03fcd5e27a8f5d5f3559d131085d"

  url "https://github.com/710leo/tokendot/releases/download/v#{version}/TokenDot-#{version}-universal.dmg"
  name "TokenDot"
  desc "Tracks token usage, costs, speed, errors, and plan limits for coding agents"
  homepage "https://tokendot.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :monterey

  app "TokenDot.app"

  uninstall quit: "com.tokendot.desktop"

  zap trash: [
    "~/Library/Application Support/TokenDot",
    "~/Library/Caches/com.tokendot.desktop",
    "~/Library/Preferences/com.tokendot.desktop.plist",
    "~/Library/WebKit/com.tokendot.desktop",
  ]
end
