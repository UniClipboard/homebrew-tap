class Uniclipboard < Formula
  desc "Cross-device clipboard CLI"
  homepage "https://uniclipboard.app/"
  version "2.4.0-build.6"
  if Hardware::CPU.arm?
    url "https://github.com/UniClipboard/UniClipboard/releases/download/cli%2Fv2.4.0-build.6/uniclipboard-cli-darwin-arm64-2.4.0-build.6.tgz"
    sha256 "83e2fa592b1d828eb4cd41ecc3db1b849b0bbabc96546e073c31d153c9a16515"
  else
    url "https://github.com/UniClipboard/UniClipboard/releases/download/cli%2Fv2.4.0-build.6/uniclipboard-cli-darwin-x64-2.4.0-build.6.tgz"
    sha256 "32137240b63b0f1e63fcc60b20ec9d91edd48a91c6f0b5a97c22879627460154"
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
