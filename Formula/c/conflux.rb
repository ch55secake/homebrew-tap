class Conflux < Formula
  desc "Publish GitHub releases and track Homebrew distribution"
  homepage "https://github.com/ch55secake/conflux"
  depends_on "gh"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/conflux/releases/download/v1.0.7/conflux_1.0.7_darwin_arm64.tar.gz"
      sha256 "b6487c2f8130af519fdc1e36418a2ffbb3ac7b04f077a7715c55976f242903bb"
    else
      url "https://github.com/ch55secake/conflux/releases/download/v1.0.7/conflux_1.0.7_darwin_amd64.tar.gz"
      sha256 "f10275de76548a4df93b56e69380d23fc8cb6d7251ecd8c9d2d2a2a97d72fe91"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/conflux/releases/download/v1.0.7/conflux_1.0.7_linux_arm64.tar.gz"
      sha256 "ade3216a1b3bc8bb342d74b47c5d8bd7d967feaea2784a43102279c86e985cc9"
    else
      url "https://github.com/ch55secake/conflux/releases/download/v1.0.7/conflux_1.0.7_linux_amd64.tar.gz"
      sha256 "f0789e6e4f7f752a3640e31fb8d2a95545d15c1a60bb0d9e92272fb6117a9932"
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
