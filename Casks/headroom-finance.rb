cask "headroom-finance" do
  arch arm: "arm64", intel: "x64"

  version "3.77.0"
  sha256 arm:   "2b192c707da960dad88875223f3438687d8bd1d2cf5f47bc0c7d66f9e03240c8",
         intel: "b5dbf94be54e001f339a77a1db783c91b8c0358fb352c3d8ae08da512bb1ba31"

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
