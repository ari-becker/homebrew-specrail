class Specrail < Formula
  desc "Keeps natural-language specs linked to the tests that prove them"
  homepage "https://github.com/ari-becker/specrail"
  license "AGPL-3.0-only"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/ari-becker/specrail/releases/download/v0.7.1/specrail-0.7.1-macos-arm64.tar.gz"
      sha256 "8c0621770df17e58a8c545a701cf767e7611122df5a574068f5767e9efa00d31"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/ari-becker/specrail/releases/download/v0.7.1/specrail-0.7.1-linux-amd64.tar.gz"
      sha256 "cff98581842cfd7c6cdab93bf6d6bb2d62b8d3d0cda843c799cbb32ac001bd97"
    end
    on_arm do
      url "https://github.com/ari-becker/specrail/releases/download/v0.7.1/specrail-0.7.1-linux-arm64.tar.gz"
      sha256 "26a6d83f498347cc191eacccf0c7e62a3e6e50f3eea7d900538023bb95f75f78"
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
