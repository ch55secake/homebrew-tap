class Inforest < Formula
  desc "Git worktrees for people and coding agents"
  homepage "https://github.com/ch55secake/infinite-forest"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/infinite-forest/releases/download/v0.1.6/infinite-forest_0.1.6_darwin_arm64.tar.gz"
      sha256 "805e643ba67eb96707bc9340d79a24bd88b74984e137bf3f0d4ce4d31620ef5e"
    else
      url "https://github.com/ch55secake/infinite-forest/releases/download/v0.1.6/infinite-forest_0.1.6_darwin_amd64.tar.gz"
      sha256 "63da98898df7558ec8223e504e872f619dfdc6b74f6045eec052abe4ed603e17"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/infinite-forest/releases/download/v0.1.6/infinite-forest_0.1.6_linux_arm64.tar.gz"
      sha256 "3e850cb9ef2581a48853fe7127c641f7b890582f5136feaa13a598402cdb2629"
    else
      url "https://github.com/ch55secake/infinite-forest/releases/download/v0.1.6/infinite-forest_0.1.6_linux_amd64.tar.gz"
      sha256 "a26e700f07286782de73b1a18a346259d48e3e3731ebfe1f515f8189f9776f1e"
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
