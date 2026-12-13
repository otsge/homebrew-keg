cask "stash-app" do
  version "0.32.1"
  sha256 "230fdb19bf4a6043c58ebecd6f8f7d360b1ed384734ff6ab1aee949038beec4c"

  url "https://github.com/stashapp/stash/releases/download/v#{version}/Stash.app.zip"
  name "Stash"
  desc "Organizer for your porn, written in Go"
  homepage "https://stashapp.cc/"

  conflicts_with cask: "stash-app@dev"
  depends_on macos: :ventura

  app "Stash.app"

  # zap trash: [
  # ]
end
