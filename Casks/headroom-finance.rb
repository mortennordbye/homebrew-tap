cask "headroom-finance" do
  arch arm: "arm64", intel: "x64"

  version "3.57.1"
  sha256 arm:   "0da6aae51e9349fbe950c2f46821417c4a9e555193ec84c0d98395743e22ce5c",
         intel: "f169563186dac65a78988fbe949f2ae189ddf4ec03b622b31f40d4dc9333ba2d"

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
