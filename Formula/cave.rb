class Cave < Formula
  desc "Agent-first CLI that renders native macOS SwiftUI screens to PNG"
  homepage "https://github.com/namzug16/cave"
  url "https://github.com/namzug16/cave/releases/download/v0.2.0/cave-macos-arm64.tar.gz"
  version "0.2.0"
  sha256 "8c1aca43773da25c13bf70293bb143a00a4f26f11824f4acbff8f2d54c664fe0"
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
