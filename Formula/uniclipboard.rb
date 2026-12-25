class Uniclipboard < Formula
  desc "Cross-device clipboard CLI"
  homepage "https://uniclipboard.app/"
  version "2.8.0-build.3"
  if Hardware::CPU.arm?
    url "https://github.com/UniClipboard/UniClipboard/releases/download/cli%2Fv2.8.0-build.3/uniclipboard-cli-darwin-arm64-2.8.0-build.3.tgz"
    sha256 "0003826e864c5fe2941f4c9ab844d99e3a3c67a1d38f191b4f6c39ece2e13bdb"
  else
    url "https://github.com/UniClipboard/UniClipboard/releases/download/cli%2Fv2.8.0-build.3/uniclipboard-cli-darwin-x64-2.8.0-build.3.tgz"
    sha256 "42d7bd61c4b8661b204858783bc8a301452b5ef76dce62841f6f0a4ea0a218e2"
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
