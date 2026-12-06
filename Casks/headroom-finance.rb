cask "headroom-finance" do
  arch arm: "arm64", intel: "x64"

  version "3.36.5"
  sha256 arm:   "f599ab9e500430d6192c0c96f405bc187070a50f4175642f43c9cc654179e62a",
         intel: "09016a1e028f7d1465eaba9f6d47580ca6d17f90bfdde0d8c054b4d113cb0293"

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
