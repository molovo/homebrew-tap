cask "glyf" do
  version "0.4.1"
  sha256 "3fa6e5a4986dd89ebdfd54e5975cf138104feb0ca8d3e7577411ebfd84dfce33"

  url "https://github.com/molovo/glyf-releases/releases/download/v#{version}/Glyf.dmg"
  name "Glyf"
  desc "Menu bar character picker for Unicode, emoji and Nerd Font icons"
  homepage "https://glyf.molovo.co/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :ventura

  app "Glyf.app"

  zap trash: [
    "~/Library/Caches/co.molovo.glyf",
    "~/Library/HTTPStorages/co.molovo.glyf",
    "~/Library/Preferences/co.molovo.glyf.plist",
    "~/Library/Saved Application State/co.molovo.glyf.savedState",
  ]
end
