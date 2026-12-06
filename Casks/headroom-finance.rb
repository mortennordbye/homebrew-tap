cask "headroom-finance" do
  arch arm: "arm64", intel: "x64"

  version "3.37.2"
  sha256 arm:   "9fdb4c619602d2a1f8af232f97002ebfbf0410da4acedc7a498c421959eefaeb",
         intel: "1ce7aeced03830617d4c0e3ad193c6e7ed5efa19aeb5517307cb4e4ca9dcf74f"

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
