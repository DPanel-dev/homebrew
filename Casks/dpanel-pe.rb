cask "dpanel-pe" do
  arch arm: "arm64", intel: "amd64"

  version "1.11.3,202611301823"
  sha256 arm:   "21608099596a6e8b30b1292dbe1d7a100764efb7654a693e1237e41fc52496c9",
         intel: "3c733b38d67bb399eef6e6c47de559fb6c30324a0a2e34e0e26106317189df75"

  url "https://github.com/donknap/dpanel/releases/download/v#{version.before_comma}/dpanel-desktop-pe-darwin-#{arch}.app.zip"
  name "DPanelDesktop PE"
  desc "Desktop app for managing Docker and Podman containers"
  homepage "https://dpanel.cc/"

  conflicts_with cask: "dpanel"
  depends_on :macos

  app "dpanel-desktop.app"

  zap trash: "~/.dpanel"
end
