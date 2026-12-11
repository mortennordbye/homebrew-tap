cask "headroom-finance" do
  arch arm: "arm64", intel: "x64"

  version "3.47.0"
  sha256 arm:   "dc77164488380fc8b04700f58566264ab314865a6c9e9552976a86725db19254",
         intel: "382cedee9bf231be75fb3bc2bbf53201db551c0df47e91bcf21f1edaf48ef01b"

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
