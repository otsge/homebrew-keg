cask "rustdesk@nightly" do
  arch arm: "aarch64", intel: "x86_64"
  url_end = on_system_conditional macos: ".dmg", linux: ".AppImage"

  version "1.5.5,1797383453000"
  sha256 arm:          "26ca223696fc0f5bbc00dafe95486068b7b2fcbe1e24da969337b8895e38c6d3",
         intel:        "49756095fce76a4fb8afa06c0362c19c1cd64cfa292483f9e038dc9df81bf3bc",
         arm64_linux:  "35d7216de054946d6d34ccd7dc72af26e4693b058f0d36ef524f2f9da85f5618",
         x86_64_linux: "927e4bdaa9309fbb4aefe9cf4edea26af6428b0481c31ae641999acf9c98d3eb"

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
