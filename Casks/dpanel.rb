cask "dpanel" do
  arch arm: "arm64", intel: "amd64"

  version "1.11.3,202611301823"
  sha256 arm:   "f26da40a18a144b1edb313f11f940dfb4ec66ddb4149e4d90aed3799c07844c5",
         intel: "d40f0cc77c478d7f1ce4e749c6cff95a9333dbfd6244d8d344243af88ad289e8"

  url "https://github.com/donknap/dpanel/releases/download/v#{version.before_comma}/dpanel-desktop-ce-darwin-#{arch}.app.zip"
  name "DPanelDesktop"
  desc "Desktop app for managing Docker and Podman containers"
  homepage "https://dpanel.cc/"

  conflicts_with cask: "dpanel-pe"
  depends_on :macos

  app "dpanel-desktop.app"

  zap trash: "~/.dpanel"
end
