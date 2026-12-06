cask "headroom-finance" do
  arch arm: "arm64", intel: "x64"

  version "3.36.4"
  sha256 arm:   "a49a22806f31eebf35ad5bb7bc830d190d4236a717840245deb2d398f0e93583",
         intel: "73251f860ce91e3f979377407af869a114dc666dee488c7bc4a73175da7b8bb9"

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
