class Nova < Formula
  desc "Distributed build engine for personal compute fleets"
  homepage "https://github.com/ch55secake/nova"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/nova/releases/download/v1.0.6/nova_1.0.6_darwin_arm64.tar.gz"
      sha256 "a7dd8073221857c33d698457e6e818767f9c81441d39a8fa40b48228c9133d9d"
    else
      url "https://github.com/ch55secake/nova/releases/download/v1.0.6/nova_1.0.6_darwin_amd64.tar.gz"
      sha256 "b90df5c5204f9d97efa458e69df4cec0fa7131680bc8dcb934169cb5cd779ddb"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/nova/releases/download/v1.0.6/nova_1.0.6_linux_arm64.tar.gz"
      sha256 "4b9e17a74da95e618974e0f22861d651b5dd25e228133efba839f86dc0f75412"
    else
      url "https://github.com/ch55secake/nova/releases/download/v1.0.6/nova_1.0.6_linux_amd64.tar.gz"
      sha256 "ae0b1fb1ca122153f9e27f78afd7be2bc73558817259594fe9710b4c9f50df24"
    end
  end

  def install
    bin.install "nova"
  end

  test do
    assert_equal "nova #{version}", shell_output("#{bin}/nova --version").strip
  end
end
