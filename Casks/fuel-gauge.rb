cask "fuel-gauge" do
  version "0.2.0"
  sha256 "d0db86360ba231045c63d8f95ae4288566ade8895636a0d102b1f5c1a56d1736"

  url "https://github.com/papagno/fuel-gauge/releases/download/v#{version}/FuelGauge-#{version}.zip"
  name "Fuel Gauge"
  desc "Menu bar gauge for Claude, ChatGPT and GitHub Copilot usage limits"
  homepage "https://github.com/papagno/fuel-gauge"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma

  app "FuelGauge.app"

  zap trash: [
    "~/Library/Caches/com.effectivebits.FuelGauge",
    "~/Library/HTTPStorages/com.effectivebits.FuelGauge",
    "~/Library/Preferences/com.effectivebits.FuelGauge.plist",
  ]
end
