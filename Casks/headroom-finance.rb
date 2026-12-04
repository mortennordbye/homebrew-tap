cask "headroom-finance" do
  arch arm: "arm64", intel: "x64"

  version "3.25.0"
  sha256 arm:   "58c7e54050727193de9ce06b4a9eeb12fea44d4dbc40b9180599cfe7a0902a7c",
         intel: "da738aca0c6397dd4a2536859112e8b7b263abed18477b9ff817d3ac089a11ab"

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
