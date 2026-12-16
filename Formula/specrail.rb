class Specrail < Formula
  desc "Keeps natural-language specs linked to the tests that prove them"
  homepage "https://github.com/ari-becker/specrail"
  license "AGPL-3.0-only"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/ari-becker/specrail/releases/download/v0.8.0/specrail-0.8.0-macos-arm64.tar.gz"
      sha256 "2a9ebf201e73e93cb6ff7de219bc654402ccd909272f8de50aea0ed6d78ea1a6"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/ari-becker/specrail/releases/download/v0.8.0/specrail-0.8.0-linux-amd64.tar.gz"
      sha256 "7a9b1b01d138040855cc436c6efaef760a5850636e5305630e711b6c5b33da0e"
    end
    on_arm do
      url "https://github.com/ari-becker/specrail/releases/download/v0.8.0/specrail-0.8.0-linux-arm64.tar.gz"
      sha256 "e933eced35e4f55101005489e13237a5e5d13fc8d2d0471b44a0087b8f199c3e"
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
