cask "headroom-finance" do
  arch arm: "arm64", intel: "x64"

  version "3.66.0"
  sha256 arm:   "1d19d4ab97fff8e09b2e169e65998cde4ac7ec7d1a1f35f67d7834fa956b6698",
         intel: "dfcd7d49aca0ff5e5646cf2e294084f3912ed608e010a283013b854e1bd74974"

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
