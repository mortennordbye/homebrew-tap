cask "headroom-finance" do
  arch arm: "arm64", intel: "x64"

  version "3.78.0"
  sha256 arm:   "2a062d1df21e4489a367d19e58e69fdad2d1c266169270e1b62cf2368960a250",
         intel: "1ec131e727e5398ae24ca3dbc6b2f834a24039c4b7d5f65c624bac7e3b02fa2b"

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
