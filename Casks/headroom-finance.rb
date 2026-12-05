cask "headroom-finance" do
  arch arm: "arm64", intel: "x64"

  version "3.26.0"
  sha256 arm:   "7f6b46e11c8ebbc1bd27e7e0eac9390cbddb89f90d7bb9734b5d259625c61707",
         intel: "ba801d9eefc06cbfaab8c0efe7268b648d7bf4d5a89c5e52f16196b9a663ee27"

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
