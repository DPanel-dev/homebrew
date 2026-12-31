cask "dpanel" do
  arch arm: "arm64", intel: "amd64"

  version "1.11.5,202612231726"
  sha256 arm:   "8181626234f467ad21c54192f5d275f422cecd21bb66eb9f0f7ed39e7149173c",
         intel: "327b9365c7376e848e8d09730541557bf725c916e356ab82891f78b833e4481b"

  url "https://github.com/donknap/dpanel/releases/download/v#{version.before_comma}/dpanel-desktop-ce-darwin-#{arch}.app.zip"
  name "DPanelDesktop"
  desc "Desktop app for managing Docker and Podman containers"
  homepage "https://dpanel.cc/"

  conflicts_with cask: "dpanel-pe"
  depends_on :macos

  app "dpanel-desktop.app"

  zap trash: "~/.dpanel"
end
