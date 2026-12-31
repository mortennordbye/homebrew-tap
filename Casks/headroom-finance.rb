cask "headroom-finance" do
  arch arm: "arm64", intel: "x64"

  version "3.61.3"
  sha256 arm:   "c7d6cbc0e5ff4430dee38791ebf6a2094f3025dcb6ee90ed86394fb644bf210e",
         intel: "3982f375fb66fcf9cd39001ebfe306dd6f8e44983dfacc6d8bbbad36695f1bec"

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
