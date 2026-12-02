cask "headroom-finance" do
  arch arm: "arm64", intel: "x64"

  version "3.24.2"
  sha256 arm:   "aed0429d1d7f54b017446ab4f77e20c737d2166f2e73d0dd9b235ca73fe49c20",
         intel: "b5e48bde2683218454715ce32e41c33dd13365c5128f6ce36afd3f9d22d619df"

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
