cask "vaulto-note" do
  version "0.2.0"
  sha256 "aad351e0a29493c916923d507125531a5e621236cbe0d786bd284b8f38b540e3"

  url "https://github.com/dirusanov/vaulto-note-mac/releases/download/v#{version}/Vaulto-Note-#{version}.dmg"
  name "Vaulto Note"
  desc "Offline Whisper dictation: hold a key, speak, and the text appears in any app"
  homepage "https://github.com/dirusanov/vaulto-note-mac"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "Vaulto Note.app"

  uninstall quit: "com.vaultonote.mac"

  zap trash: [
    "~/Library/Application Support/VaultoNote",
    "~/Library/Caches/com.vaultonote.mac",
    "~/Library/HTTPStorages/com.vaultonote.mac",
    "~/Library/Preferences/com.vaultonote.mac.plist",
  ]
end
