class Specrail < Formula
  desc "Keeps natural-language specs linked to the tests that prove them"
  homepage "https://github.com/ari-becker/specrail"
  license "AGPL-3.0-only"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/ari-becker/specrail/releases/download/v0.9.1/specrail-0.9.1-macos-arm64.tar.gz"
      sha256 "ee444c9219ac6122eaa5d1ff8f38506f849fae47c4366a2224ee712116dbc608"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/ari-becker/specrail/releases/download/v0.9.1/specrail-0.9.1-linux-amd64.tar.gz"
      sha256 "00f75ab87848f9711243c250202e1ec467e2ad98a347382d534b2982b4b02cdc"
    end
    on_arm do
      url "https://github.com/ari-becker/specrail/releases/download/v0.9.1/specrail-0.9.1-linux-arm64.tar.gz"
      sha256 "96a781ae6bbca5db352fc01dc1121def2615df7b68aa5b4b8d42ffe7a98665e0"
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
