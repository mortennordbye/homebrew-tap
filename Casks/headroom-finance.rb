cask "headroom-finance" do
  arch arm: "arm64", intel: "x64"

  version "3.77.2"
  sha256 arm:   "65621a48cde516080ba9cbb7270b3a3ff46f8852b3e900f023f097b1a932515e",
         intel: "365c4460d18cd49cd67bfadcb0a5bd21e2e5daab0aaa4f5a93ccb6c2b2a05fe7"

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
