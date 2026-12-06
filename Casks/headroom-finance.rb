cask "headroom-finance" do
  arch arm: "arm64", intel: "x64"

  version "3.36.3"
  sha256 arm:   "bb31efdd85863f0503ebd850fb96ed719746e96c32696da04815c2b2d0b2181e",
         intel: "17d51d7e032dd8c5445bac1f4df119e6b743aee43ddb732de296c4f45d26f49a"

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
