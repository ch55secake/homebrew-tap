class Tachyon < Formula
  desc "Bootstrap GitHub repositories with consistent defaults"
  homepage "https://github.com/ch55secake/tachyon"
  depends_on "gh"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/tachyon/releases/download/v1.0.0/tachyon_1.0.0_darwin_arm64.tar.gz"
      sha256 "d222842dea20dc34d4fcf197cb87ccce8eeb8eb2fb2ff2954aea3e68088195e7"
    else
      url "https://github.com/ch55secake/tachyon/releases/download/v1.0.0/tachyon_1.0.0_darwin_amd64.tar.gz"
      sha256 "e299b98168dcd2372e21b40d9eb316f54fe36f511e16d28d14a5c1b3b0c9234c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/tachyon/releases/download/v1.0.0/tachyon_1.0.0_linux_arm64.tar.gz"
      sha256 "7ee883fcdb60e636595268a506f3b74c3972d0a0dd68728d833b58412cc621c8"
    else
      url "https://github.com/ch55secake/tachyon/releases/download/v1.0.0/tachyon_1.0.0_linux_amd64.tar.gz"
      sha256 "4722afd83958be5d38c974cc899f6d7c5e9169bed736fcab8ada9e947a3bef26"
    end
  end

  def install
    bin.install "tachyon"
  end

  test do
    assert_equal "tachyon #{version}", shell_output("#{bin}/tachyon --version").strip
  end
end
