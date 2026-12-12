cask "headroom-finance" do
  arch arm: "arm64", intel: "x64"

  version "3.55.7"
  sha256 arm:   "ea7d42a9bcaaa122acfb9e3933fbfe1445962477a9204c562d18ddd2792b4cd3",
         intel: "b9fb0238bb6f49e958616a781918f41fa7c1ca13db33d0575dd8d51118c8cbe7"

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
