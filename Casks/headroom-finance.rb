cask "headroom-finance" do
  arch arm: "arm64", intel: "x64"

  version "3.55.11"
  sha256 arm:   "35b0c6b3c3cc4b64964cbac65ea2890d74b4755d311b9cfa2c4603684f7ef2f7",
         intel: "b8d22cbf4864b61c3f36e2c108611a9563c2a2dfc5f06bdc4e15a8aa81ec9672"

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
