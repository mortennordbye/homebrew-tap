cask "headroom-finance" do
  arch arm: "arm64", intel: "x64"

  version "3.36.10"
  sha256 arm:   "51abde0528109e0a273c22eb2bcba907d794f4bda7b06a1f31faa1b127ee997a",
         intel: "e3c1fbcbea5da1b404fcf162ffa20f0c1ac262ef7d5084cfb624017d93384dfa"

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
