cask "uniclipboard" do
  version "2.4.0,6"

  on_arm do
    sha256 "643d7df2ad6d5d18b9b13fc2f63f20445bc741bd75ab8f827c81e41604f9cdc1"

    url "https://github.com/UniClipboard/UniClipboard/releases/download/desktop%2Fv2.4.0-build.6/uniclipboard-2.4.0-build.6-darwin-arm64.dmg"
  end
  on_intel do
    sha256 "8b3aa4d306dd68cff8ec5aa94f1d1355128fdf96e998e689d484539e83132f68"

    url "https://github.com/UniClipboard/UniClipboard/releases/download/desktop%2Fv2.4.0-build.6/uniclipboard-2.4.0-build.6-darwin-amd64.dmg"
  end

  name "Unic"
  desc "Cross-device clipboard synchronization"
  homepage "https://uniclipboard.app/"

  livecheck do
    url "https://release.uniclipboard.app/v1/desktop/stable.json"
    strategy :json do |json|
      version = json.dig("identity", "version")
      build = json.dig("identity", "buildNumber")
      next if version.blank? || build.blank?

      "#{version},#{build}"
    end
  end

  depends_on macos: :ventura

  app "UniClipboard.app"

  zap trash: [
    "~/Library/Application Support/app.uniclipboard.desktop",
    "~/Library/Application Support/app.uniclipboard.desktop-upgrade-backups",
    "~/Library/Caches/app.uniclipboard.desktop",
    "~/Library/Logs/app.uniclipboard.desktop",
    "~/Library/Preferences/app.uniclipboard.desktop.plist",
    "~/Library/WebKit/app.uniclipboard.desktop",
    "~/Library/WebKit/app.uniclipboard.desktop.ui",
  ]
end
