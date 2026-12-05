cask "headroom-finance" do
  arch arm: "arm64", intel: "x64"

  version "3.31.0"
  sha256 arm:   "769c104fe7bc9556b108b60957a9565be5f6e93e5c08895f71862dc4585ebf92",
         intel: "59202432bce322a28e1f1fed21b435ef6cc8621e20c262c41682152cfef48e88"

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
