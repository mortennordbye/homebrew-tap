cask "headroom-finance" do
  arch arm: "arm64", intel: "x64"

  version "3.24.1"
  sha256 arm:   "482d72786115594cb0b11593a6cd716b5be4e77a3b92e7c0a00ec767f719dd6e",
         intel: "87fc7b64d3ab859b1a1ac2a8d2f929abc67ae733c129b3c9d67de527ddcd382c"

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
