cask "headroom-finance" do
  arch arm: "arm64", intel: "x64"

  version "3.37.0"
  sha256 arm:   "67fe996c37d06d30e90120e695d7f9077d6520484c6960b3e821188b67d3f11b",
         intel: "d1bd27bd173c1025bfb56854e77d9b61802c376b1e001e5c5be6fbaed4321a67"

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
