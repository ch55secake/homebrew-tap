class Conflux < Formula
  desc "Publish GitHub releases and track Homebrew distribution"
  homepage "https://github.com/ch55secake/conflux"
  depends_on "gh"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/conflux/releases/download/v1.0.16/conflux_1.0.16_darwin_arm64.tar.gz"
      sha256 "9df6996691c94116219f898d54772ff63fb6a72756ea887fb7f03e6854ac6365"
    else
      url "https://github.com/ch55secake/conflux/releases/download/v1.0.16/conflux_1.0.16_darwin_amd64.tar.gz"
      sha256 "84ac022d2686b428c4177a602288c74c069516d30ca5b187c35ba6d8c847aa04"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/conflux/releases/download/v1.0.16/conflux_1.0.16_linux_arm64.tar.gz"
      sha256 "028a72c907e7e5af04de74a581d9449dbaa1849f850a8a4687c6388dce7ddfd5"
    else
      url "https://github.com/ch55secake/conflux/releases/download/v1.0.16/conflux_1.0.16_linux_amd64.tar.gz"
      sha256 "3b23db1fe3f8badd6961c53f64b3fb05c0e085e354fa98b5e5617645a53f3539"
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
