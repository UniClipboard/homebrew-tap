cask "uniclipboard" do
  version "2.6.0,7"

  on_arm do
    sha256 "b16bcb3a51b4421ba2932570ce40dc2b93678015fc63610eb4e950cf8462099b"

    url "https://github.com/UniClipboard/UniClipboard/releases/download/desktop%2Fv2.6.0-build.7/uniclipboard-2.6.0-build.7-darwin-arm64.dmg"
  end
  on_intel do
    sha256 "573dee7bf549cf08f4141ce2e37cdb15a5350805a8e99a047df96152642b6a5c"

    url "https://github.com/UniClipboard/UniClipboard/releases/download/desktop%2Fv2.6.0-build.7/uniclipboard-2.6.0-build.7-darwin-amd64.dmg"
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
