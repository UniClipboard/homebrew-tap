cask "uniclipboard" do
  version "2.5.0,8"

  on_arm do
    sha256 "aaf94382e3967f49b7a2641ef3e74fed2462621e710fa67375d49f05901049cb"

    url "https://github.com/UniClipboard/UniClipboard/releases/download/desktop%2Fv2.5.0-build.8/uniclipboard-2.5.0-build.8-darwin-arm64.dmg"
  end
  on_intel do
    sha256 "537b530d9871e5924faef9bbcedd7092d578365da79b62b1551784423b8aa509"

    url "https://github.com/UniClipboard/UniClipboard/releases/download/desktop%2Fv2.5.0-build.8/uniclipboard-2.5.0-build.8-darwin-amd64.dmg"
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
