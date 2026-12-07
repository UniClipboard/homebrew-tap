class Uniclipboard < Formula
  desc "Cross-device clipboard CLI"
  homepage "https://uniclipboard.app/"
  version "2.3.0-build.9"
  if Hardware::CPU.arm?
    url "https://github.com/UniClipboard/UniClipboard/releases/download/cli%2Fv2.3.0-build.9/uniclipboard-cli-darwin-arm64-2.3.0-build.9.tgz"
    sha256 "f392b9bb16d8fdda42c60ad0ee563fca9bf3ed91846fb18149e6f7ac81c34b6c"
  else
    url "https://github.com/UniClipboard/UniClipboard/releases/download/cli%2Fv2.3.0-build.9/uniclipboard-cli-darwin-x64-2.3.0-build.9.tgz"
    sha256 "dd6b169d0c0f4ddb19c587b963bffbe26b4feade3ceb11de9dbeabc1ced45c9b"
  end
  license "AGPL-3.0-only"

  depends_on :macos

  def install
    libexec.install "bin"
    bin.install_symlink libexec/"bin/unic"
    bin.install_symlink libexec/"bin/unicd"
    bin.install_symlink libexec/"bin/unic" => "uniclip"
  end

  test do
    system bin/"unic", "--version"
    system bin/"unicd", "--version"
    system bin/"uniclip", "--version"
  end
end
