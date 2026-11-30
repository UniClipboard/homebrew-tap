cask "uniclipboard" do
  version "2.0.1,1"

  on_arm do
    sha256 "2deddddd35f9c735c9c61605fce9ac725f822457b6cc63642a12ffd8748bc140"

    url "https://github.com/UniClipboard/UniClipboard/releases/download/desktop%2Fv2.0.1-build.1/uniclipboard-2.0.1-build.1-darwin-arm64.dmg", verified: "github.com/UniClipboard/UniClipboard/"
  end
  on_intel do
    sha256 "141566dcfadf48542aaa77908985112aadec43bc453e9b9c98eef774f02b951b"

    url "https://github.com/UniClipboard/UniClipboard/releases/download/desktop%2Fv2.0.1-build.1/uniclipboard-2.0.1-build.1-darwin-amd64.dmg", verified: "github.com/UniClipboard/UniClipboard/"
  end

  name "Unic"
  desc "Cross-device clipboard synchronization"
  homepage "https://uniclipboard.app/"

  livecheck do
    url "https://github.com/UniClipboard/UniClipboard"
    regex(%r{^desktop/v(\d+(?:\.\d+)+)-build\.(\d+)$}i)
    strategy :github_latest do |json, regex|
      match = json["tag_name"]&.match(regex)
      "#{match[1]},#{match[2]}" if match
    end
  end

  depends_on macos: ">= :ventura"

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
