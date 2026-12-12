cask "headroom-finance" do
  arch arm: "arm64", intel: "x64"

  version "3.54.0"
  sha256 arm:   "515215f6709fffefa0b6baa124c763b5fa28eacfa29bac485ae7a5a30babf195",
         intel: "80b90228bed4413c8605b26f3d0ff139f489b5b4e63fb8e501b4572ae0b91540"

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
