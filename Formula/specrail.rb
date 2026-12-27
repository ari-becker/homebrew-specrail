class Specrail < Formula
  desc "Keeps natural-language specs linked to the tests that prove them"
  homepage "https://github.com/ari-becker/specrail"
  license "AGPL-3.0-only"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/ari-becker/specrail/releases/download/v0.9.3/specrail-0.9.3-macos-arm64.tar.gz"
      sha256 "982d61f2574cc51392e85b8f19514c6e081414c281e0c6abf39389db7e38831e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/ari-becker/specrail/releases/download/v0.9.3/specrail-0.9.3-linux-amd64.tar.gz"
      sha256 "a83d2fd08397c86406afcdaaeb2dbd4a7456b0c0005d16cb2ce90c992760cae0"
    end
    on_arm do
      url "https://github.com/ari-becker/specrail/releases/download/v0.9.3/specrail-0.9.3-linux-arm64.tar.gz"
      sha256 "7b62635713ea8e53425badcb04daeb9baf9e4d073ddd39823d4e26aedf22b68c"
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
