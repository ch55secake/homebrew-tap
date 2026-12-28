class Inforest < Formula
  desc "Git worktrees for people and coding agents"
  homepage "https://github.com/ch55secake/infinite-forest"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/infinite-forest/releases/download/v0.1.8/infinite-forest_0.1.8_darwin_arm64.tar.gz"
      sha256 "4de126e9d420935347dd4cd05ed8150f05dc8effdbe7df18d4a29a8759cbd938"
    else
      url "https://github.com/ch55secake/infinite-forest/releases/download/v0.1.8/infinite-forest_0.1.8_darwin_amd64.tar.gz"
      sha256 "be044e09d63d563b54b397cf94b1616b0693727d1014f68c150596d221062e64"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/infinite-forest/releases/download/v0.1.8/infinite-forest_0.1.8_linux_arm64.tar.gz"
      sha256 "9ecd0ea349fd5937518581b205298626e81435556035fdb81b7c80041540546d"
    else
      url "https://github.com/ch55secake/infinite-forest/releases/download/v0.1.8/infinite-forest_0.1.8_linux_amd64.tar.gz"
      sha256 "27072d89a293709644881c7a1227fa8b1333749c70b2a6d841dc8ee159f823d6"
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
