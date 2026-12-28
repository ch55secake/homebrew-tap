class Inforest < Formula
  desc "Git worktrees for people and coding agents"
  homepage "https://github.com/ch55secake/infinite-forest"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/infinite-forest/releases/download/v0.1.9/infinite-forest_0.1.9_darwin_arm64.tar.gz"
      sha256 "98e9fb00c9903edfff7820850efc949a3c8e8ed2000d9172b1e26f46f0e8cb76"
    else
      url "https://github.com/ch55secake/infinite-forest/releases/download/v0.1.9/infinite-forest_0.1.9_darwin_amd64.tar.gz"
      sha256 "eab1737441e0e9425c2539f887cd0f05425ce75c8ae488796da38767e23e0588"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/infinite-forest/releases/download/v0.1.9/infinite-forest_0.1.9_linux_arm64.tar.gz"
      sha256 "c2aeab0c2d6409c07567d6f79ee163cfcc13d95357b93887ac2c154b9a7d7ef0"
    else
      url "https://github.com/ch55secake/infinite-forest/releases/download/v0.1.9/infinite-forest_0.1.9_linux_amd64.tar.gz"
      sha256 "d143d643fa4dab886b3260fb1374010b3396fba043ad081606f77f5ba2793c67"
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
