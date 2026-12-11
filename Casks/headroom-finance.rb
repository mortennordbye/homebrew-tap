cask "headroom-finance" do
  arch arm: "arm64", intel: "x64"

  version "3.48.0"
  sha256 arm:   "0845bac2ce67afca5b10527a674f659e26a1374f43d1a3413c428dcbc4b963d2",
         intel: "c7173ca76f9842b430bdf6584a1bfe1eae28e5e6a7582ece015660609cf6d8b3"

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
