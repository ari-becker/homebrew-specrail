class Specrail < Formula
  desc "Keeps natural-language specs linked to the tests that prove them"
  homepage "https://github.com/ari-becker/specrail"
  url "https://github.com/ari-becker/specrail/releases/download/v0.4.1/specrail-0.4.1-macos-arm64.tar.gz"
  sha256 "378fc34de70f8d77526c1e0937d7c2869290762f6145d5eab716df8de92cf8b8"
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
