cask "headroom-finance" do
  arch arm: "arm64", intel: "x64"

  version "3.63.1"
  sha256 arm:   "3937adc2bda3ae049390963e4f3f6a7bc95dfc3ab103c1da375c3d88eb7bb90f",
         intel: "93fd735a6fdc8936560045df4fc484284a44a106db861a71b4fcd97b74bdc7fd"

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
