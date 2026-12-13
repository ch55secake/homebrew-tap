class Nova < Formula
  desc "Distributed build engine for personal compute fleets"
  homepage "https://github.com/ch55secake/nova"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/nova/releases/download/v1.0.5/nova_1.0.5_darwin_arm64.tar.gz"
      sha256 "7c815aa90111e4ca089eda976aabd066db58a673fe5b6f6ff80a7d864fd8236c"
    else
      url "https://github.com/ch55secake/nova/releases/download/v1.0.5/nova_1.0.5_darwin_amd64.tar.gz"
      sha256 "b1ccd871ca146a1bde61dad515a59fa1effeba35840756382cf1fc27c5cadf57"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/nova/releases/download/v1.0.5/nova_1.0.5_linux_arm64.tar.gz"
      sha256 "abb631f2cdb8f14bba01406a0589f357bcece2303ee9a8789e56033fa3d9f83c"
    else
      url "https://github.com/ch55secake/nova/releases/download/v1.0.5/nova_1.0.5_linux_amd64.tar.gz"
      sha256 "4ecc4b5748e58e51c4884f4058bd729b382a2b93f611c2066aee2d31327271de"
    end
  end

  def install
    bin.install "nova"
  end

  test do
    assert_equal "nova #{version}", shell_output("#{bin}/nova --version").strip
  end
end
