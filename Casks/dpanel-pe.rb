cask "dpanel-pe" do
  arch arm: "arm64", intel: "amd64"

  version "1.11.4,202612231726"
  sha256 arm:   "e8225505e0a5f671031263ae45ba13416aa91e45f98f9aacd2ad55abb79c5965",
         intel: "883f2f13b3b49bc895d80bb5e9f8c6776872fd42e70f1d8018e486fce7cede27"

  url "https://github.com/donknap/dpanel/releases/download/v#{version.before_comma}/dpanel-desktop-pe-darwin-#{arch}.app.zip"
  name "DPanelDesktop PE"
  desc "Desktop app for managing Docker and Podman containers"
  homepage "https://dpanel.cc/"

  conflicts_with cask: "dpanel"
  depends_on :macos

  app "dpanel-desktop.app"

  zap trash: "~/.dpanel"
end
