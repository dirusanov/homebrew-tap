cask "vaulto-island" do
  version "0.10.1"
  sha256 "e80e28f1b9815c6f0058272db4d282ec11a057f57e380f972d21cebec81af930"

  url "https://github.com/dirusanov/vaulto-island/releases/download/v#{version}/Vaulto-Island-#{version}.zip"
  name "Vaulto Island"
  desc "Dynamic Island for the MacBook notch: meetings, music and dictation"
  homepage "https://github.com/dirusanov/vaulto-island"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Vaulto Island.app"

  uninstall quit: "com.vaulto.island"

  zap trash: [
    "~/Library/Caches/com.vaulto.island",
    "~/Library/HTTPStorages/com.vaulto.island",
    "~/Library/Preferences/com.vaulto.island.plist",
  ]
end
