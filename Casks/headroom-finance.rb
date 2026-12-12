cask "headroom-finance" do
  arch arm: "arm64", intel: "x64"

  version "3.50.1"
  sha256 arm:   "5f55aa22d8d3a972e55412b62768f5f046bd71cc152b5eb3c30ed5e3bdedec16",
         intel: "235fcd5406047fa889624fc80bf3c6f8bcdbf8a4278bf2c0e238d432bee3c00a"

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
