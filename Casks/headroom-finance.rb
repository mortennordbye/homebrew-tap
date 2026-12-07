cask "headroom-finance" do
  arch arm: "arm64", intel: "x64"

  version "3.41.3"
  sha256 arm:   "50bda3f2965b4a0bf060025d351b14fec9f35a63acd6289b008c536a70cb831d",
         intel: "261e9bdd40e2b16c800681546443d4b9853e01907ec37915236a8955868e6ed3"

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
