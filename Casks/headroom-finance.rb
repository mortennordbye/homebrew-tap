cask "headroom-finance" do
  arch arm: "arm64", intel: "x64"

  version "3.52.0"
  sha256 arm:   "8807c59d44f6b4cc2b120245830eeeb1169410b13a8b71301425bd8605146cfa",
         intel: "ed02d38b9145298d9596fba3f24d213a3bb8cf4e41ffecf96be978c2081b02da"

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
