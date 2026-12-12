cask "headroom-finance" do
  arch arm: "arm64", intel: "x64"

  version "3.50.2"
  sha256 arm:   "edd98568f9fac90c5b267b101af45058d32bbaaf0fe9d2fc8869ffd09526293b",
         intel: "3ac163a7b19f758b626ca461acca66061c8d550a1c4ed5e24a111457b4e908f8"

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
