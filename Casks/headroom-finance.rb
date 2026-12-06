cask "headroom-finance" do
  arch arm: "arm64", intel: "x64"

  version "3.36.6"
  sha256 arm:   "db28b41b427833769754b5ffaeaa1fbc4c651fa8fddf30af0dc7e2ea269c5cd9",
         intel: "ed0e1596de860211458cea88686bc2ca70ac50cac9f771687f729648751462f3"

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
