cask "headroom-finance" do
  arch arm: "arm64", intel: "x64"

  version "3.41.0"
  sha256 arm:   "5e9a06cabfcd7631f57421c351aea3ee4143a13c627a4abef891d1b3dd13c50d",
         intel: "a158f06506938dd114f7d94ad2cb1abffdbe0e071ac077467d03883367adc8df"

  url "https://github.com/mortennordbye/headroom/releases/download/v#{version}/Headroom-#{version}-#{arch}.dmg"
  name "Headroom"
  desc "Personal finance app for budgets, assets, investments and loans"
  homepage "https://github.com/mortennordbye/headroom"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "Headroom.app"

  caveats <<~EOS
    Headroom is not signed by Apple, so macOS blocks it when you open it. This can happen again after an upgrade.
    Open it once, then go to System Settings > Privacy & Security and click Open Anyway.
  EOS
end
