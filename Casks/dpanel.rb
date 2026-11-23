cask "dpanel" do
  arch arm: "arm64", intel: "amd64"

  version "1.11.3,202611011130"
  sha256 arm:   "d59f6a1f9ae236503ddb1fbcefc35a8e33ff5461621cb2c3b1afcef7aa41ac7d",
         intel: "939637c5ba5f4ae8903d8b0b4a90768d45c4fa2aabe81957e718baf69f4d2477"

  url "https://github.com/donknap/dpanel/releases/download/v#{version.before_comma}/dpanel-desktop-ce-darwin-#{arch}.app.zip"
  name "DPanelDesktop"
  desc "Desktop app for managing Docker and Podman containers"
  homepage "https://dpanel.cc/"

  conflicts_with cask: "dpanel-pe"
  depends_on :macos

  app "dpanel-desktop.app"

  zap trash: "~/.dpanel"
end
