cask "vaulto-island" do
  version "0.18.1"
  sha256 "138e4e922c4ae40bcae61776d4bebae62afcd7fae0131f358b709e1314cc898f"

  url "https://github.com/dirusanov/vaulto-island/releases/download/v#{version}/Vaulto-Island-#{version}.zip"
  name "Vaulto Island"
  desc "Dynamic Island for the MacBook notch: meetings, music and dictation"
  homepage "https://github.com/dirusanov/vaulto-island"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Vaulto Island.app"

  uninstall quit: "com.vaulto.island"

  zap trash: [
    "~/Library/Caches/com.vaulto.island",
    "~/Library/HTTPStorages/com.vaulto.island",
    "~/Library/Preferences/com.vaulto.island.plist",
  ]
end
