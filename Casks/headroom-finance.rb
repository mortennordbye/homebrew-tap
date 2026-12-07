cask "headroom-finance" do
  arch arm: "arm64", intel: "x64"

  version "3.39.2"
  sha256 arm:   "0302a15e3b8898e29f67622ca78a61f68ce82c5a5a1c75ce1473466a2005127a",
         intel: "a4d550b38f2d4f6a88a0ee4b2bc8e17979d5a10d7ffdbe87449da05203b66bfc"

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
