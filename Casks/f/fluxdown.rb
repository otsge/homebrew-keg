cask "fluxdown" do
  arch arm: "arm64", intel: "x64"

  version "0.6.13"
  sha256 arm:   "dc04116c5604f38cde9152f922b74cb85f1403f7e4e1957d264f342761d44f25",
         intel: "d69db937d0d86fc309f1f59413a5555f713cbf149b041ea015bbb6a2611d4e10"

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
