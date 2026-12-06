cask "headroom-finance" do
  arch arm: "arm64", intel: "x64"

  version "3.38.0"
  sha256 arm:   "c792508dc971f911b78405ab0aefd30eddd0d9740c43dc62e33d3e112f2aece4",
         intel: "202f3d5236e7f81a62aaf78bd31caa4d9c79bd554bee18e6fa9c685ab89032aa"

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
