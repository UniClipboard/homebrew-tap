class Uniclipboard < Formula
  desc "Cross-device clipboard CLI"
  homepage "https://uniclipboard.app/"
  version "2.6.0-build.6"
  if Hardware::CPU.arm?
    url "https://github.com/UniClipboard/UniClipboard/releases/download/cli%2Fv2.6.0-build.6/uniclipboard-cli-darwin-arm64-2.6.0-build.6.tgz"
    sha256 "6f35602a7399427f13364772859366f8870a7e85caa6a420681c2151583608ff"
  else
    url "https://github.com/UniClipboard/UniClipboard/releases/download/cli%2Fv2.6.0-build.6/uniclipboard-cli-darwin-x64-2.6.0-build.6.tgz"
    sha256 "a3387e932e2ddf84a99dd422824d3f72977c878880eb93a0f5b6b4afd9dea4cb"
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
