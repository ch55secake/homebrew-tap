class Inforest < Formula
  desc "Git worktrees for people and coding agents"
  homepage "https://github.com/ch55secake/infinite-forest"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/infinite-forest/releases/download/v0.1.11/infinite-forest_0.1.11_darwin_arm64.tar.gz"
      sha256 "e924404900580f9720b3c29dc2b0ede42026b9d8d4197a0c7a92099781045c70"
    else
      url "https://github.com/ch55secake/infinite-forest/releases/download/v0.1.11/infinite-forest_0.1.11_darwin_amd64.tar.gz"
      sha256 "c4f0e7726a168ba4f91885bb35999d13376c7f2c896077c7fe6fc7a434dd1d3e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/infinite-forest/releases/download/v0.1.11/infinite-forest_0.1.11_linux_arm64.tar.gz"
      sha256 "4fc77b941d78dc159bb5226c77eb55d8dd74e8d2c3dc7e13bf79ddb975030fdd"
    else
      url "https://github.com/ch55secake/infinite-forest/releases/download/v0.1.11/infinite-forest_0.1.11_linux_amd64.tar.gz"
      sha256 "f096666b4bae2755e660c486a5a78787618904180a06fe6d966671e260107460"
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
