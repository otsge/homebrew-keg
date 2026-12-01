cask "rustdesk@nightly" do
  arch arm: "aarch64", intel: "x86_64"
  url_end = on_system_conditional macos: ".dmg", linux: ".AppImage"

  version "1.5.3,1796088273000"
  sha256 arm:          "54299e5be28330c9f59e8baa40622190a2d48ffba7fdb2d063879a56cb907440",
         intel:        "9e75801cf72a7f60beb9a55aa6aa85393a2f7890dfa13db829ece64e97d02eef",
         arm64_linux:  "403f983d5034310ad106bdbf965c70c0dd71aeb9176f3c77bc8e48b4fed75a87",
         x86_64_linux: "9ffc672efa767e49c3038fe7099b666dc55a4cebc0b90e8208a180a5acd5ff4d"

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
