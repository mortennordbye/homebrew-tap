cask "headroom-finance" do
  arch arm: "arm64", intel: "x64"

  version "3.55.2"
  sha256 arm:   "8b8316c2d909ef41ffec0cfbb759a2509a79498a97e22f65942b99f26c806df3",
         intel: "18d517017de3db25208c23b9fe62962b0787d1fb45bfa055460c31d789721c3f"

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
