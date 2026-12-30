cask "headroom-finance" do
  arch arm: "arm64", intel: "x64"

  version "3.61.1"
  sha256 arm:   "3553ab8c599f95bf2a4eb1eefda2bef203fc9b9005af3acdb99bdfd65a21b1af",
         intel: "b55c18d0d6c0974489b437e33b5164acedc0b4ebaedbb7c094daf5e649fe1c80"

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
