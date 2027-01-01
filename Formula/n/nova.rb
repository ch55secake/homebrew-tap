class Nova < Formula
  desc "Distributed build engine for personal compute fleets"
  homepage "https://github.com/ch55secake/nova"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/nova/releases/download/v1.0.59/nova_1.0.59_darwin_arm64.tar.gz"
      sha256 "232a3a6de22ff65aaaeb3cad69d259136f69994fcb24c504a8be7dd0d6e938b2"
    else
      url "https://github.com/ch55secake/nova/releases/download/v1.0.59/nova_1.0.59_darwin_amd64.tar.gz"
      sha256 "7040067af3fead7eb794d6f3ff47d3d70747b21c31f13658200616f7598aa56b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/nova/releases/download/v1.0.59/nova_1.0.59_linux_arm64.tar.gz"
      sha256 "304558db059cdf60e681857809e1d8a1d557428fb538645970904053b548978d"
    else
      url "https://github.com/ch55secake/nova/releases/download/v1.0.59/nova_1.0.59_linux_amd64.tar.gz"
      sha256 "935ee787ec9673f9f90a3de00e6f40233f80c8bf6cb1684b877a800118159b65"
    end
  end

  resource "boat" do
    url "https://raw.githubusercontent.com/ch55secake/nova/v1.0.59/contrib/providers/boat.py"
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
