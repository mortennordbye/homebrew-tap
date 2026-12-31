cask "headroom-finance" do
  arch arm: "arm64", intel: "x64"

  version "3.72.0"
  sha256 arm:   "0929b485676214f961771825ae8daabef79d97ec81710d7167a4087900f0cbdc",
         intel: "754ca5cdb04b428a8b083d03bfca23bd27e44b8769c4d640b190e6deda60cfee"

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
