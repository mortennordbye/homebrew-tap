cask "headroom-finance" do
  arch arm: "arm64", intel: "x64"

  version "3.55.12"
  sha256 arm:   "848523fd27051baaab0f760cc59e505a2ad8926116c208ad66d067e25bf38802",
         intel: "a1321d84a4cabfe32cf7f6f04c91b2244779aed06f686cba385e6d7f2966f25a"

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
