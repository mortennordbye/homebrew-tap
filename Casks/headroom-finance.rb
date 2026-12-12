cask "headroom-finance" do
  arch arm: "arm64", intel: "x64"

  version "3.55.5"
  sha256 arm:   "28cbda6bf936665450e18f14df7a1acc4c9db7d7ef08667efbd714304433f3a4",
         intel: "ae6fe3f879141bf75569a6f01464a1477ad9aefaa7ceddd5171a19e0bf0a1856"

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
