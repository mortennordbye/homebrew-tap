cask "headroom-finance" do
  arch arm: "arm64", intel: "x64"

  version "3.27.0"
  sha256 arm:   "fbc59932b0908ec3110649ccee7b56c7305f2187bec85291837f5fa67e6f3b8c",
         intel: "2e4cc361664850f1f2f4e68ada8e602165a200656b0f85c0e45292929f3d52d3"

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
