cask "fuel-gauge" do
  version "0.2.1"
  sha256 "43f4ff13e9b0b72e2f3931600134a2356dcbf624f18a1301937ee2234e0c4466"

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
