class Uniclipboard < Formula
  desc "Cross-device clipboard CLI"
  homepage "https://uniclipboard.app/"
  version "2.2.0-build.6"
  if Hardware::CPU.arm?
    url "https://github.com/UniClipboard/UniClipboard/releases/download/cli%2Fv2.2.0-build.6/uniclipboard-cli-darwin-arm64-2.2.0-build.6.tgz"
    sha256 "29020ab6cfd0d92c1d282c93fab49457558a1cbf6c6c948881588325572fa2ee"
  else
    url "https://github.com/UniClipboard/UniClipboard/releases/download/cli%2Fv2.2.0-build.6/uniclipboard-cli-darwin-x64-2.2.0-build.6.tgz"
    sha256 "91d7f8899f1e13b2fa34ea0488eda2069baa9b5faaebc72adbc45130e78d2faf"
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
