cask "rar" do
  arch arm: "arm64", intel: "x64"

  on_arm do
    version "7.30"
    sha256 "c13cb0b0c28c20c2665183641cb98e603208f4ed0bce25eadaffa757ef4c2a49"

    url "https://www.rarlab.com/rar/rarmacos-#{arch}-#{version.no_dots}.tar.gz"

    livecheck do
      url "https://www.rarlab.com/download.htm"
      regex(/>\s*RAR\s+for\s+macOS.*?v?(\d+(:?\.\d+)+)\s*</i)
    end
  end
  on_intel do
    version "7.23"
    sha256 "da1fb3c3d7748136c9b369b683d574b372cb1ed049a634a81f85d93918346d8f"

    url "https://www.rarlab.com/rar/rarmacos-#{arch}-#{version.no_dots}.tar.gz"

    livecheck do
      skip "Legacy version"
    end
  end

  name "RAR Archiver"
  desc "Archive manager for data compression and backups"
  homepage "https://www.rarlab.com/"

  depends_on :macos

  binary "rar/rar"
  binary "rar/unrar"
  artifact "rar/default.sfx", target: "#{HOMEBREW_PREFIX}/lib/default.sfx"
  artifact "rar/rarfiles.lst", target: "#{HOMEBREW_PREFIX}/etc/rarfiles.lst"

  postflight_steps do
    run "xattr",
        args: ["-cr", "{{caskroom_path}}"]
  end

  zap :not_required
end
