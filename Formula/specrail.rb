class Specrail < Formula
  desc "Keeps natural-language specs linked to the tests that prove them"
  homepage "https://github.com/ari-becker/specrail"
  license "AGPL-3.0-only"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/ari-becker/specrail/releases/download/v0.6.0/specrail-0.6.0-macos-arm64.tar.gz"
      sha256 "78253e107cbf2c983ad22297031dc033fa3545ddb029cc05fab7506496efa35f"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/ari-becker/specrail/releases/download/v0.6.0/specrail-0.6.0-linux-amd64.tar.gz"
      sha256 "2af432619b0cbab83b997c66874973face951c1bbb8373aa696a78372624dd3b"
    end
    on_arm do
      url "https://github.com/ari-becker/specrail/releases/download/v0.6.0/specrail-0.6.0-linux-arm64.tar.gz"
      sha256 "e8cf5b1ce4bc254947fd6a466091b546254f22a737e10e6c966f585ab0f68f83"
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
