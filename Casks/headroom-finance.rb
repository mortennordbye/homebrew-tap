cask "headroom-finance" do
  arch arm: "arm64", intel: "x64"

  version "3.28.0"
  sha256 arm:   "2680196d265411d59b8cdc61efadf90200557091f09106edf7d459f28497582a",
         intel: "7f9e10c01f5aa6716e2487c12a47011ff5a7281a13b1c98b8ffab591864099e3"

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
