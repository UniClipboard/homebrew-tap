class Uniclipboard < Formula
  desc "Cross-device clipboard CLI"
  homepage "https://uniclipboard.app/"
  version "2.7.1-build.1"
  if Hardware::CPU.arm?
    url "https://github.com/UniClipboard/UniClipboard/releases/download/cli%2Fv2.7.1-build.1/uniclipboard-cli-darwin-arm64-2.7.1-build.1.tgz"
    sha256 "cc103becc39cf01bc718930c56685a6eab6ebb62a3aeecc8413fd9c4f109a7dc"
  else
    url "https://github.com/UniClipboard/UniClipboard/releases/download/cli%2Fv2.7.1-build.1/uniclipboard-cli-darwin-x64-2.7.1-build.1.tgz"
    sha256 "5bb4fb397fa4565d7db7cb97196860ff173fd0fa31753e5490e6b3d16e55efda"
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
