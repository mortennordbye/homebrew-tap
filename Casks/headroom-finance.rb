cask "headroom-finance" do
  arch arm: "arm64", intel: "x64"

  version "3.55.3"
  sha256 arm:   "c1ac1d3e65e7888f76a0a9142a478d359baff8f7964f492deacc725762198ee6",
         intel: "8f6c5bbf7489287c7c96b1d2851f41bef70d4dae0ca179e19cdcf18d2d1acda1"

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
