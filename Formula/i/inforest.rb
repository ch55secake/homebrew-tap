class Inforest < Formula
  desc "Git worktrees for people and coding agents"
  homepage "https://github.com/ch55secake/infinite-forest"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/infinite-forest/releases/download/v0.1.7/infinite-forest_0.1.7_darwin_arm64.tar.gz"
      sha256 "417f7e63793aa144eb0a323fdb93ca6cae209f145631dc9556d0d64748052492"
    else
      url "https://github.com/ch55secake/infinite-forest/releases/download/v0.1.7/infinite-forest_0.1.7_darwin_amd64.tar.gz"
      sha256 "624cb5789ec7ac6ebdfec0f50e344ce255d826ce6583b8caca70e29a1bda41e5"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/infinite-forest/releases/download/v0.1.7/infinite-forest_0.1.7_linux_arm64.tar.gz"
      sha256 "b929afa0614b4e3180370869307e72a229646d8055a86da78592c3fa43c30323"
    else
      url "https://github.com/ch55secake/infinite-forest/releases/download/v0.1.7/infinite-forest_0.1.7_linux_amd64.tar.gz"
      sha256 "7034ee02ead01ccafe37b1acac8074849c7b7c5de2f38faa0428fc215de3b12b"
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
