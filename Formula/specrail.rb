class Specrail < Formula
  desc "Keeps natural-language specs linked to the tests that prove them"
  homepage "https://github.com/ari-becker/specrail"
  license "AGPL-3.0-only"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/ari-becker/specrail/releases/download/v0.4.3/specrail-0.4.3-macos-arm64.tar.gz"
      sha256 "7931b03ef27639011028c0605811752ff21f1f605c7813734b9d62eee7e96615"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/ari-becker/specrail/releases/download/v0.4.3/specrail-0.4.3-linux-amd64.tar.gz"
      sha256 "69128c0035cf042d1de8069efb6b411bbf05305fac54ae0c94473cbc45354225"
    end
    on_arm do
      url "https://github.com/ari-becker/specrail/releases/download/v0.4.3/specrail-0.4.3-linux-arm64.tar.gz"
      sha256 "c6620209b9f3db935600647fac066bee6204c5880d2bed8e2f10a1ac819a5e72"
    end
  end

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
