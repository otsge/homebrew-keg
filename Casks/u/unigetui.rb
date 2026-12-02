cask "unigetui" do
  arch arm: "arm64", intel: "x64"

  version "2026.3.6"
  sha256 arm:   "e204d9fb7ac5c3636385601aaef90c82729f79883770f5c59a0472d2519d83f5",
         intel: "17f4686646410a8e00343d8cf64d933ded15a1aa221aad76ac9aea7be218b291"

  url "https://github.com/Devolutions/UniGetUI/releases/download/v#{version}/UniGetUI.macos-#{arch}.dmg"
  name "UniGetUI"
  desc "GUI for the most common CLI package managers"
  homepage "https://devolutions.net/unigetui/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :monterey

  app "UniGetUI.app"

  postflight_steps do
    run "xattr",
        args: ["-cr", "{{appdir}}/UniGetUI.app"]
  end

  zap trash: [
    "~/Library/Application Support/UniGetUI",
    "~/Library/Preferences/io.github.marticliment.unigetui.plist",
  ]
end
