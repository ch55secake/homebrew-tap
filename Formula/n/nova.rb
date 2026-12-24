class Nova < Formula
  desc "Distributed build engine for personal compute fleets"
  homepage "https://github.com/ch55secake/nova"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/nova/releases/download/v1.0.44/nova_1.0.44_darwin_arm64.tar.gz"
      sha256 "edb214bb50754c848cf7f0382397807e86a8ac0be811705194052f13f17b3e6b"
    else
      url "https://github.com/ch55secake/nova/releases/download/v1.0.44/nova_1.0.44_darwin_amd64.tar.gz"
      sha256 "9cada28a8c0fa30683e47f9eb5990d29c71491e3f133a15295f5d748f1f9e28e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/nova/releases/download/v1.0.44/nova_1.0.44_linux_arm64.tar.gz"
      sha256 "09837493a47ada905b3d5bb8588643f6e4c0f7721567ab9b0733fccb36490d27"
    else
      url "https://github.com/ch55secake/nova/releases/download/v1.0.44/nova_1.0.44_linux_amd64.tar.gz"
      sha256 "bd1704949c759d5b73b1fad2a0ac8a7d71601fe235ed5e7cb3ab5e3cd2878033"
    end
  end

  resource "boat" do
    url "https://raw.githubusercontent.com/ch55secake/nova/v1.0.44/contrib/providers/boat.py"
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
