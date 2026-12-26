class Specrail < Formula
  desc "Keeps natural-language specs linked to the tests that prove them"
  homepage "https://github.com/ari-becker/specrail"
  license "AGPL-3.0-only"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/ari-becker/specrail/releases/download/v0.9.2/specrail-0.9.2-macos-arm64.tar.gz"
      sha256 "ee071793c860b3bc9d4a7f72f50122e15a1f98321451fcc0c3404ddbf2c00620"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/ari-becker/specrail/releases/download/v0.9.2/specrail-0.9.2-linux-amd64.tar.gz"
      sha256 "77d9528b75360266f8fd3684b3fd457ad3e827f994a3b3a1c4898e67d74a81d8"
    end
    on_arm do
      url "https://github.com/ari-becker/specrail/releases/download/v0.9.2/specrail-0.9.2-linux-arm64.tar.gz"
      sha256 "d556afc9d5695560424cf11677bbd066292136c3be7a923b157b91ca1445d1dd"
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
