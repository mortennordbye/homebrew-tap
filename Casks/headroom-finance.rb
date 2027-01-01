cask "headroom-finance" do
  arch arm: "arm64", intel: "x64"

  version "3.77.3"
  sha256 arm:   "05ee7dc0cd270dede1f97e67583fd9cec7e1a3046e8c8776c499c476e2c8787e",
         intel: "59b031a60c15d3f4155fd328234e2c0ee41e51f93cd811ae51b5e34393d2e3e4"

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
