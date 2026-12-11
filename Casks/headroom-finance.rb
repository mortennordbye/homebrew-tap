cask "headroom-finance" do
  arch arm: "arm64", intel: "x64"

  version "3.50.0"
  sha256 arm:   "137758becb866795dbee5a1bf031b810bcfb2685e74ead5e10740b0f99bfb7bd",
         intel: "f2f5ed5428c6e6556fbcb420b52831f4448921e0ebd7d441e57a87af512480ac"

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
