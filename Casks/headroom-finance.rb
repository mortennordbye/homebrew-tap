cask "headroom-finance" do
  arch arm: "arm64", intel: "x64"

  version "3.25.1"
  sha256 arm:   "6de4a5a0e6d7668e5c360f9f73608afd9f8c71b9051702855c09c0d10e13c530",
         intel: "54a2bd072050990740e251e06da85d20eadb085fd53d4a6cea7a19258c7d4ae4"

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
