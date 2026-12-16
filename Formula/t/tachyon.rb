class Tachyon < Formula
  desc "Bootstrap GitHub repositories with consistent defaults"
  homepage "https://github.com/ch55secake/tachyon"
  depends_on "gh"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/tachyon/releases/download/v1.2.0/tachyon_1.2.0_darwin_arm64.tar.gz"
      sha256 "9a20ca0e7ec066a4581f210a9e5f964c57f7f8c25b93b8369a85c6455f6ff681"
    else
      url "https://github.com/ch55secake/tachyon/releases/download/v1.2.0/tachyon_1.2.0_darwin_amd64.tar.gz"
      sha256 "0d8e4f7a33d08f8c93c3e2bf569fa0397a1b5a72d993472341c7c5e802072a13"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/tachyon/releases/download/v1.2.0/tachyon_1.2.0_linux_arm64.tar.gz"
      sha256 "4d2ddfc28734e71ff292168bed73c83d1da0b05ce43e43a0911733d1026ae9c9"
    else
      url "https://github.com/ch55secake/tachyon/releases/download/v1.2.0/tachyon_1.2.0_linux_amd64.tar.gz"
      sha256 "96c4ec0200c34ad23349d67db0701d6a109e765c37e399b555a5e5feef565685"
    end
  end

  def install
    bin.install "tachyon"
  end

  test do
    assert_equal "tachyon #{version}", shell_output("#{bin}/tachyon --version").strip
  end
end
