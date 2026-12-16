class Tachyon < Formula
  desc "Bootstrap GitHub repositories with consistent defaults"
  homepage "https://github.com/ch55secake/tachyon"
  depends_on "gh"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/tachyon/releases/download/v1.3.0/tachyon_1.3.0_darwin_arm64.tar.gz"
      sha256 "0871b7fcdf8ff136d1ec3f9a3e21d3d4f768380caadac86a627325df29c60b7b"
    else
      url "https://github.com/ch55secake/tachyon/releases/download/v1.3.0/tachyon_1.3.0_darwin_amd64.tar.gz"
      sha256 "b5a1a3d68b785e6ed013a27892a541404e610b04053358c95aa6ab4b9b3ef179"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/tachyon/releases/download/v1.3.0/tachyon_1.3.0_linux_arm64.tar.gz"
      sha256 "02b45096e5580c7d7f084cef974b83145d9707cca5b8912443eaa0190ccbf265"
    else
      url "https://github.com/ch55secake/tachyon/releases/download/v1.3.0/tachyon_1.3.0_linux_amd64.tar.gz"
      sha256 "7fac4623ccfb25235cd5e81e8d23b70736069fc56a63c2376c6181627403fd33"
    end
  end

  def install
    bin.install "tachyon"
  end

  test do
    assert_equal "tachyon #{version}", shell_output("#{bin}/tachyon --version").strip
  end
end
