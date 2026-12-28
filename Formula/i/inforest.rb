class Inforest < Formula
  desc "Git worktrees for people and coding agents"
  homepage "https://github.com/ch55secake/infinite-forest"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/infinite-forest/releases/download/v0.1.14/infinite-forest_0.1.14_darwin_arm64.tar.gz"
      sha256 "e13b5213a9b50124cbc7e7209f2dfb4a40c51b991d0d03a44a60e411735afabb"
    else
      url "https://github.com/ch55secake/infinite-forest/releases/download/v0.1.14/infinite-forest_0.1.14_darwin_amd64.tar.gz"
      sha256 "adc19a1828fe46b568a99bbeba3a64f4ae419c48255dbb48bf57fc17d16e0904"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/infinite-forest/releases/download/v0.1.14/infinite-forest_0.1.14_linux_arm64.tar.gz"
      sha256 "277eca10bd91a5f549207a4670db7512a551c50e231272407861c0250f1a338c"
    else
      url "https://github.com/ch55secake/infinite-forest/releases/download/v0.1.14/infinite-forest_0.1.14_linux_amd64.tar.gz"
      sha256 "6b3c9e6a5cc177d05d5cec1ebd5be374147494168df2dfb8b466bab8b6754036"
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
