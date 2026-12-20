class Conflux < Formula
  desc "Publish GitHub releases and track Homebrew distribution"
  homepage "https://github.com/ch55secake/conflux"
  depends_on "gh"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/conflux/releases/download/v1.0.5/conflux_1.0.5_darwin_arm64.tar.gz"
      sha256 "722806c351598428d12eae865c9ea2cccd2c59283019b74d8edefa217982fbd1"
    else
      url "https://github.com/ch55secake/conflux/releases/download/v1.0.5/conflux_1.0.5_darwin_amd64.tar.gz"
      sha256 "25f26942314bc07b65c1cc84b1bbd6ccd31c8ce366f6987cff1f059a73bcc0c6"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/conflux/releases/download/v1.0.5/conflux_1.0.5_linux_arm64.tar.gz"
      sha256 "2eed48900148290b7ced92e9930469f6fcdee56bfef1441288257e0006ee12be"
    else
      url "https://github.com/ch55secake/conflux/releases/download/v1.0.5/conflux_1.0.5_linux_amd64.tar.gz"
      sha256 "62397e005acab093445330e2ad07f431b6706b224e8ecfc501767d5f1f21bcff"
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
