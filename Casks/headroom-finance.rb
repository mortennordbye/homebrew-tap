cask "headroom-finance" do
  arch arm: "arm64", intel: "x64"

  version "3.46.0"
  sha256 arm:   "32fbf798e55005b18e6bbda8935e097f7fd2f8e23684fee246c7bc0f0af045c5",
         intel: "571d656f6b3c25ef791a6cb243c09a13cd8a6ad3f2f99949e9f8d7e9ba71dcf7"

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
