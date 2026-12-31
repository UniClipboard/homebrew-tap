class Uniclipboard < Formula
  desc "Cross-device clipboard CLI"
  homepage "https://uniclipboard.app/"
  version "2.10.0-build.1"
  if Hardware::CPU.arm?
    url "https://github.com/UniClipboard/UniClipboard/releases/download/cli%2Fv2.10.0-build.1/uniclipboard-cli-darwin-arm64-2.10.0-build.1.tgz"
    sha256 "0c1c19a2092e5bc4a40384314683f041d0fbab53e91beebd6fd745500db0fe13"
  else
    url "https://github.com/UniClipboard/UniClipboard/releases/download/cli%2Fv2.10.0-build.1/uniclipboard-cli-darwin-x64-2.10.0-build.1.tgz"
    sha256 "b78f2d3024821402cc408d5e5b262fb6bd1b209068a27d55ef174991c569dbfe"
  end
  license "GPL-3.0-only"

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
