cask "headroom-finance" do
  arch arm: "arm64", intel: "x64"

  version "3.36.9"
  sha256 arm:   "97f5c3c38b55f7d23e879a07ce26c1300e3761d92e79002cca693677bd2419f7",
         intel: "be0eaf700e65afffd7a5746b0b640a3ca274a4fff5bb1100012d05659d283e1e"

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
