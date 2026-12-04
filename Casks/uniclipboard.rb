cask "uniclipboard" do
  version "2.2.0,8"

  on_arm do
    sha256 "ddf3db2bc54492fb812a31c78f27a0ec46809b33a68cbc2532de30e3ae9bee0c"

    url "https://github.com/UniClipboard/UniClipboard/releases/download/desktop%2Fv2.2.0-build.8/uniclipboard-2.2.0-build.8-darwin-arm64.dmg"
  end
  on_intel do
    sha256 "daeedc9d9ca61ea12bb797b1ead8b200d284b3fef3a8ec11159595e9266c3b4f"

    url "https://github.com/UniClipboard/UniClipboard/releases/download/desktop%2Fv2.2.0-build.8/uniclipboard-2.2.0-build.8-darwin-amd64.dmg"
  end

  name "Unic"
  desc "Cross-device clipboard synchronization"
  homepage "https://uniclipboard.app/"

  livecheck do
    url "https://github.com/UniClipboard/UniClipboard"
    regex(%r{^desktop/v(\d+(?:\.\d+)+)-build\.(\d+)$}i)
    strategy :github_releases do |json, regex|
      json.filter_map do |release|
        next if release["draft"] != false || release["prerelease"] != false

        match = release["tag_name"]&.match(regex)
        "#{match[1]},#{match[2]}" if match
      end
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
