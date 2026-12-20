class Conflux < Formula
  desc "Publish GitHub releases and track Homebrew distribution"
  homepage "https://github.com/ch55secake/conflux"
  depends_on "gh"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/conflux/releases/download/v1.0.4/conflux_1.0.4_darwin_arm64.tar.gz"
      sha256 "3c236339bf48d1b41fb52bf8d9ac283ec2895ff6dbc52791dabf4bcaabcbc574"
    else
      url "https://github.com/ch55secake/conflux/releases/download/v1.0.4/conflux_1.0.4_darwin_amd64.tar.gz"
      sha256 "1df5784a76262c45f4e6a9993464076faae414cce8ec275d4fcf40349bef2353"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/conflux/releases/download/v1.0.4/conflux_1.0.4_linux_arm64.tar.gz"
      sha256 "96ef866f26623cdcac93bc1cb9f2bf3c846f3de005251dd14198a1fcd75003ad"
    else
      url "https://github.com/ch55secake/conflux/releases/download/v1.0.4/conflux_1.0.4_linux_amd64.tar.gz"
      sha256 "e26b44be706bdd7daf70d355e5dc117a8a10f75fca46a873462ff4c826037836"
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
