cask "headroom-finance" do
  arch arm: "arm64", intel: "x64"

  version "3.43.0"
  sha256 arm:   "f141be68de02cfe4571baf214835202884b036814cf1d28feae14493fb07f963",
         intel: "dccc6ef20b67579c0b8543345ba75e7ccb0f4d62d3ff9dcff6030161dfde1b08"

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
