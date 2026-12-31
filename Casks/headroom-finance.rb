cask "headroom-finance" do
  arch arm: "arm64", intel: "x64"

  version "3.69.0"
  sha256 arm:   "edc02abe212202eaf0e6f3688b49cef2b48ac769f573f72af8f128ee975c2a5f",
         intel: "828568f71649e3714e3fb8d9dae313fdb30fd1af392b0193e8a5005ce5671fc8"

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
