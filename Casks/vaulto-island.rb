cask "vaulto-island" do
  version "0.19.2"
  sha256 "da7865e79b98fa2a3601f328c6e57f14b2c9caf3f03d46970fbe160f1c9f81b1"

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
