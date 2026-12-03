cask "fluxdown" do
  arch arm: "arm64", intel: "x64"

  version "0.6.10"
  sha256 arm:   "b52479a5ec44d5baf0065bbf88e776bcabeef352197c314e5d831be8592fbd9b",
         intel: "cbeba53da9065be651cb326b3ffd9d9827107e151c012efe93db02bc2aabf1b3"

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
