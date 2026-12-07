cask "headroom-finance" do
  arch arm: "arm64", intel: "x64"

  version "3.41.2"
  sha256 arm:   "45098882b4d64c0cbba6c731762724d19136c6ef230c26a2ef91fcea5a1a9178",
         intel: "5949f8158eabc7002ebcd3b41c87b8b8a2a3fb7723dfa9fac62eb59fdb5c38d3"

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
