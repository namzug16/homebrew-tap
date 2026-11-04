class Forma < Formula
  desc "Agent-first, headless 2D design engine"
  homepage "https://github.com/namzug16/forma"
  url "https://github.com/namzug16/forma/releases/download/v0.3.0/forma-macos-arm64.tar.gz"
  version "0.3.0"
  sha256 "f9d0c5a79379378114bd29bd477ee425cf0c7afc31374f4150922714bda61bd9"
  license "MIT"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "forma"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/forma version")
  end
end
