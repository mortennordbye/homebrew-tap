cask "headroom-finance" do
  arch arm: "arm64", intel: "x64"

  version "3.35.0"
  sha256 arm:   "1e4ef18b66dafc4dc9d60aa9e5763a9b9a1607565ceaed1aa1dba056e0dfbfd3",
         intel: "d1fa7d40004bce3159c6638015059fc80881689528f20bedfed4025e3354540f"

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
