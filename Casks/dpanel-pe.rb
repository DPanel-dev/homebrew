cask "dpanel-pe" do
  arch arm: "arm64", intel: "amd64"

  version "1.11.5,202612231726"
  sha256 arm:   "78494334ad7a708a9c05c111db5d305bdb5018c895bcc71576ccce90644e98a1",
         intel: "521fc99ecacdd0f5cb7e86f12910e6b727d6eaaa65a05fa114d8ded0921f14de"

  url "https://github.com/donknap/dpanel/releases/download/v#{version.before_comma}/dpanel-desktop-pe-darwin-#{arch}.app.zip"
  name "DPanelDesktop PE"
  desc "Desktop app for managing Docker and Podman containers"
  homepage "https://dpanel.cc/"

  conflicts_with cask: "dpanel"
  depends_on :macos

  app "dpanel-desktop.app"

  zap trash: "~/.dpanel"
end
