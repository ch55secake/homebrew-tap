class Inforest < Formula
  desc "Git worktrees for people and coding agents"
  homepage "https://github.com/ch55secake/infinite-forest"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/infinite-forest/releases/download/v0.1.15/infinite-forest_0.1.15_darwin_arm64.tar.gz"
      sha256 "231b9c35a1680bd996e0e7f96e2da99a8e8d77717b03e3650fb034c7b5fe8df0"
    else
      url "https://github.com/ch55secake/infinite-forest/releases/download/v0.1.15/infinite-forest_0.1.15_darwin_amd64.tar.gz"
      sha256 "4031bc0860e4534bba90cc5c633a07851f1e0902d0183e8221b0ceb023b42637"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/infinite-forest/releases/download/v0.1.15/infinite-forest_0.1.15_linux_arm64.tar.gz"
      sha256 "d982136aeba3522bf0811298d68825f3006ee85e138900f43b9787daa4237cc8"
    else
      url "https://github.com/ch55secake/infinite-forest/releases/download/v0.1.15/infinite-forest_0.1.15_linux_amd64.tar.gz"
      sha256 "8cffc1e8640ea1b984f327c396e5caef6251c2c561021bc32e7d2a5e595e797c"
    end
  end

  def install
    bin.install "inforest"
  end

  test do
    assert_equal "inforest #{version}", shell_output("#{bin}/inforest --version").strip
    system "git", "init", "-b", "main", "repo"
    system "git", "-C", "repo", "-c", "user.name=Test", "-c", "user.email=test@example.com",
           "commit", "--allow-empty", "-m", "initial"
    claim = JSON.parse(shell_output("#{bin}/inforest -C repo --root tasks --json acquire feature --session brew"))
    assert_equal "feature", shell_output("git -C '#{claim.fetch("path")}' branch --show-current").strip
    system bin/"inforest", "-C", "repo", "release", claim.fetch("assignment")
  end
end
