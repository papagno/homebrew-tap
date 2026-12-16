cask "fuel-gauge" do
  version "0.2.2"
  sha256 "39384146ab5ea72530784ef04f3ab54c8fbcc786b8e000283e143317a85d6952"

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
