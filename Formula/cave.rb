class Cave < Formula
  desc "Agent-first CLI that renders native macOS SwiftUI screens to PNG"
  homepage "https://github.com/namzug16/cave"
  url "https://github.com/namzug16/cave/releases/download/v0.1.0/cave-macos-arm64.tar.gz"
  version "0.1.0"
  sha256 "f897110c352e8af3bd6ee515b088d58be5ed5c6ffa0b3f2dd63c28765153f987"
  license "MIT"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  def install
    bin.install "bin/cave"
    (share/"cave").install "share/cave/CaveKit.swift", "share/cave/SKILL.md"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/cave version").strip
  end
end
