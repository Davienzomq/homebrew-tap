class Hollycode < Formula
  desc "AI coding agent that casts the right model for every task (fork of opencode)"
  homepage "https://hollycode.vercel.app"
  version "1.0.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Davienzomq/hollywood-code/releases/download/v1.0.1/hollycode-darwin-arm64.zip"
      sha256 "9d910408bdf062f58bccd188b88612730efa601da144d173f93d7433164c0899"
    end
    on_intel do
      url "https://github.com/Davienzomq/hollywood-code/releases/download/v1.0.1/hollycode-darwin-x64.zip"
      sha256 "750ad4ceb0dcdf40d4f9812e0b7224fd05d5ac8795c2b4dce908d2755cc87907"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Davienzomq/hollywood-code/releases/download/v1.0.1/hollycode-linux-arm64.tar.gz"
      sha256 "c3f81299d0f2a0d379edff3152381eec3955c8f65194cd2b67da93a52e99f9ae"
    end
    on_intel do
      url "https://github.com/Davienzomq/hollywood-code/releases/download/v1.0.1/hollycode-linux-x64.tar.gz"
      sha256 "3e788f90def80c43cdc4946bd239ca0ee46155dcc627ffe8610da088c94f0a68"
    end
  end

  def install
    bin.install "hollycode"
  end

  test do
    assert_match "1.0.1", shell_output("#{bin}/hollycode --version")
  end
end
