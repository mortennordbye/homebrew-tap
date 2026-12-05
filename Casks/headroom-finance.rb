cask "headroom-finance" do
  arch arm: "arm64", intel: "x64"

  version "3.29.0"
  sha256 arm:   "751dbd1bfdab1c9d6710d94412d311d68887257c2520350f63575d4b714c63ad",
         intel: "bbf8f007fd5d9f44945d21135afc45f5d6bebec313163c2b23ed4f792131cf85"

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
