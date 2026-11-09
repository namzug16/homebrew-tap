class Gifterm < Formula
  desc "Play GIFs in the terminal as ASCII art"
  homepage "https://github.com/namzug16/gifterm"
  version "0.3.0"

  on_macos do
    on_arm do
      url "https://github.com/namzug16/gifterm/releases/download/v0.3.0/gifterm-darwin-arm64.tar.gz"
      sha256 "791ca3f9870b0efdd1f830f89f37158aab9806c9e5dc78181f5b896c3a50af4e"
    end
    on_intel do
      url "https://github.com/namzug16/gifterm/releases/download/v0.3.0/gifterm-darwin-amd64.tar.gz"
      sha256 "3998302cb21c4576eaa7dc28a28cdb17c1f0d4bd5d758e8a51206c7e1202a9fe"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/namzug16/gifterm/releases/download/v0.3.0/gifterm-linux-arm64.tar.gz"
      sha256 "26937f71fadb58bf8242c3c20d745e1724c7debd02eb834db0aac348b327e283"
    end
    on_intel do
      url "https://github.com/namzug16/gifterm/releases/download/v0.3.0/gifterm-linux-amd64.tar.gz"
      sha256 "fc2878d5bab226d44ddf46a3094b0a289d318c4adf123334426956376a89b572"
    end
  end

  def install
    bin.install "gifterm"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gifterm -version")
  end
end
