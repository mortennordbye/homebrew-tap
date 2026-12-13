cask "headroom-finance" do
  arch arm: "arm64", intel: "x64"

  version "3.55.9"
  sha256 arm:   "7d461a15cf5691707c5a72147a031e72ba2b6b568979b9f85050b30497023e4f",
         intel: "12227e3d7ec6448736ced36a065f7e84bdb7e6f491e6f1990157958a48a3b634"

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
