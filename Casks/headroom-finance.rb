cask "headroom-finance" do
  arch arm: "arm64", intel: "x64"

  version "3.41.1"
  sha256 arm:   "5d6277b466c03880965ea22d2138cbebf9521f30cb4c17089d64a3cfd0422dfd",
         intel: "de299c2ac1bb0d933aa6cfdc53e5aa22195b1a105de0626fcb405d5d7a818111"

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
