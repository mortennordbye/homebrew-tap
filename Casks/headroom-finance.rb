cask "headroom-finance" do
  arch arm: "arm64", intel: "x64"

  version "3.60.3"
  sha256 arm:   "b9d3383949eb2aa6caa57e267bd0df9df1195c65deb3ed66a1ae5983e7ed91b7",
         intel: "833b724c87dbb2404a2c57e3ab26f2d010dbea2f061c82284e1a808c96be2caf"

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
