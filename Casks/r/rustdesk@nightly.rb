cask "rustdesk@nightly" do
  arch arm: "aarch64", intel: "x86_64"
  url_end = on_system_conditional macos: ".dmg", linux: ".AppImage"

  version "1.5.5,1797904259000"
  sha256 arm:          "7be4c8f38af9682c8a4aafbf0bd950884dd5563f2d4d981558c7a4197eeac9ff",
         intel:        "7436ed39ebab4b976e21fbfabbbe3fc7d9cbb65334f1870ffe1a704d22f1eea2",
         arm64_linux:  "dfdcce30826444e3439b13403ffcaeb2c85e5a7b2be393ec5d8ab8d87ee6df23",
         x86_64_linux: "cd72b4e39534bb4e1d7ab7df3f3c4812288ab7d2780220489c9adbe9ec3b3d20"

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
