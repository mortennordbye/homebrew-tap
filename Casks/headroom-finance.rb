cask "headroom-finance" do
  arch arm: "arm64", intel: "x64"

  version "3.55.0"
  sha256 arm:   "4321e28f9373ab133a1501ed056d2796ed283e7c1c47c1d75460bcf99b52a0b3",
         intel: "f1550d21287b07da28df8031a2e95ce3dbb7491d5656afd0fdb6c53ed0ee5c73"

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
