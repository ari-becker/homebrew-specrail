class Specrail < Formula
  desc "Keeps natural-language specs linked to the tests that prove them"
  homepage "https://github.com/ari-becker/specrail"
  license "AGPL-3.0-only"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/ari-becker/specrail/releases/download/v0.9.0/specrail-0.9.0-macos-arm64.tar.gz"
      sha256 "d194ae11183ed746c9741a67c76b9e290f080bebb56e169dad0e429171bc1f3f"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/ari-becker/specrail/releases/download/v0.9.0/specrail-0.9.0-linux-amd64.tar.gz"
      sha256 "daa9337f9341af460bddf599ae6441f09f49253043d75d2013e9061b53793862"
    end
    on_arm do
      url "https://github.com/ari-becker/specrail/releases/download/v0.9.0/specrail-0.9.0-linux-arm64.tar.gz"
      sha256 "3cbd84d9db6c7e1cb9c5cca8b7e3f5e0fb1bed6969c6157d72af3b175bc16e55"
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
