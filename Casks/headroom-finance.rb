cask "headroom-finance" do
  arch arm: "arm64", intel: "x64"

  version "3.36.8"
  sha256 arm:   "272571bc3af556320c775603a184c07d57a629673367574f0e78d85c06c3827c",
         intel: "d3d86281447d0fcf98528f0dbaa42dcaa39cf7f5e6305ea8ab8ac32a524ca3ac"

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
