cask "headroom-finance" do
  arch arm: "arm64", intel: "x64"

  version "3.55.8"
  sha256 arm:   "2b9f0425cb55c47ef2287c7037fcc5636349206ed9d1839a9ef934e960ff9ec2",
         intel: "3aa5a6d33c9d3f5a93a0f60e13f39acf7e61a1ace42f4fd2c1e99b2f2ec5f5b3"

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
