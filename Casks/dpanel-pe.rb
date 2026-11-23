cask "dpanel-pe" do
  arch arm: "arm64", intel: "amd64"

  version "1.11.3,202611011130"
  sha256 arm:   "87bfe61e50d3ca4203c96a4feaccedfb237e5e32496d823427364a0ba8c167f7",
         intel: "18d2520ca98878b2ace44527ea46b8aaddcb859403cb33adf3c4ebc580647273"

  url "https://github.com/donknap/dpanel/releases/download/v#{version.before_comma}/dpanel-desktop-pe-darwin-#{arch}.app.zip"
  name "DPanelDesktop PE"
  desc "Desktop app for managing Docker and Podman containers"
  homepage "https://dpanel.cc/"

  conflicts_with cask: "dpanel"
  depends_on :macos

  app "dpanel-desktop.app"

  zap trash: "~/.dpanel"
end
