class Inforest < Formula
  desc "Git worktrees for people and coding agents"
  homepage "https://github.com/ch55secake/infinite-forest"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/infinite-forest/releases/download/v0.1.18/infinite-forest_0.1.18_darwin_arm64.tar.gz"
      sha256 "b4eccff17eb93da0d2c79eea3ecb43565026c0c230ba6ccc21a162fd66298d09"
    else
      url "https://github.com/ch55secake/infinite-forest/releases/download/v0.1.18/infinite-forest_0.1.18_darwin_amd64.tar.gz"
      sha256 "9f4e2ad918eb24a6c252077ee10ba340718bf4cc93885abef60dc2d10df1436c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/infinite-forest/releases/download/v0.1.18/infinite-forest_0.1.18_linux_arm64.tar.gz"
      sha256 "49d177d801d124c6459efb8a3ad3e4b651b88ca8312195154b594b48ed906f96"
    else
      url "https://github.com/ch55secake/infinite-forest/releases/download/v0.1.18/infinite-forest_0.1.18_linux_amd64.tar.gz"
      sha256 "eecf94d0107c90dc394f84f81e33073f0970b27127a4a90d25238cd31478745d"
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
