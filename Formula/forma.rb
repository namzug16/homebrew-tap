class Forma < Formula
  desc "Agent-first, headless 2D design engine"
  homepage "https://github.com/namzug16/forma"
  url "https://github.com/namzug16/forma/releases/download/v0.1.0/forma-macos-arm64.tar.gz"
  version "0.1.0"
  sha256 "fdbe07e9d511c8dbd254d4db8acc9d18252cb76c063d80b9032df184a1cb7671"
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
