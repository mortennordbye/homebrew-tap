cask "headroom-finance" do
  arch arm: "arm64", intel: "x64"

  version "3.41.5"
  sha256 arm:   "2f863ceadf49e6dd1a4e767068a3edd01efc7814dd4b7fb6c0237774d6315aa1",
         intel: "603c2e0e6b3e2f975f00bf3f76ee1bc0acaa43c7280df22c1ee2ebce0b2a3534"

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
