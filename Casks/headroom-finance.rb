cask "headroom-finance" do
  arch arm: "arm64", intel: "x64"

  version "3.40.0"
  sha256 arm:   "503b03aa15dd4d089f7b5ae8e36d0d69fb968cffd2542ba1cb085510ebce264e",
         intel: "c99f622607b3daed7c888bde498563445f8dbdf7306a4bea4af79d2b81e2c576"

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
