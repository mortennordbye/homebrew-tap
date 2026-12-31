cask "headroom-finance" do
  arch arm: "arm64", intel: "x64"

  version "3.61.4"
  sha256 arm:   "802d9b21453a407f091bbac2bb78b7a10e4ae640d3c0160f26c7541f6f3cd125",
         intel: "9fa62953f1ee108966dccee272f178f03dcef88ac871b284290da81f04586995"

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
