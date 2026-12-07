cask "headroom-finance" do
  arch arm: "arm64", intel: "x64"

  version "3.39.1"
  sha256 arm:   "5e66b6e8424794a25f176c4adba48e3020925d7df881cfc3067db68449f11d70",
         intel: "8da9d8970f6f09c0a318c2c78db104fd2b444e54259df47ac0fcd8adf78d8a01"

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
