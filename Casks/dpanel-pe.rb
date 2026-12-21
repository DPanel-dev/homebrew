cask "dpanel-pe" do
  arch arm: "arm64", intel: "amd64"

  version "1.11.4,202611301823"
  sha256 arm:   "99fc463cc34a6618ee4e9a889389605f01ebe8435e92cfe00ef16ebfb4207074",
         intel: "7f0f12157f541c2325237b75ad5acbcae1baae18467e93382d1d6b2a04eed718"

  url "https://github.com/donknap/dpanel/releases/download/v#{version.before_comma}/dpanel-desktop-pe-darwin-#{arch}.app.zip"
  name "DPanelDesktop PE"
  desc "Desktop app for managing Docker and Podman containers"
  homepage "https://dpanel.cc/"

  conflicts_with cask: "dpanel"
  depends_on :macos

  app "dpanel-desktop.app"

  zap trash: "~/.dpanel"
end
