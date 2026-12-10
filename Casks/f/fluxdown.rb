cask "fluxdown" do
  arch arm: "arm64", intel: "x64"

  version "0.6.12"
  sha256 arm:   "1826341d7866da16e20638fc543bbee5f28ec9657c0f2e5db215ffb1544e3add",
         intel: "fb09745bc6c1ffb4c8a0efda44f95266dba5c662cccd2b08a39457cd7af7d285"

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
