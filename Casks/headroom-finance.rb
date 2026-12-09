cask "headroom-finance" do
  arch arm: "arm64", intel: "x64"

  version "3.42.0"
  sha256 arm:   "095a9c1b2e8561c6b3af9c18588e334508e2d8d5cc8f101009265ba336f1534c",
         intel: "0b094178638347d89d762d38275a65fb517c6a2555dcd894d182916e4085c496"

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
