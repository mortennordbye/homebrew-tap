cask "headroom-finance" do
  arch arm: "arm64", intel: "x64"

  version "3.44.0"
  sha256 arm:   "6db593f804d2cbb83a1bf98b2b2b217160dea45943e6a0e07976e56fdce344b1",
         intel: "5ec9df29692ca3a6dbd1bf48720e530101dd9063ee544c317fdd5d292cefced1"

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
