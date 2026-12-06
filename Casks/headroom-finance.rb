cask "headroom-finance" do
  arch arm: "arm64", intel: "x64"

  version "3.36.7"
  sha256 arm:   "27d4929df09121c66af59c681eb37ee1cdf3f58a5c24de221e5dfda724d5de47",
         intel: "cd4c0a4815c5bbc4982e7aeeab0129328945ab2355b4dc42148cf2d00f8692b0"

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
