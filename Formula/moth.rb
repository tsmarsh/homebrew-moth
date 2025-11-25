class Moth < Formula
  desc "Simple file-based issue tracker that lives in your git repo"
  homepage "https://github.com/tsmarsh/moth"
  version "0.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/tsmarsh/moth/releases/download/v0.1.0/moth-0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "PLACEHOLDER_ARM64_SHA256"
    else
      url "https://github.com/tsmarsh/moth/releases/download/v0.1.0/moth-0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "PLACEHOLDER_X86_64_SHA256"
    end
  end

  def install
    bin.install "moth"
  end

  test do
    system "#{bin}/moth", "--help"
  end
end
