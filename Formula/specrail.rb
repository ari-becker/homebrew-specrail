class Specrail < Formula
  desc "Keeps natural-language specs linked to the tests that prove them"
  homepage "https://github.com/ari-becker/specrail"
  license "AGPL-3.0-only"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/ari-becker/specrail/releases/download/v0.7.0/specrail-0.7.0-macos-arm64.tar.gz"
      sha256 "aecaa62c5050a6f149ecca8fcdb9bff8751f9d3bd4c83b56b33e56a8d1d7a5a9"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/ari-becker/specrail/releases/download/v0.7.0/specrail-0.7.0-linux-amd64.tar.gz"
      sha256 "b1621ecde746c9ada2f890b24d03517b7c5802504441028be5b031d2ef8a3364"
    end
    on_arm do
      url "https://github.com/ari-becker/specrail/releases/download/v0.7.0/specrail-0.7.0-linux-arm64.tar.gz"
      sha256 "8ef51fdb212fd47d533f670914644fd1b2751d1778070d5dc977afdea522a436"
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
