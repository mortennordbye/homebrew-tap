cask "headroom-finance" do
  arch arm: "arm64", intel: "x64"

  version "3.60.4"
  sha256 arm:   "a5a6a85cea4a86b55c9f11296d03c97655143017076005319a967983bdbc612a",
         intel: "d6db0f4146197edaa8fcfe5b8493141723ddd9fc589becbf7e4999f069af2135"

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
