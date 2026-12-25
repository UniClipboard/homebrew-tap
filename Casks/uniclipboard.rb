cask "uniclipboard" do
  version "2.8.0,5"

  on_arm do
    sha256 "ee57974d6ede69ec32529fe0801aaa0a10c4c02594e678e930fda3d0c31aebc1"

    url "https://github.com/UniClipboard/UniClipboard/releases/download/desktop%2Fv2.8.0-build.5/uniclipboard-2.8.0-build.5-darwin-arm64.dmg"
  end
  on_intel do
    sha256 "4eaade60e89410af61118b27c829c55ad0bcd895610192509d18ad9a2dd0e5af"

    url "https://github.com/UniClipboard/UniClipboard/releases/download/desktop%2Fv2.8.0-build.5/uniclipboard-2.8.0-build.5-darwin-amd64.dmg"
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
