class Conflux < Formula
  desc "Publish GitHub releases and track Homebrew distribution"
  homepage "https://github.com/ch55secake/conflux"
  depends_on "gh"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/conflux/releases/download/v1.0.13/conflux_1.0.13_darwin_arm64.tar.gz"
      sha256 "76ce68c78fd315573de30d552e66a1285e29738a7ee41bf45d3e65e8e96bd6cd"
    else
      url "https://github.com/ch55secake/conflux/releases/download/v1.0.13/conflux_1.0.13_darwin_amd64.tar.gz"
      sha256 "d0036437fef75d63efc74827d13ed0c03d0441e15326948c0786fb64386e64f9"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/conflux/releases/download/v1.0.13/conflux_1.0.13_linux_arm64.tar.gz"
      sha256 "c0e95e48f09d56b229bc294d85a64b09d92a604edc6a1095becaa9e6777a8eff"
    else
      url "https://github.com/ch55secake/conflux/releases/download/v1.0.13/conflux_1.0.13_linux_amd64.tar.gz"
      sha256 "50e7bc6cb0a7e56fbda2f2e0394ccdb874e3d1da08424b51cae72e359d8d6e8d"
    end
  end

  def install
    bin.install "conflux"
  end

  test do
    assert_equal "conflux #{version}", shell_output("#{bin}/conflux --version").strip
    assert_match "Publish GitHub releases", shell_output("#{bin}/conflux --help")
  end
end
