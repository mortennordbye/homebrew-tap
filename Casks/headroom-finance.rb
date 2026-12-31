cask "headroom-finance" do
  arch arm: "arm64", intel: "x64"

  version "3.62.0"
  sha256 arm:   "acf642a00ca940fcd798c79452d41ba92ad22964bfcf84555e3dffcbfba587de",
         intel: "69199dcdf6a1aa18c33f2f1a1b5c4c15c9f202adb77a02c1d9bd478c32eb22a2"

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
