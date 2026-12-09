cask "headroom-finance" do
  arch arm: "arm64", intel: "x64"

  version "3.44.1"
  sha256 arm:   "03e641e3e1f5e3f9a5d3a364dd33b725abd950b32db6573824d712b6368e9e2f",
         intel: "f2a02e731baedc76eaca2e8a10a3fe47df0412c04cd27543b4a218d6e21f5bb4"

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
