cask "headroom-finance" do
  arch arm: "arm64", intel: "x64"

  version "3.55.13"
  sha256 arm:   "ab82bd90142d2d8ea711e72b008eb58fb3497d63ef6cad52856dbe40ff68f9c0",
         intel: "dbdd92dccbacfe91d1019e3aeb204bd3acf3b2969d15b6f0b98fb630030bf1ff"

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
