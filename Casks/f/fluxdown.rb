cask "fluxdown" do
  arch arm: "arm64", intel: "x64"

  version "0.6.14"
  sha256 arm:   "8e53aa8a9aa58d21c14cf1bdc033702251784a604e3bc14168af4ffc4b35d8b4",
         intel: "580b5b3ca8e1b2fcd77bfa482ed023e89fb084b8345e4808d7ea4a9f59e5aa4c"

  url "https://github.com/zerx-lab/FluxDown/releases/download/v#{version}/FluxDown-#{version}-macos-#{arch}.dmg"
  name "FluxDown"
  desc "Download manager with HTTP, FTP, BitTorrent and HLS/DASH streaming support"
  homepage "https://fluxdown.zerx.dev/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on :macos

  app "FluxDown.app"

  postflight_steps do
    run "xattr",
        args: ["-cr", "{{appdir}}/FluxDown.app"]
  end

  # zap trash: [
  # ]
end
