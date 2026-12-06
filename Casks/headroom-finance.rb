cask "headroom-finance" do
  arch arm: "arm64", intel: "x64"

  version "3.36.2"
  sha256 arm:   "3b789ddd2456a7a3562fa6f3eb11eb47615822d87d414a6d264d0d511e95d675",
         intel: "9ca089fb68ee33d671cbbdb74c8b5ae914a89408d4e6c601d532d9e15b89bb0e"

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
