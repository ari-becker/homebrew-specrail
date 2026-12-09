class Specrail < Formula
  desc "Keeps natural-language specs linked to the tests that prove them"
  homepage "https://github.com/ari-becker/specrail"
  url "https://github.com/ari-becker/specrail/releases/download/v0.4.2/specrail-0.4.2-macos-arm64.tar.gz"
  sha256 "e314abdec3d2a52783f1392d271b8e651373a72660d9e01ec9781247db36d7cf"
  license "AGPL-3.0-only"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "specrail"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/specrail --version").strip
    system "git", "init", "--quiet"
    system bin/"specrail", "init"
    system bin/"specrail", "check"
  end
end
