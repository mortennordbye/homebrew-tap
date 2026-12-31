cask "headroom-finance" do
  arch arm: "arm64", intel: "x64"

  version "3.63.0"
  sha256 arm:   "456b3ab2f8e935717a95ee1736724c2076782c511fc959d87dc9f50c3e7f30fd",
         intel: "06bd34908d06d957168175ac9c14cafd28c70ca33fde14be5e3e198b3082ae97"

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
