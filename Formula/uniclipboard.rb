class Uniclipboard < Formula
  desc "Cross-device clipboard CLI"
  homepage "https://uniclipboard.app/"
  version "2.9.0-build.8"
  if Hardware::CPU.arm?
    url "https://github.com/UniClipboard/UniClipboard/releases/download/cli%2Fv2.9.0-build.8/uniclipboard-cli-darwin-arm64-2.9.0-build.8.tgz"
    sha256 "184d9d30cf642927ece3c3d6b1e1e6c62ed231975c9bcb36ffbef51fe4931b92"
  else
    url "https://github.com/UniClipboard/UniClipboard/releases/download/cli%2Fv2.9.0-build.8/uniclipboard-cli-darwin-x64-2.9.0-build.8.tgz"
    sha256 "cb8cd62349210156a203c0dfdeb0c13868135cab5219600cccec6f4794687b2b"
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
