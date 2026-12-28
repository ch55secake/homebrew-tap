class Inforest < Formula
  desc "Git worktrees for people and coding agents"
  homepage "https://github.com/ch55secake/infinite-forest"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/infinite-forest/releases/download/v0.1.12/infinite-forest_0.1.12_darwin_arm64.tar.gz"
      sha256 "486f7fca64774a9daf6e81a83f95f68c29c216e3f04bdcba6cfa0b5eb1a680cf"
    else
      url "https://github.com/ch55secake/infinite-forest/releases/download/v0.1.12/infinite-forest_0.1.12_darwin_amd64.tar.gz"
      sha256 "dfab14e8c6fd7bedfefde12d94ebbff9883b6735b6716bc53484e813097a2c0d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/infinite-forest/releases/download/v0.1.12/infinite-forest_0.1.12_linux_arm64.tar.gz"
      sha256 "d10f45debc8db9f9b0224df9845f2f8b4c9dd0e86cba31b28dda9b62bc018896"
    else
      url "https://github.com/ch55secake/infinite-forest/releases/download/v0.1.12/infinite-forest_0.1.12_linux_amd64.tar.gz"
      sha256 "7748144f2b5c4250b14dabad3be0c9e0770c8c2e5c152624fdc02c0e69d7aeee"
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
