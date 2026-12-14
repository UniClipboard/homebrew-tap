cask "uniclipboard" do
  version "2.5.1,2"

  on_arm do
    sha256 "b716c7ce1b9df5ab8c19ba8e483a51c9de1f6e52824cf8931a1ad84ad69a8538"

    url "https://github.com/UniClipboard/UniClipboard/releases/download/desktop%2Fv2.5.1-build.2/uniclipboard-2.5.1-build.2-darwin-arm64.dmg"
  end
  on_intel do
    sha256 "2aa095ae16a8095321462e1cb23b0b1df92e61140027624864cac1f4ea773775"

    url "https://github.com/UniClipboard/UniClipboard/releases/download/desktop%2Fv2.5.1-build.2/uniclipboard-2.5.1-build.2-darwin-amd64.dmg"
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
