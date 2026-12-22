cask "headroom-finance" do
  arch arm: "arm64", intel: "x64"

  version "3.60.1"
  sha256 arm:   "d17a73c4a1007ff50d0d2f1db80fcf393d67494e59181693b906df9d9690ea40",
         intel: "289d0fea875d8df1ec2a5899a33f15d0669992f4291248db4f1217dd811104c7"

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
