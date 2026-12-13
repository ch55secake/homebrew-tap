class Nova < Formula
  desc "Distributed build engine for personal compute fleets"
  homepage "https://github.com/ch55secake/nova"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/nova/releases/download/v1.0.9/nova_1.0.9_darwin_arm64.tar.gz"
      sha256 "43fa2d469b2ca2ebe02b25ec1822e78774db09d21e40f6123336657fe0551ea9"
    else
      url "https://github.com/ch55secake/nova/releases/download/v1.0.9/nova_1.0.9_darwin_amd64.tar.gz"
      sha256 "b8f5ad906545a6358be8afb843c27acdb9430c248db4d9ab7cecdd0182fddabb"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/nova/releases/download/v1.0.9/nova_1.0.9_linux_arm64.tar.gz"
      sha256 "b429e5d39b55a7b8f4d352251a7440ce948dd0783372172da34f2df057e54392"
    else
      url "https://github.com/ch55secake/nova/releases/download/v1.0.9/nova_1.0.9_linux_amd64.tar.gz"
      sha256 "f97c599c6b54401f862669bc2fa2747f6047de6ca88a984b5a61d2f8de108fdd"
    end
  end

  def install
    bin.install "nova"
  end

  test do
    assert_equal "nova #{version}", shell_output("#{bin}/nova --version").strip
  end
end
