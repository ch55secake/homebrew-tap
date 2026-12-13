class Nova < Formula
  desc "Distributed build engine for personal compute fleets"
  homepage "https://github.com/ch55secake/nova"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/nova/releases/download/v1.0.13/nova_1.0.13_darwin_arm64.tar.gz"
      sha256 "bd2176e1517a8a71ed5b33b97e126f1697201ef964f0c848b8c6625b3d05600e"
    else
      url "https://github.com/ch55secake/nova/releases/download/v1.0.13/nova_1.0.13_darwin_amd64.tar.gz"
      sha256 "21c2d86c04f1da7e3cb93e16f198ae7adcd012f5913bf4bee1a66d768c352dbc"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/nova/releases/download/v1.0.13/nova_1.0.13_linux_arm64.tar.gz"
      sha256 "fdeb8eb6446639d32188cdb87674a7026fa6de75d850c0d1604f27f16d6f8b93"
    else
      url "https://github.com/ch55secake/nova/releases/download/v1.0.13/nova_1.0.13_linux_amd64.tar.gz"
      sha256 "7e44acb687d62403ac99bfe5ed7b43ea0cd7808c165cbb582ebfa9a79e8dedea"
    end
  end

  def install
    bin.install "nova"
  end

  test do
    assert_equal "nova #{version}", shell_output("#{bin}/nova --version").strip
  end
end
