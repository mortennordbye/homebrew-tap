cask "headroom-finance" do
  arch arm: "arm64", intel: "x64"

  version "3.72.1"
  sha256 arm:   "d6d37c52f24c37041d63ec5db4a78ca8ecfa3573c2eb296ca8beac15a8c4a70f",
         intel: "b5a2aeb38dcf889a06e8a26f245d09e30610110d1ba27836a8ac56b7063e9317"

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
