class Tachyon < Formula
  desc "Bootstrap GitHub repositories with consistent defaults"
  homepage "https://github.com/ch55secake/tachyon"
  depends_on "gh"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/tachyon/releases/download/v1.1.0/tachyon_1.1.0_darwin_arm64.tar.gz"
      sha256 "7e67a5f793a4752bc003859146cfb1f21bcd05f3b3de1b1a57cfa9668d097c25"
    else
      url "https://github.com/ch55secake/tachyon/releases/download/v1.1.0/tachyon_1.1.0_darwin_amd64.tar.gz"
      sha256 "00807e8ea0658e750cbf87bc64e1b8d55e63c251a9bb54dabd03bdde6c6a17d1"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/tachyon/releases/download/v1.1.0/tachyon_1.1.0_linux_arm64.tar.gz"
      sha256 "45981d5a0953f4aae7353197a0b88f46ff0d2ab66e5646276354bbe7ab3074aa"
    else
      url "https://github.com/ch55secake/tachyon/releases/download/v1.1.0/tachyon_1.1.0_linux_amd64.tar.gz"
      sha256 "5498459ef096723c37985270c042b38289e95afaefabf021b3cf383d858a1de1"
    end
  end

  def install
    bin.install "tachyon"
  end

  test do
    assert_equal "tachyon #{version}", shell_output("#{bin}/tachyon --version").strip
  end
end
