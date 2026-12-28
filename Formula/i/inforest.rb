class Inforest < Formula
  desc "Git worktrees for people and coding agents"
  homepage "https://github.com/ch55secake/infinite-forest"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/infinite-forest/releases/download/v0.1.10/infinite-forest_0.1.10_darwin_arm64.tar.gz"
      sha256 "a1c26ecdbdb904b037c20ac2405d85e972c06c5fa96b88a6a3bf3db03342d2b7"
    else
      url "https://github.com/ch55secake/infinite-forest/releases/download/v0.1.10/infinite-forest_0.1.10_darwin_amd64.tar.gz"
      sha256 "f50828e2baec29c2aea21186db3e644daa9543ff1d8d5b14e55320d85621e904"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/infinite-forest/releases/download/v0.1.10/infinite-forest_0.1.10_linux_arm64.tar.gz"
      sha256 "962966e2e99c091dc66a1f12be88f1f0986eee8a4d9db69ff170ded0ec0added"
    else
      url "https://github.com/ch55secake/infinite-forest/releases/download/v0.1.10/infinite-forest_0.1.10_linux_amd64.tar.gz"
      sha256 "ae9e35cf4dae000690d155b1deadf5c56ab21a66f0353ffcf7aa81518e623fc0"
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
