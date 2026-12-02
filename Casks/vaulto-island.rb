cask "vaulto-island" do
  version "0.16.0"
  sha256 "b3aad8b447e2fd2170e0f02715676ec2c5b5dea8c76880142bce31d681d8ddf3"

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
