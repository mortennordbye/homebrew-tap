cask "headroom-finance" do
  arch arm: "arm64", intel: "x64"

  version "3.41.8"
  sha256 arm:   "cdde76de7d0601d73c0d86cbbb412a476b7d4cdaf693dc80e175161a8f7df551",
         intel: "da7cea254f02fd57503d91b61f8fb6838d414722103c70ee9f6a8f70f6065364"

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
