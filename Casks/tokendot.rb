cask "tokendot" do
  version "0.1.0"
  sha256 "ccb976fce2d6697d2d359cfea4096b9e9810029305d4e6689b733a8e0c59bebd"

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
