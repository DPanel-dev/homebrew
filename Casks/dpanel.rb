cask "dpanel" do
  arch arm: "arm64", intel: "amd64"

  version "1.11.4,202612231726"
  sha256 arm:   "d6176924ce950cb51b5f14d1d81cbe8d2e3e4f602b7485f9c9f02815957be301",
         intel: "85bb2102c313fde30214a9308644816d00dc1c47493d06343a10853e980ab93e"

  url "https://github.com/donknap/dpanel/releases/download/v#{version.before_comma}/dpanel-desktop-ce-darwin-#{arch}.app.zip"
  name "DPanelDesktop"
  desc "Desktop app for managing Docker and Podman containers"
  homepage "https://dpanel.cc/"

  conflicts_with cask: "dpanel-pe"
  depends_on :macos

  app "dpanel-desktop.app"

  zap trash: "~/.dpanel"
end
