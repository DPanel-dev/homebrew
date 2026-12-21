cask "dpanel" do
  arch arm: "arm64", intel: "amd64"

  version "1.11.4,202611301823"
  sha256 arm:   "5d44a9b6632c6ea40e5afde5f72d919b6cc6371e08d109a7cc4672b9b443138f",
         intel: "7b68d2262a11e96011f1c6375bdede29081ff5946c9038d2ab75aae9f131a30d"

  url "https://github.com/donknap/dpanel/releases/download/v#{version.before_comma}/dpanel-desktop-ce-darwin-#{arch}.app.zip"
  name "DPanelDesktop"
  desc "Desktop app for managing Docker and Podman containers"
  homepage "https://dpanel.cc/"

  conflicts_with cask: "dpanel-pe"
  depends_on :macos

  app "dpanel-desktop.app"

  zap trash: "~/.dpanel"
end
