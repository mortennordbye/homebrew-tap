cask "headroom-finance" do
  arch arm: "arm64", intel: "x64"

  version "3.51.0"
  sha256 arm:   "f270f0657984cbc89d0d4fad62eb57ea22afd3577c85136962bb5f718c34d79a",
         intel: "9f0fe3cddd03698fc08f25b1e8ab528fa43b3a1599c1b00c1df4d5c214407e50"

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
