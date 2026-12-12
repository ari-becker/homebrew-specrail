class Specrail < Formula
  desc "Keeps natural-language specs linked to the tests that prove them"
  homepage "https://github.com/ari-becker/specrail"
  license "AGPL-3.0-only"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/ari-becker/specrail/releases/download/v0.5.0/specrail-0.5.0-macos-arm64.tar.gz"
      sha256 "3258786fab083511cd8d74ba324969ce58ab00ad67a9ca36e83b097ae4e56413"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/ari-becker/specrail/releases/download/v0.5.0/specrail-0.5.0-linux-amd64.tar.gz"
      sha256 "6a543952d8fb1ab9111506d48eaea400a86d1bfbd2f6fe0fbc30b98f2bbef8fe"
    end
    on_arm do
      url "https://github.com/ari-becker/specrail/releases/download/v0.5.0/specrail-0.5.0-linux-arm64.tar.gz"
      sha256 "110454798e215cb39d63f6b0b02011d99a6f05a8e3eb67b1e6bec26753de0abe"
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
