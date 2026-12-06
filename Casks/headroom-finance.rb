cask "headroom-finance" do
  arch arm: "arm64", intel: "x64"

  version "3.36.1"
  sha256 arm:   "b79f4530e87c423034da39e17000e05c9a9a46c2d9adf84601978642ac56ddc1",
         intel: "6155dcee277b523f3a60094a736c55d7c32bbfb4fe11d9be14c62980251d4085"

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
