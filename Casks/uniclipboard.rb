cask "uniclipboard" do
  version "2.3.0,10"

  on_arm do
    sha256 "b8092528e5066746174e8d6a267c29b02ab7c02726cf576a0e6b0fab81b3c21c"

    url "https://github.com/UniClipboard/UniClipboard/releases/download/desktop%2Fv2.3.0-build.10/uniclipboard-2.3.0-build.10-darwin-arm64.dmg"
  end
  on_intel do
    sha256 "5c7d0721d1e8b06daa1e6792c5e33ac9db87901c2013a8c82f6d5e31f29c171e"

    url "https://github.com/UniClipboard/UniClipboard/releases/download/desktop%2Fv2.3.0-build.10/uniclipboard-2.3.0-build.10-darwin-amd64.dmg"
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
