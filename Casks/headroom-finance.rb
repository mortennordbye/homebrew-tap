cask "headroom-finance" do
  arch arm: "arm64", intel: "x64"

  version "3.55.6"
  sha256 arm:   "361a9116458f4e905982dfac5a2fe2b00c375bb242124d6e0297e0166673fac7",
         intel: "dcb453f6f56f1023c3710faaf814f0ec6076f1a68e926d277721e3ddf74d2812"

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
