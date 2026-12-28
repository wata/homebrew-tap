cask "timemachineejector" do
  version "1.2.0"
  sha256 "4af941ea34499f72ec9e7e7714a9fede86be62625aee1ca13f7dee08b11fcd01"

  url "https://github.com/wata/TimeMachineEjector/releases/download/#{version}/TimeMachineEjector-#{version}.zip"
  name "TimeMachineEjector"
  desc "Ejects the Time Machine backup disk when a backup finishes"
  homepage "https://github.com/wata/TimeMachineEjector"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :ventura

  app "TimeMachineEjector.app"

  zap trash: [
    "~/Library/Caches/dev.wata.TimeMachineEjector",
    "~/Library/HTTPStorages/dev.wata.TimeMachineEjector",
    "~/Library/Preferences/dev.wata.TimeMachineEjector.plist",
  ]
end
