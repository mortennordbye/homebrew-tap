cask "headroom-finance" do
  arch arm: "arm64", intel: "x64"

  version "3.55.1"
  sha256 arm:   "bac9921a95760f9e82d5a5436b3abb35e0fa33fc015103a2bead9205ec7e1be1",
         intel: "fecbe02f6265073cc4b67c928397983060d41071aefae2b1b0ce811d83a8e245"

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
