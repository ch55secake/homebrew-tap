class Tachyon < Formula
  desc "Bootstrap GitHub repositories with consistent defaults"
  homepage "https://github.com/ch55secake/tachyon"
  depends_on "gh"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/tachyon/releases/download/v1.4.0/tachyon_1.4.0_darwin_arm64.tar.gz"
      sha256 "3fe5acb6647e28627a306e5113d7605b1cbd29622099a333e6fe3c4b51bd7262"
    else
      url "https://github.com/ch55secake/tachyon/releases/download/v1.4.0/tachyon_1.4.0_darwin_amd64.tar.gz"
      sha256 "c9c823e5b75cc316ee98aeaeeecf82c1af8523d891981f8ba31029132b9db6cd"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/tachyon/releases/download/v1.4.0/tachyon_1.4.0_linux_arm64.tar.gz"
      sha256 "2cff6efbdfc18dec9c930ac4d4d1e8a8967f68aa91257d29a5f125a4ddfcfe62"
    else
      url "https://github.com/ch55secake/tachyon/releases/download/v1.4.0/tachyon_1.4.0_linux_amd64.tar.gz"
      sha256 "7ff9f1756333431f571b0f1dc9d9705912330fb9c07e15f050a88ca5f0b4c02d"
    end
  end

  def install
    bin.install "tachyon"
  end

  test do
    assert_equal "tachyon #{version}", shell_output("#{bin}/tachyon --version").strip
  end
end
