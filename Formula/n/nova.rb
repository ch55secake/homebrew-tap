class Nova < Formula
  desc "Distributed build engine for personal compute fleets"
  homepage "https://github.com/ch55secake/nova"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/nova/releases/download/v1.0.15/nova_1.0.15_darwin_arm64.tar.gz"
      sha256 "d4414da6ebd25b22d6ce06c81a4747c4e2e25cf3cfc7aebd5ac045ce41c69157"
    else
      url "https://github.com/ch55secake/nova/releases/download/v1.0.15/nova_1.0.15_darwin_amd64.tar.gz"
      sha256 "be161d93b9a5feaaa0b9fd7c82c39ead7968337e719d9401014a07e6dd290695"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/nova/releases/download/v1.0.15/nova_1.0.15_linux_arm64.tar.gz"
      sha256 "50643e1df519c7e69bc1c9be8b9e2e86a839e7f39c81771e69b59e4d0940ef49"
    else
      url "https://github.com/ch55secake/nova/releases/download/v1.0.15/nova_1.0.15_linux_amd64.tar.gz"
      sha256 "746804118ab644bd078740d5d84fe1968384079f80a38a29dc9339beee784a4c"
    end
  end

  def install
    bin.install "nova"
  end

  test do
    assert_equal "nova #{version}", shell_output("#{bin}/nova --version").strip
  end
end
