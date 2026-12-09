cask "fluxdown" do
  arch arm: "arm64", intel: "x64"

  version "0.6.11"
  sha256 arm:   "a4188d4ecfa975933668cdb5ae4103f7e2b585715bbce2b890ce3bd72e0016af",
         intel: "88793b80a461a6dfbab189e55225232cf6730d43de7b49a6e80bae7d70e8fa99"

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
