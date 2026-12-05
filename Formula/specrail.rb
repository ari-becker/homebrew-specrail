class Specrail < Formula
  desc "Keeps natural-language specs linked to the tests that prove them"
  homepage "https://github.com/ari-becker/specrail"
  url "https://github.com/ari-becker/specrail/releases/download/v0.4.0/specrail-0.4.0-macos-arm64.tar.gz"
  sha256 "30393cdf8827c96dc854a628cc6bfb1af184d2e4843791a8083d64a48046ef9a"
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
