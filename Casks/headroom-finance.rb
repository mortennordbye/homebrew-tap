cask "headroom-finance" do
  arch arm: "arm64", intel: "x64"

  version "3.55.10"
  sha256 arm:   "aad3ab42c3276a35b62530246307d9c278d648b54bc3a506210f9f6328d8f4ff",
         intel: "0027196a026034f91118ba61fa8687262b9e71c510ae0eb8afc0ce8883e1396e"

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
