class Conflux < Formula
  desc "Publish GitHub releases and track Homebrew distribution"
  homepage "https://github.com/ch55secake/conflux"
  depends_on "gh"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/conflux/releases/download/v1.0.3/conflux_1.0.3_darwin_arm64.tar.gz"
      sha256 "d69b4e8d6ac37db291249c692f5dfed332cdf15bded3b67045a6ae0a02f56896"
    else
      url "https://github.com/ch55secake/conflux/releases/download/v1.0.3/conflux_1.0.3_darwin_amd64.tar.gz"
      sha256 "282ec4a8b8cb5f79ee0d599412c6d737cf2fccd0aac43686c1020de17d46fad4"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/conflux/releases/download/v1.0.3/conflux_1.0.3_linux_arm64.tar.gz"
      sha256 "4c8b6d3f321decebc6418fecc247da74650290610f8a1234856d090ce2ec0db4"
    else
      url "https://github.com/ch55secake/conflux/releases/download/v1.0.3/conflux_1.0.3_linux_amd64.tar.gz"
      sha256 "fd0c5df247a995171ea5cb6c7771e1ee57d3f5a7c7b7ceacfea9a208252969fe"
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
