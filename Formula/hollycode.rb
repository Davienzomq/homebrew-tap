class Hollycode < Formula
  desc "AI coding agent that casts the right model for every task (fork of opencode)"
  homepage "https://hollycode.vercel.app"
  version "1.0.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Davienzomq/hollywood-code/releases/download/v1.0.0/opencode-darwin-arm64.zip"
      sha256 "c5cf9d20d26ce104baca70e5a596681e44d291de24d3a16a8254c354a739f39e"
    end
    on_intel do
      url "https://github.com/Davienzomq/hollywood-code/releases/download/v1.0.0/opencode-darwin-x64.zip"
      sha256 "b234fc8a719f1a774ede05f529c0bbbcd44165a1f4c1be9886705f4ff62382a2"
    end
  end

  def install
    bin.install "opencode" => "hollycode"
  end

  test do
    assert_match "1.0.0", shell_output("#{bin}/hollycode --version")
  end
end
