cask "dpanel-pe" do
  arch arm: "arm64", intel: "amd64"

  version "1.11.3,202611271543"
  sha256 arm:   "2cf80857f3fe8b82b5b45d78c0b20f4d6d098100305aa0e51abaf36ddad4c987",
         intel: "2af50dda8021c7d0d5014d12a30f0846fe26eda42ec8f62e774c2a274e2dcf85"

  url "https://github.com/donknap/dpanel/releases/download/v#{version.before_comma}/dpanel-desktop-pe-darwin-#{arch}.app.zip"
  name "DPanelDesktop PE"
  desc "Desktop app for managing Docker and Podman containers"
  homepage "https://dpanel.cc/"

  conflicts_with cask: "dpanel"
  depends_on :macos

  app "dpanel-desktop.app"

  zap trash: "~/.dpanel"
end
