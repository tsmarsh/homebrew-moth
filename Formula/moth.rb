class Moth < Formula
  desc "Simple file-based issue tracker that lives in your git repo"
  homepage "https://github.com/tsmarsh/moth"
  version "0.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/tsmarsh/moth/releases/download/v0.1.0/moth-v0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "289c8f9b28f602b626015da0d40b72c4a57c0c575b68c2c0610c182f81452be3"
    else
      url "https://github.com/tsmarsh/moth/releases/download/v0.1.0/moth-v0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "7d92afe1cf9cba6186ee75cbb3df62493e6d7f0bf3a1cfece1824b6eda0c63cf"
    end
  end

  def install
    bin.install "moth"
  end

  test do
    system "#{bin}/moth", "--help"
  end
end
