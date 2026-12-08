cask "headroom-finance" do
  arch arm: "arm64", intel: "x64"

  version "3.41.6"
  sha256 arm:   "e3f30fceeaf1f5e6cf2c0486ea0a6df09536d7563ef11c171bd9f82c52edf5eb",
         intel: "ecd1593cb5c3dbf8ddcb96c7ff11d6d9e228c9b45de99a160cc1362c2770bd8f"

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
