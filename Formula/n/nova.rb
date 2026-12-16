class Nova < Formula
  desc "Distributed build engine for personal compute fleets"
  homepage "https://github.com/ch55secake/nova"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/nova/releases/download/v1.0.29/nova_1.0.29_darwin_arm64.tar.gz"
      sha256 "b656b5ef0d1ca8b9a11941dcdfeb625844fae479a6281052c616d895dddf2010"
    else
      url "https://github.com/ch55secake/nova/releases/download/v1.0.29/nova_1.0.29_darwin_amd64.tar.gz"
      sha256 "30b47d1c99f39d031e44b2464fa8edacc392bc1249c2b0427481a99cf3f9d1b0"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/nova/releases/download/v1.0.29/nova_1.0.29_linux_arm64.tar.gz"
      sha256 "f507df455cf71adef54ac5afdcb1d5feebce59a9f71bf874690bf26f4316fb9b"
    else
      url "https://github.com/ch55secake/nova/releases/download/v1.0.29/nova_1.0.29_linux_amd64.tar.gz"
      sha256 "ebf8f97571fdb1ca4d2520410bcf84b2863765ab63f06c82b188e8687f411839"
    end
  end

  resource "boat" do
    url "https://raw.githubusercontent.com/ch55secake/nova/v1.0.29/contrib/providers/boat.py"
    sha256 "ed00a511b5010075aeedb85c22f90c96381d1262f9b5c829e66113f623423292"
  end

  def install
    bin.install "nova"
    libexec.install resource("boat")
    system bin/"nova", "integrate", "agents", "--dir", libexec/"agents"
  end

  test do
    assert_equal "nova #{version}", shell_output("#{bin}/nova --version").strip
    assert_path_exists libexec/"boat.py"
    assert_path_exists libexec/"agents/init.zsh"
    assert_path_exists libexec/"agents/bin/cargo"
    assert_match "installed", shell_output("#{bin}/nova integrate status --dir #{libexec}/agents")
  end
end
