cask "headroom-finance" do
  arch arm: "arm64", intel: "x64"

  version "3.39.0"
  sha256 arm:   "63e4df21b8900a3a8f323657ea3553dc39678dff6548441e61b10ac3008b85df",
         intel: "eb7ff533357a24d1f44bd3007a424db37bed0ccf2f9d7a7cc21b1348b0a86bed"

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
