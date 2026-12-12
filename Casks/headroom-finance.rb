cask "headroom-finance" do
  arch arm: "arm64", intel: "x64"

  version "3.53.0"
  sha256 arm:   "2702f786ec12953e9057ac0d6408fa6ea0e9c3d0c658a43cfac2fc04d6a8e8f8",
         intel: "42763c3fcaf28310cba12eb6893149a5c7ff5a82afe00833c254ac9fa94a7b7e"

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
