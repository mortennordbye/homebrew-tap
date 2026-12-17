cask "headroom-finance" do
  arch arm: "arm64", intel: "x64"

  version "3.60.0"
  sha256 arm:   "7ffaaa7d358f0aea2c333da47c6fb387f1f67aac31ad9d316110862724062687",
         intel: "0f75024be556b386283dbcd8dd6b44730284cd60fa24f0de430de4761a26bffd"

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
