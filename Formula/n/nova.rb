class Nova < Formula
  desc "Distributed build engine for personal compute fleets"
  homepage "https://github.com/ch55secake/nova"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/nova/releases/download/v1.0.18/nova_1.0.18_darwin_arm64.tar.gz"
      sha256 "1f384375cb6395584b47caf54d1637209b9e07757f6eb9bb3287d174e0f51728"
    else
      url "https://github.com/ch55secake/nova/releases/download/v1.0.18/nova_1.0.18_darwin_amd64.tar.gz"
      sha256 "ab83343ce8871669d85de4b1a65d5b27e96d52ed9616cc5413adc72447cfd6af"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/nova/releases/download/v1.0.18/nova_1.0.18_linux_arm64.tar.gz"
      sha256 "c10aeb9548529d474d97ceacfb20a2c18b6dcdc10bb4ff76d3686d050d47084a"
    else
      url "https://github.com/ch55secake/nova/releases/download/v1.0.18/nova_1.0.18_linux_amd64.tar.gz"
      sha256 "c0ef5daf5064df6d95660f05fb0cda0cf5f903fb538bb464f82b76287a3eea0e"
    end
  end

  def install
    bin.install "nova"
  end

  test do
    assert_equal "nova #{version}", shell_output("#{bin}/nova --version").strip
  end
end
