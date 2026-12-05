cask "headroom-finance" do
  arch arm: "arm64", intel: "x64"

  version "3.26.1"
  sha256 arm:   "fb54396787bdaf0f5f90a3c131039429e15a78cc01416c84fa12f5bc93aab6da",
         intel: "e8ea7dfd32afdbb4962f3e3531441babff65205e7b430008bf1c736d75652abd"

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
