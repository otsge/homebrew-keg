cask "rustdesk@nightly" do
  arch arm: "aarch64", intel: "x86_64"
  url_end = on_system_conditional macos: ".dmg", linux: ".AppImage"

  version "1.5.5,1798246344000"
  sha256 arm:          "870e54455035d0722708018a12267e0df12745c568ddaca3e593a3feb95d4f9a",
         intel:        "3d0b3058ced4e0aa3889099a602892e3f6cf4310cd56da7942b81c1a23b9583e",
         arm64_linux:  "581ecf0e21608b5a6c71787d99f1af69b16a2385dc192ccff209e3d708241004",
         x86_64_linux: "2b6549e5b23ea86e7a851c75719970e449d57dc100ca9b2cb958917755aabbc9"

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
