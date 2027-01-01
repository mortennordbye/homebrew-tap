cask "headroom-finance" do
  arch arm: "arm64", intel: "x64"

  version "3.77.1"
  sha256 arm:   "20e33dd84bf3f0bd3d97ce116e96c3c55e08c9e1afbc9ec12d640816b3779238",
         intel: "a76f9ba97e3a19ca3db299ea0970efbe3b446f94ff5b2ef0cb0a7c5456ac8faf"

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
