cask "audioanchor" do
  version "1.2.2"
  sha256 "4459d07988d568ffc2ad7b927454d1dd1b0caca3cf8435efc8265a92e45d1978"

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
