cask "headroom-finance" do
  arch arm: "arm64", intel: "x64"

  version "3.70.0"
  sha256 arm:   "871a1f4d0deb1c3882587d0d1883bfd76f846fc4d1ff745668f2305c5cb8d283",
         intel: "c43372278b1ce67bd87141fd3c65533c4afc86ce24b31825b67d610df415cf7f"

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
