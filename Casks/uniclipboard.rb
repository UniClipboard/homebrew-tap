cask "uniclipboard" do
  version "2.9.0,8"

  on_arm do
    sha256 "1c224854ddada882608044602cf87a4fb76ead3034daf40eab012bc379348bc7"

    url "https://github.com/UniClipboard/UniClipboard/releases/download/desktop%2Fv2.9.0-build.8/uniclipboard-2.9.0-build.8-darwin-arm64.dmg"
  end
  on_intel do
    sha256 "32e74d4796e61342a94dce0842eed98799aba37ce0b89f15c8fdc40e02211f81"

    url "https://github.com/UniClipboard/UniClipboard/releases/download/desktop%2Fv2.9.0-build.8/uniclipboard-2.9.0-build.8-darwin-amd64.dmg"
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
