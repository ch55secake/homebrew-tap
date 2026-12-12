class Nova < Formula
  desc "Distributed build engine for personal compute fleets"
  homepage "https://github.com/ch55secake/nova"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/nova/releases/download/v1.0.4/nova_1.0.4_darwin_arm64.tar.gz"
      sha256 "5fc90a32750af1d3fef54efdcd04e9cb2cfe556bc7029a0e8827806ed7cb43fb"
    else
      url "https://github.com/ch55secake/nova/releases/download/v1.0.4/nova_1.0.4_darwin_amd64.tar.gz"
      sha256 "effa508fd67a55dd52749b8b8e20ef11df39b508dfa37ba594fdb999422e6df8"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/nova/releases/download/v1.0.4/nova_1.0.4_linux_arm64.tar.gz"
      sha256 "8bc93e537cedd551e6aa49e49ea479fcc0b247237a847c07b431daca709adcde"
    else
      url "https://github.com/ch55secake/nova/releases/download/v1.0.4/nova_1.0.4_linux_amd64.tar.gz"
      sha256 "cc144d65611691821d03cedc4d2ce1da3e709cc42fd61d3e0368de8a99514864"
    end
  end

  def install
    bin.install "nova"
  end

  test do
    assert_equal "nova #{version}", shell_output("#{bin}/nova --version").strip
  end
end
