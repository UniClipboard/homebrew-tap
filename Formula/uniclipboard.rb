class Uniclipboard < Formula
  desc "Cross-device clipboard CLI"
  homepage "https://uniclipboard.app/"
  version "2.0.0-build.19"
  if Hardware::CPU.arm?
    url "https://github.com/UniClipboard/UniClipboard/releases/download/cli%2Fv2.0.0-build.19/uniclipboard-cli-darwin-arm64-2.0.0-build.19.tgz"
    sha256 "2c653509ea47fbdeb6f7bc5db2ecdd4f922dca5938f4b2b005915473d8fd040f"
  else
    url "https://github.com/UniClipboard/UniClipboard/releases/download/cli%2Fv2.0.0-build.19/uniclipboard-cli-darwin-x64-2.0.0-build.19.tgz"
    sha256 "3c108d2db3471b38516dbe9a15a02aadefac8435e6100450dba5a0e76836f772"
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
