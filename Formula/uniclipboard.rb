class Uniclipboard < Formula
  desc "Cross-device clipboard CLI"
  homepage "https://uniclipboard.app/"
  version "2.5.0-build.8"
  if Hardware::CPU.arm?
    url "https://github.com/UniClipboard/UniClipboard/releases/download/cli%2Fv2.5.0-build.8/uniclipboard-cli-darwin-arm64-2.5.0-build.8.tgz"
    sha256 "7dedcb1791f53bbe041702beab55d47c345733261bb7827d1d307e916dfbb2d8"
  else
    url "https://github.com/UniClipboard/UniClipboard/releases/download/cli%2Fv2.5.0-build.8/uniclipboard-cli-darwin-x64-2.5.0-build.8.tgz"
    sha256 "b1ac2675012136a711413bfc9a82b32cf34a0fadf773d1f2e191f1767f80480d"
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
