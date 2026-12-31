cask "uniclipboard" do
  version "2.10.0,1"

  on_arm do
    sha256 "7efed970df2e48eccc14b0885aba309b85fe65c0a12cc0530785242ba21e4742"

    url "https://github.com/UniClipboard/UniClipboard/releases/download/desktop%2Fv2.10.0-build.1/uniclipboard-2.10.0-build.1-darwin-arm64.dmg"
  end
  on_intel do
    sha256 "4ef6c28ba2a4a08ce07610eb830117b4d049279808627aa4d977903d2173d834"

    url "https://github.com/UniClipboard/UniClipboard/releases/download/desktop%2Fv2.10.0-build.1/uniclipboard-2.10.0-build.1-darwin-amd64.dmg"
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
