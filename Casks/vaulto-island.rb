cask "vaulto-island" do
  version "0.15.0"
  sha256 "752e1731c1403223f144ea6e4075305df96c98326e4ebd5f370762e47d833b2d"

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
