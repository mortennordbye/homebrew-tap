cask "headroom-finance" do
  arch arm: "arm64", intel: "x64"

  version "3.73.0"
  sha256 arm:   "80643588242beaf10d8825a486cad0392070373568b8498beeffcde6b2061081",
         intel: "72d40bbeee08eb69299c4d1c92097194fb433d602af61f4433624dc946461a4a"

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
