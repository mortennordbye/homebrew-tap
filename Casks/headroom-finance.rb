cask "headroom-finance" do
  arch arm: "arm64", intel: "x64"

  version "3.76.0"
  sha256 arm:   "d90a04c28c7227262ed984593604ab2c29ec3c5df67ccc1ec085d53680ef94e2",
         intel: "7702aad5449b29a4be74b844572aebe43e604266c8f869c32f4168eb6fd26eef"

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
