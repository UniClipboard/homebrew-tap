class Uniclipboard < Formula
  desc "Cross-device clipboard CLI"
  homepage "https://uniclipboard.app/"
  version "2.7.0-build.8"
  if Hardware::CPU.arm?
    url "https://github.com/UniClipboard/UniClipboard/releases/download/cli%2Fv2.7.0-build.8/uniclipboard-cli-darwin-arm64-2.7.0-build.8.tgz"
    sha256 "cc51de2bb83b083699261a238a302f01e96153a160bffd242bb48bc2446e21e1"
  else
    url "https://github.com/UniClipboard/UniClipboard/releases/download/cli%2Fv2.7.0-build.8/uniclipboard-cli-darwin-x64-2.7.0-build.8.tgz"
    sha256 "b7bddd686fe3a4ec9ccee8a2bb83bcb716a62bf8b9d0bf13252962ea9229808d"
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
