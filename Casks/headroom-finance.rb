cask "headroom-finance" do
  arch arm: "arm64", intel: "x64"

  version "3.55.4"
  sha256 arm:   "b79c8167c1679000832510817610fae4068c59cba3e03bc24fcb8f81dcc46dd5",
         intel: "87c5d88dc841c81d6e169e7e27b55b1d8f4623d7f01f9ddc527a71e784c242e3"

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
