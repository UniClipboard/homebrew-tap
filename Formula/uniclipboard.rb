class Uniclipboard < Formula
  desc "Cross-device clipboard CLI"
  homepage "https://uniclipboard.app/"
  version "2.0.1-build.1"
  if Hardware::CPU.arm?
    url "https://github.com/UniClipboard/UniClipboard/releases/download/cli%2Fv2.0.1-build.1/uniclipboard-cli-darwin-arm64-2.0.1-build.1.tgz"
    sha256 "edb091e8490d29bdeaaeca25cbeec056909e6875439a6c4251daa5664c990e9d"
  else
    url "https://github.com/UniClipboard/UniClipboard/releases/download/cli%2Fv2.0.1-build.1/uniclipboard-cli-darwin-x64-2.0.1-build.1.tgz"
    sha256 "16e06ad4a1b6c89eb925881b018c88d4e67e1942a102202262bcda0756fa6d31"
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
