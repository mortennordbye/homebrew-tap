cask "headroom-finance" do
  arch arm: "arm64", intel: "x64"

  version "3.57.0"
  sha256 arm:   "3d23e3d7679f4a43b6d14b29647c27f1775271bc3c1abf51e4c5791f3de02f9d",
         intel: "36ea019bd51f86dec0a84201a4067049f85ee46eb1740be995203527cad1f296"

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
