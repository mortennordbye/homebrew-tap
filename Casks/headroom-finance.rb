cask "headroom-finance" do
  arch arm: "arm64", intel: "x64"

  version "3.32.0"
  sha256 arm:   "be4287fad9f546bfd612d09f649c2f3b7f88029027c82a0dd99d1ef8027c41be",
         intel: "e947aa57f8e295e22da2e13c7820dcb16267bd565c425122710dd9de1204f54f"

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
