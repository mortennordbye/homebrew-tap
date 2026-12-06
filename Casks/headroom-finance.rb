cask "headroom-finance" do
  arch arm: "arm64", intel: "x64"

  version "3.36.11"
  sha256 arm:   "e6b1677772e0b53525ec48ac27c99dc9ebcff521180f0cbf880336952fbe0481",
         intel: "0f3b8d02898ff646338abad364de7df88432a967608c0e7684620bbd45a31d7e"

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
