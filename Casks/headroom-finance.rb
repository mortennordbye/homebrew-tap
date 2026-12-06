cask "headroom-finance" do
  arch arm: "arm64", intel: "x64"

  version "3.37.1"
  sha256 arm:   "9bd1a8ab7a2cee1bdb10dfcd8b3bec5c22c02227c13bd8b2c7c4416c2764f037",
         intel: "ade7cf1e3b2feb23a676a5533f4ee27e4ce866213a8d14b6e1db538aa56716ba"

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
