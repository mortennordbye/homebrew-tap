cask "headroom-finance" do
  arch arm: "arm64", intel: "x64"

  version "3.41.7"
  sha256 arm:   "626ee3c24ee14d43a28bc426b4ab109a85fba8e6c5a408854383242643057cec",
         intel: "9e107aa507bda96af4066147f3108e2e70946bd183da17769326781ac442a9eb"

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
