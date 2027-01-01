cask "headroom-finance" do
  arch arm: "arm64", intel: "x64"

  version "3.79.0"
  sha256 arm:   "7bd439f2a0882b67812db748f1924ca5c402044bf073ab4b4c9db902bcc480f1",
         intel: "948323ec4c307ab963330a2020d3021498c37288cac4b7680d4bed5c885507e6"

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
