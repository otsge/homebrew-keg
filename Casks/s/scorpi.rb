cask "scorpi" do
  version "1.2.1"
  sha256 "11eaf385f27c29d1905f716e6a4538e8d0a55d64dd3ce8f6846f12f3f822613a"

  url "https://github.com/macos-fuse-t/scorpi/releases/download/#{version}/scorpi-macos-installer-#{version}.pkg"
  name "Scorpi"
  desc "Platform for reproducible Linux and Windows VM environments"
  homepage "https://fuse-t.org/scorpi"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  pkg "scorpi-macos-installer-#{version}.pkg"

  uninstall quit:    "scorpi.fuse-t.org",
            pkgutil: "scorpi.fuse-t.org.app",
            delete:  "/usr/local/bin/scorpi"

  zap trash: [
    "~/Library/Application Support/Scorpi",
    "~/Library/Logs/Scorpi",
  ]
end
