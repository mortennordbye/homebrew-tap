cask "headroom-finance" do
  arch arm: "arm64", intel: "x64"

  version "3.25.2"
  sha256 arm:   "8e3a469a31740a7f876d829126495a21a18633e97735a565f9ce4ac0879634ef",
         intel: "b28eb9db65423ce5aec93f74166c7f9788c54637c5504ba64aee46ce56389f45"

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
