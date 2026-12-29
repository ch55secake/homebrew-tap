class Inforest < Formula
  desc "Git worktrees for people and coding agents"
  homepage "https://github.com/ch55secake/infinite-forest"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/infinite-forest/releases/download/v0.1.17/infinite-forest_0.1.17_darwin_arm64.tar.gz"
      sha256 "7781f14e7fa8f0a2b77e45f5a6c18985bb23258f957cd241beaa3bb22f82a0b4"
    else
      url "https://github.com/ch55secake/infinite-forest/releases/download/v0.1.17/infinite-forest_0.1.17_darwin_amd64.tar.gz"
      sha256 "ff1dc87cee8634329336a983e601af0f67580d10344271882d83487d1192b2a9"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/infinite-forest/releases/download/v0.1.17/infinite-forest_0.1.17_linux_arm64.tar.gz"
      sha256 "f6d79cd5409b3b11f60f69ff4c4b128966956870c0bb4adb595e65d76bc97920"
    else
      url "https://github.com/ch55secake/infinite-forest/releases/download/v0.1.17/infinite-forest_0.1.17_linux_amd64.tar.gz"
      sha256 "8bc40bf197b0328948cc6e1faac0170730a82b3498b1ed78f5a8f0b1151ac450"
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
