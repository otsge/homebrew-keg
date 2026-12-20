cask "rustdesk@nightly" do
  arch arm: "aarch64", intel: "x86_64"
  url_end = on_system_conditional macos: ".dmg", linux: ".AppImage"

  version "1.5.5,1797727990000"
  sha256 arm:          "1aae9055968c5eedfb560f2049604d7ef464a93557791582469133dd12e15589",
         intel:        "44b60dfc911fcacce31fabfefcb599bf8d85deb55503cb94c13a442f72c73377",
         arm64_linux:  "94136d82cf455f2f85eb1086aa620e5515dab7e73708c7986a7ae6c8dab7edee",
         x86_64_linux: "7bccfa6c6509bed52fdfc9f2b7b53c3a627ba0f0ea76e3b6e398a7817b32be28"

  on_macos do
    depends_on macos: :monterey

    app "RustDesk.app"

    uninstall quit: "com.carriez.rustdesk"

    zap trash: [
      "/Library/LaunchAgents/com.carriez.RustDesk_server.plist",
      "/Library/LaunchDaemons/com.carriez.RustDesk_service.plist",
      "~/Library/Logs/RustDesk",
      "~/Library/Preferences/com.carriez.RustDesk",
      "~/Library/Saved Application State/com.carriez.rustdesk.savedState",
    ]
  end
  on_linux do
    app_image "rustdesk-#{version.csv.first}-#{arch}.AppImage",
              target: "RustDeskNightly.AppImage"
  end

  url "https://github.com/rustdesk/rustdesk/releases/download/nightly/rustdesk-#{version.csv.first}-#{arch}#{url_end}"
  name "RustDesk"
  desc "Open source virtual/remote desktop application"
  homepage "https://rustdesk.com/"

  livecheck do
    url "https://github.com/rustdesk/rustdesk/releases"
    regex(/^rustdesk[._-]v?(\d+(?:\.\d+)+)[._-]aarch64.dmg$/i)
    strategy :github_releases do |json, regex|
      json.map do |release|
        next if release["tag_name"] != "nightly"
        next if release["draft"]

        release["assets"]&.map do |asset|
          match = asset["name"]&.match(regex)
          next if match.blank?

          updated = asset["updated_at"]
          nightly_version = DateTime.parse(updated).strftime("%Q")

          "#{match[1]},#{nightly_version}"
        end
      end.flatten
    end
  end

  conflicts_with cask: "rustdesk"
end
