cask "headroom-finance" do
  arch arm: "arm64", intel: "x64"

  version "3.41.4"
  sha256 arm:   "1d615a088bfcfcf52e4c6b14c2838a71f4509902159343dc6b52e110bcb5296e",
         intel: "2f003165537d3b918686fb55cf0395f1c69878a17ca1b220a87b66f655326bac"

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
