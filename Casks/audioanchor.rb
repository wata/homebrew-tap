cask "audioanchor" do
  version "1.1.1"
  sha256 "a2a80d389b557e6f30f951786346e95dab3fdece340a2ec55d5899cc25c8b8e1"

  url "https://github.com/wata/AudioAnchor/releases/download/#{version}/AudioAnchor-#{version}.zip"
  name "AudioAnchor"
  desc "Keeps sound output on the device you choose, like AirPods"
  homepage "https://github.com/wata/AudioAnchor"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :ventura

  app "AudioAnchor.app"

  zap trash: [
    "~/Library/Caches/dev.wata.AudioAnchor",
    "~/Library/HTTPStorages/dev.wata.AudioAnchor",
    "~/Library/Preferences/dev.wata.AudioAnchor.plist",
  ]
end
