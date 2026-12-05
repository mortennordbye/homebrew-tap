cask "headroom-finance" do
  arch arm: "arm64", intel: "x64"

  version "3.36.0"
  sha256 arm:   "cf2b83a8eac5f326cd5039faeb811403e06b54487006da1374a46ccd9ef73833",
         intel: "d11f207516ef91257835eacf040f3864c64f6294a89be5dafdd6fe65e64cb207"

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
