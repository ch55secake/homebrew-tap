class Inforest < Formula
  desc "Git worktrees for people and coding agents"
  homepage "https://github.com/ch55secake/infinite-forest"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/infinite-forest/releases/download/v0.1.13/infinite-forest_0.1.13_darwin_arm64.tar.gz"
      sha256 "cbe51aee0abc71c7b87a7dd357a82e27df44683d59591b7ff45b47a93985485f"
    else
      url "https://github.com/ch55secake/infinite-forest/releases/download/v0.1.13/infinite-forest_0.1.13_darwin_amd64.tar.gz"
      sha256 "b797ed9ff5f779441ec760298f08ba23af4f4f8c998f3b032d81a8eed62eadc9"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/infinite-forest/releases/download/v0.1.13/infinite-forest_0.1.13_linux_arm64.tar.gz"
      sha256 "22d0e156683894d2d6476af42f86ab6808665a929da3c503c81fcd500ccd6fdf"
    else
      url "https://github.com/ch55secake/infinite-forest/releases/download/v0.1.13/infinite-forest_0.1.13_linux_amd64.tar.gz"
      sha256 "b7c895baeb4146d014a27699030678f97f085e17a0dceed639f0313ff8937e99"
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
