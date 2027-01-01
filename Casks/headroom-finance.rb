cask "headroom-finance" do
  arch arm: "arm64", intel: "x64"

  version "3.75.0"
  sha256 arm:   "4484dc4cfdff6cac575e995c43b72b282742cfe3e6542b9192beebd4a365a553",
         intel: "6049145359f0e3a9ee708d1c6ba12d0360358dab50659d7ae7255c13c6abbfbf"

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
