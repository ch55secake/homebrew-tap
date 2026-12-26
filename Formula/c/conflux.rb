class Conflux < Formula
  desc "Publish GitHub releases and track Homebrew distribution"
  homepage "https://github.com/ch55secake/conflux"
  depends_on "gh"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/conflux/releases/download/v1.0.17/conflux_1.0.17_darwin_arm64.tar.gz"
      sha256 "ef34e29d68057eefafed831aaac02327d262fa9b4a1bcf97342637d0b43b64ad"
    else
      url "https://github.com/ch55secake/conflux/releases/download/v1.0.17/conflux_1.0.17_darwin_amd64.tar.gz"
      sha256 "d69ae92733833f7fb8cba8c1d0cde77bacf1d809493cb7507a4e11cdfbc91053"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/conflux/releases/download/v1.0.17/conflux_1.0.17_linux_arm64.tar.gz"
      sha256 "3f6dc1229bb1ee3b8cdcbf292e318736a0b2135a7eb8b958bf692a7e3dc26ac3"
    else
      url "https://github.com/ch55secake/conflux/releases/download/v1.0.17/conflux_1.0.17_linux_amd64.tar.gz"
      sha256 "69b860f71a344bd1fbbe76c77aef62716d5fed1c2b45b562094321a2b791d36d"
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
