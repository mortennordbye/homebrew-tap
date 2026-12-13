cask "headroom-finance" do
  arch arm: "arm64", intel: "x64"

  version "3.55.14"
  sha256 arm:   "aa5735cf3492344111b8fcb59ca3f190d548646a79806c166cee12762b21c6dc",
         intel: "9c6fd8a5daf83ce0e0ee5b6b4ce1457a3c93a2c0e69ca11aab72b1723ba8a718"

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
