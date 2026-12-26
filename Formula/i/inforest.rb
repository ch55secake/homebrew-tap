class Inforest < Formula
  desc "Git worktrees for people and coding agents"
  homepage "https://github.com/ch55secake/infinite-forest"
  uses_from_macos "git", since: :ventura

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/infinite-forest/releases/download/v0.1.5/infinite-forest_0.1.5_darwin_arm64.tar.gz"
      sha256 "1153b404ee74e1561056507bd8ab0a9a2ac0f1ad07b1254e808a61bd1a258a98"
    else
      url "https://github.com/ch55secake/infinite-forest/releases/download/v0.1.5/infinite-forest_0.1.5_darwin_amd64.tar.gz"
      sha256 "54d35d8a35b1b922667cdb40e91570e4a4d73edf79836f2482f0053794b4696b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/infinite-forest/releases/download/v0.1.5/infinite-forest_0.1.5_linux_arm64.tar.gz"
      sha256 "f6f104c15c4b8eaf55e962d2b6f06176c65d30c42e31d1f13dda8bd656c696c2"
    else
      url "https://github.com/ch55secake/infinite-forest/releases/download/v0.1.5/infinite-forest_0.1.5_linux_amd64.tar.gz"
      sha256 "6fc3a3b1a7ae2cc57bd8ae7efdcccbad8e3d6534ce3be88670d4e2ac76b17cbe"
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
