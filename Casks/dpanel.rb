cask "dpanel" do
  arch arm: "arm64", intel: "amd64"

  version "1.11.3,202611271543"
  sha256 arm:   "f81ca3ae9573042a9bfc9362ba58205512295c0676691fe9dc8ad3acceff3a6c",
         intel: "b0fbed7333745198a1b85edda13ef55bdb05919bea327f800cd280733d72acf7"

  url "https://github.com/donknap/dpanel/releases/download/v#{version.before_comma}/dpanel-desktop-ce-darwin-#{arch}.app.zip"
  name "DPanelDesktop"
  desc "Desktop app for managing Docker and Podman containers"
  homepage "https://dpanel.cc/"

  conflicts_with cask: "dpanel-pe"
  depends_on :macos

  app "dpanel-desktop.app"

  zap trash: "~/.dpanel"
end
