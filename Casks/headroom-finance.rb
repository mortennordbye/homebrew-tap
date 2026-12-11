cask "headroom-finance" do
  arch arm: "arm64", intel: "x64"

  version "3.44.2"
  sha256 arm:   "e13e7ca2e33e70f7425c379377ee57037129b47e44e18ec8cbb28c2422a2aa51",
         intel: "1ee9b44d22507f372853606c85348333129e39717f18612df2d85c00c257f08a"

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
