cask "headroom-finance" do
  arch arm: "arm64", intel: "x64"

  version "3.34.0"
  sha256 arm:   "904dc63bd68ebf66a4238afc5965970b99924d0d46306f7f3d6e841a391a6f1b",
         intel: "603111aabcf693e5734aab68f86a47faf27cc79cd2367718ec501c01a542d801"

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
