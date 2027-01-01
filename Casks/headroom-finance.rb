cask "headroom-finance" do
  arch arm: "arm64", intel: "x64"

  version "3.74.0"
  sha256 arm:   "0d4e2e7346e7e538a8bb4d1b86630fe36b136ae9fe41fc69e19ab7b4e29d1f35",
         intel: "5a6a6bc516eaf47d7a3800f54bd32e6b5531d12880b75bf805a85827458677f3"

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
