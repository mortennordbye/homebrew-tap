cask "headroom-finance" do
  arch arm: "arm64", intel: "x64"

  version "3.36.12"
  sha256 arm:   "dc1567ea5fbc0fc0cdd06baa20c22cdca739f5f55a264324617d8a0e5edebb20",
         intel: "dccc2fd7e323f90697afcf3eff83f24c2011634770a4089f2703a7ca789d1a80"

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
