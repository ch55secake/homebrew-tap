class Inforest < Formula
  desc "Git worktrees for people and coding agents"
  homepage "https://github.com/ch55secake/infinite-forest"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/infinite-forest/releases/download/v0.1.16/infinite-forest_0.1.16_darwin_arm64.tar.gz"
      sha256 "5c48a0e4cbc1d434cee91ba5b914e0e2570975b0eadf998b7929928ade5b8da5"
    else
      url "https://github.com/ch55secake/infinite-forest/releases/download/v0.1.16/infinite-forest_0.1.16_darwin_amd64.tar.gz"
      sha256 "27e33e12f38c0fe7baf86ea8a37aec005d81d651b571a231af3ec55a5a831934"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/infinite-forest/releases/download/v0.1.16/infinite-forest_0.1.16_linux_arm64.tar.gz"
      sha256 "b490f3862437ce0ccd6ef8e14a205ae9a6e42f9fb6df4d7779ab5e21818fd72f"
    else
      url "https://github.com/ch55secake/infinite-forest/releases/download/v0.1.16/infinite-forest_0.1.16_linux_amd64.tar.gz"
      sha256 "cb083f26795496386ef41994e81705ed66254f7cf9a96c10160abf0182a63428"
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
