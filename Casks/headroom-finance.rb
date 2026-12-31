cask "headroom-finance" do
  arch arm: "arm64", intel: "x64"

  version "3.71.0"
  sha256 arm:   "f072276f60b4a9bff7cd29ac3479b7cacf69ac4751aea2f976c2aafc027cdf93",
         intel: "f18b32f86b82054f3dd0d785ba5227bbe9819862a071eed8ec0d04720b9d2446"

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
