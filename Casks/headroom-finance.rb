cask "headroom-finance" do
  arch arm: "arm64", intel: "x64"

  version "3.30.0"
  sha256 arm:   "ff00359a02f45e6ffa972c99fdb315c93a7b3e46dc809cf0fec467ed04e74b38",
         intel: "4e72817510b7b6253cdb4374edc3f309b77c00fe0e00da5ba8e8875f22e37840"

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
